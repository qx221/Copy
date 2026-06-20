const express = require('express');
const multer = require('multer');
const { spawn } = require('child_process');
const path = require('path');
const fs = require('fs');
const app = express();
const upload = multer({ dest: 'uploads/' });

app.use(express.json());
app.use(express.static('views'));

let botProcess = null;
let logs = [];
let currentBotFile = null;

app.post('/run', upload.single('botFile'), (req, res) => {
  try {
    if (!req.file) {
      return res.status(400).json({ error: 'لم يتم رفع ملف' });
    }
    const filePath = req.file.path;
    currentBotFile = filePath;
    logs = [];
    const envVars = { ...process.env };
    for (const key in req.body) {
      if (key !== 'botFile') {
        envVars[key] = req.body[key];
      }
    }
    const ext = path.extname(req.file.originalname);
    let command, args;
    if (ext === '.py') {
      command = 'python3';
      args = [filePath];
    } else if (ext === '.js') {
      command = 'node';
      args = [filePath];
    } else {
      return res.status(400).json({ error: 'امتداد غير مدعوم، استخدم .py أو .js' });
    }
    if (botProcess) {
      botProcess.kill();
    }
    botProcess = spawn(command, args, {
      env: envVars,
      cwd: path.dirname(filePath)
    });
    botProcess.stdout.on('data', (data) => {
      logs.push(data.toString());
    });
    botProcess.stderr.on('data', (data) => {
      logs.push(data.toString());
    });
    botProcess.on('close', (code) => {
      logs.push(`انتهى البوت برمز ${code}`);
      botProcess = null;
    });
    res.json({ message: 'تم تشغيل البوت', pid: botProcess.pid });
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

app.get('/logs', (req, res) => {
  res.json(logs);
});

app.post('/clear', (req, res) => {
  logs = [];
  if (botProcess) {
    botProcess.kill();
    botProcess = null;
  }
  if (currentBotFile && fs.existsSync(currentBotFile)) {
    fs.unlinkSync(currentBotFile);
    currentBotFile = null;
  }
  res.json({ message: 'تم المسح والإيقاف' });
});

app.get('/', (req, res) => {
  res.sendFile(path.join(__dirname, 'views', 'index.html'));
});

const PORT = process.env.PORT || 3000;
app.listen(PORT, () => {
  console.log(` port:${PORT}`);
});
