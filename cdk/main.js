const { App, TerraformStack, TerraformOutput } = require("cdktf");
const app = new App();
const s = new TerraformStack(app, "one");
new TerraformOutput(s, "o", { value: "one" });
app.synth();
// change
