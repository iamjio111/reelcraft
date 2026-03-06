const functions = require("firebase-functions");
const admin = require("firebase-admin");

admin.initializeApp();

exports.generateReelStructure = functions.https.onRequest((req, res) => {

  const script = req.body.script || "";

  if (!script) {
    return res.status(400).json({
      error: "Script is required"
    });
  }

  // Split script into words
  const words = script.split(" ");

  // Simple caption generator (placeholder AI logic)
  const scenes = [];

  let time = 0;

  for (let i = 0; i < words.length; i += 5) {
    const caption = words.slice(i, i + 5).join(" ");

    scenes.push({
      time: time,
      caption: caption
    });

    time += 4;
  }

  return res.json({
    success: true,
    scenes: scenes
  });

});