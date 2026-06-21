// Modules
const { Client } = require("discord.js-selfbot-v13");
const consolecolor = require("gradient-string");
const red = consolecolor("#FF0000", "#ff6200")
const yellow = consolecolor("#fffb00", "#aeff00")
const greenBright = consolecolor("#22ff00", "#00ff99")
const yellowBright = consolecolor("#00ff99", "#8cff00")
const readline = require("readline").createInterface({ input: process.stdin, output: process.stdout });
const fs = require("fs");

// Instance(s) & Settings
const client = new Client({checkUpdate: false});
const token = process.env.DISCORD_TOKEN || require("./settings").token;
let { message } = require("./settings");
if (!token) {
    console.log(red("[!] No token found. Set the DISCORD_TOKEN secret and restart."));
    process.exit(1);
}
if (!message) message = ""

// When client is on
client.on("ready", () => {
    Main();
});

function Main() {
    console.clear()
    // ... menu display ...
    readline.question(greenBright("[?] : "), answer => {
        switch (answer) {
            case "1": // DM ALL Server (fast)
            case "2": // DM ALL Server (timeout)
            case "3": // DM ALL Friends (fast)
            case "4": // DM ALL Friends (timeout)
            case "5": process.exit(1)
        }
    })
}
