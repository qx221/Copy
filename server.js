const express = require('express');
const { spawn } = require('child_process');
const path = require('path');
const fs = require('fs');
const app = express();

app.use(express.json());
app.use(express.static('views'));

const bots = new Map();
let botIdCounter = 0;

app.post('/add-bot', (req, res) => {
  const { name, code, env } = req.body;
  if (!name || !code) {
    return res.status(400).json({ error: 'Name and code are required' });
  }
  const id = ++botIdCounter;
  const filePath = path.join(__dirname, 'temp', `${id}.${code.includes('import') ? 'py' : 'js'}`);
  if (!fs.existsSync(path.dirname(filePath))) {
    fs.mkdirSync(path.dirname(filePath), { recursive: true });
  }
  fs.writeFileSync(filePath, code);
  const envVars = {};
  if (env) {
    env.split('\n').forEach(line => {
      const [key, ...val] = line.split('=');
      if (key && val.length) {
        envVars[key.trim()] = val.join('=').trim();
      }
    });
  }
  bots.set(id, {
    id,
    name,
    filePath,
    env: envVars,
    process: null,
    logs: [],
    status: 'stopped'
  });
  res.json({ id, message: 'Bot added successfully' });
});

app.post('/run/:id', (req, res) => {
  const bot = bots.get(parseInt(req.params.id));
  if (!bot) return res.status(404).json({ error: 'Bot not found' });
  if (bot.process) {
    bot.process.kill();
  }
  bot.logs = [];
  const ext = path.extname(bot.filePath);
  let command, args;
  if (ext === '.py') {
    command = 'python3';
    args = [bot.filePath];
  } else if (ext === '.js') {
    command = 'node';
    args = [bot.filePath];
  } else {
    return res.status(400).json({ error: 'Unsupported file type' });
  }
  const proc = spawn(command, args, {
    env: { ...process.env, ...bot.env },
    cwd: path.dirname(bot.filePath)
  });
  bot.process = proc;
  bot.status = 'running';
  proc.stdout.on('data', (data) => {
    bot.logs.push(data.toString());
  });
  proc.stderr.on('data', (data) => {
    bot.logs.push(data.toString());
  });
  proc.on('close', (code) => {
    bot.logs.push(`Process exited with code ${code}`);
    bot.process = null;
    bot.status = 'stopped';
  });
  res.json({ message: 'Bot started' });
});

app.post('/stop/:id', (req, res) => {
  const bot = bots.get(parseInt(req.params.id));
  if (!bot) return res.status(404).json({ error: 'Bot not found' });
  if (bot.process) {
    bot.process.kill();
    bot.process = null;
    bot.status = 'stopped';
  }
  res.json({ message: 'Bot stopped' });
});

app.get('/logs/:id', (req, res) => {
  const bot = bots.get(parseInt(req.params.id));
  if (!bot) return res.status(404).json({ error: 'Bot not found' });
  res.json(bot.logs);
});

app.get('/list', (req, res) => {
  const list = [];
  for (const [id, bot] of bots) {
    list.push({
      id: bot.id,
      name: bot.name,
      status: bot.status
    });
  }
  res.json(list);
});

app.get('/', (req, res) => {
  res.sendFile(path.join(__dirname, 'views', 'index.html'));
});

const PORT = process.env.PORT || 3000;
app.listen(PORT, () => {
  console.log(`Server running on http://localhost:${PORT}`);
});
