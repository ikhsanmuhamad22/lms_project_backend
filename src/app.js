import express from "express";
import cors from "cors";
import "dotenv/config";

const app = express();

app.use(cors());
app.use(express.json());

app.get("/", (request, response) => {
  response.send("LMS API Running");
});

export default app;
