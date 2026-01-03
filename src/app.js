import express from "express";
import cors from "cors";
import "dotenv/config";
import router from "./routes/auth.routes.js";

const app = express();

app.use(cors());
app.use(express.json());
app.use("/api/auth", router);
app.get("/", (request, response) => {
  response.send("LMS API Running");
});

export default app;
