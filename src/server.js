require("dotenv").config();
const app = require("./app");

const port = process.env.PORT || 2020;

app.listen(2020, "0.0.0.0", () => {
  console.log("Server running on port 2020");
});
