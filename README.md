# Terraform Modules Best Practices

## What Are Terraform Modules?

Terraform modules are reusable, self-contained packages of Terraform configurations that manage a specific set of resources. Modules help organize and encapsulate infrastructure code, making it easier to maintain, reuse, and share across projects. A module can be as simple as a single `.tf` file or a collection of multiple files in a directory.

## Best Practices for Terraform Modules

### 1. **Structure Your Modules Properly**
    - Use a clear and consistent directory structure:
      ```
      module-name/
      ├── main.tf       # Core resource definitions
      ├── variables.tf  # Input variables
      ├── outputs.tf    # Output values
      ├── README.md     # Documentation
      └── versions.tf   # Provider and Terraform version constraints
      ```

### 2. **Use Input Variables**
    - Define input variables in `variables.tf` to make your module configurable.
    - Provide default values where appropriate.
    - Use descriptive names and include comments for clarity.

### 3. **Define Outputs**
    - Use `outputs.tf` to expose important information from the module.
    - Outputs make it easier to integrate modules with other parts of your infrastructure.

### 4. **Version Control**
    - Use version constraints in `versions.tf` to ensure compatibility with Terraform and providers.
    - Tag module releases in your version control system (e.g., Git) for better tracking.

### 5. **Write Documentation**
    - Include a `README.md` file to explain the purpose of the module, its inputs, outputs, and usage examples.
    - Keep the documentation up to date with changes in the module.

### 6. **Avoid Hardcoding**
    - Avoid hardcoding values in your module. Use variables to make the module flexible and reusable.

### 7. **Use Module Registry**
    - Publish reusable modules to the Terraform Module Registry or a private registry for easier sharing and collaboration.

### 8. **Test Your Modules**
    - Use tools like `terraform validate` and `terraform plan` to test your modules.
    - Consider using automated testing frameworks like `Terratest` for more comprehensive testing.

### 9. **Keep Modules Small and Focused**
    - Each module should have a single responsibility. Avoid creating overly complex modules that manage unrelated resources.

### 10. **Follow Naming Conventions**
    - Use consistent naming conventions for resources, variables, and outputs to improve readability and maintainability.

### 11. **Handle Secrets Securely**
    - Avoid storing sensitive information (e.g., passwords, API keys) directly in your module code.
    - Use tools like HashiCorp Vault or environment variables to manage secrets securely.

### 12. **Use Remote State**
    - Use remote state backends (e.g., S3, Azure Blob Storage) to share state files between team members and avoid conflicts.

### Example Usage of a Module
```hcl
module "example_module" {
  source      = "git::https://github.com/example/terraform-aws-example-module.git"
  instance_id = "i-1234567890abcdef"
  region      = "us-west-2"
}

output "instance_public_ip" {
  value = module.example_module.instance_public_ip
}
```

By following these best practices, you can create robust, reusable, and maintainable Terraform modules for your infrastructure as code projects.