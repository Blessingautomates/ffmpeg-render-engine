FROM node:18-slim

# Install FFmpeg
RUN apt-get update && apt-get install -y ffmpeg && rm -rf /var/lib/apt/lists/*

WORKDIR /app

# Copy package files and install Express
RUN npm init -y && npm install express

# Create a minimal HTTP server
RUN echo 'const express = require("express"); const { exec } = require("child_process"); const app = express(); app.use(express.json()); app.get("/", (req, res) => res.send("FFmpeg Engine is Live!")); app.post("/render", (req, res) => { const cmd = req.body.command; if(!cmd) return res.status(400).send("No command"); exec(cmd, (err, stdout, stderr) => { if(err) return res.status(500).send(stderr); res.send(stdout); }); }); app.listen(process.env.PORT || 3000, () => console.log("Server running"));' > server.js

EXPOSE 3000
CMD ["node", "server.js"]
