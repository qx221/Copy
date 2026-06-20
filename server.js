const express = require('express');
const { spawn } = require('child_process');
const path = require('path');
const fs = require('fs');
const app = express();

app.use(express.json());
app.use(express.static('public'));

const bots = new Map();
let idCounter = 0;

app.post('/add-bot', (req, res) => {
  const { name, code, env } = req.body;
  if (!name || !code) {
    return res.status(400).json({ error: 'Name and code required' });
  }
  const id = ++idCounter;
  const filePath = path.join(__dirname, 'temp', `${id}.js`);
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
  res.json({ id, message: 'Bot added' });
});

app.post('/run/:id', (req, res) => {
  const bot = bots.get(parseInt(req.params.id));
  if (!bot) return res.status(404).json({ error: 'Bot not found' });
  if (bot.process) {
    bot.process.kill();
  }
  bot.logs = [];
  const proc = spawn('node', [bot.filePath], {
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
    list.push({ id: bot.id, name: bot.name, status: bot.status });
  }
  res.json(list);
});

const PORT = process.env.PORT || 3000;
app.listen(PORT, '0.0.0.0', () => {
  console.log(`Server running on port ${PORT}`);
});
