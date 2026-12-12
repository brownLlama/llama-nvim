-- Terraform: terraform-ls, tflint, and `terraform fmt` on save
local fmt = { "terraform", "fmt", "-" }

return {
	filetypes = {
		terraform = { tools = { "terraform-ls", "tflint", "terraform" }, format = { fmt } },
		["terraform-vars"] = { tools = { "terraform-ls", "terraform" }, format = { fmt } },
	},
}
