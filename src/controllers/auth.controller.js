import { loginUser, regsiterUser } from "../services/auth.service.js";

const register = async (req, res) => {
  try {
    const userData = await regsiterUser(req.body);
    res.status(201).json(userData);
  } catch (error) {
    res.status(500).json({ message: "Internal server error" });
  }
};

const login = async (req, res) => {
  try {
    console.log("login controller");
    const { email, password } = req.body;
    console.log(email, password);
    const user = await loginUser(email, password);
    res.status(200).json(user);
  } catch (error) {
    res.status(500).json({ message: "Internal server error" });
  }
};

export { register, login };
