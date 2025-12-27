# Aura Terraform Project

This project contains Terraform configurations for the Aura AWS infrastructure.

## Project Structure

- **`vpc.tf`**: Defines networking resources: VPC, IGW, Subnets, and Route Tables.
- **`ec2.tf`**: Defines compute resources:
  - `data "aws_ami"`: Dynamically finds the latest Amazon Linux 2 AMI.
  - `aws_security_group`: Virtual firewall for the instance, restricting SSH to `var.my_ip`.
  - `aws_instance`: The EC2 instance deployed into the public subnet.
- **`variables.tf`**: Declares variables including `instance_type` and `my_ip`.
- **`outputs.tf`**: Defines outputs for Instance ID and Public IP.
- **`README.md`**: Project documentation (this file).
- **`.gitignore`**: Specifies files and directories to be ignored by Git (e.g., `.terraform/`, `*.tfstate`).

## Traffic Flow (EC2 to Internet)

When an EC2 instance in the public subnet sends traffic to the internet:
1. **Local Traffic**: If the target IP is within the VPC CIDR (10.0.0.0/16), it stays within the VPC.
2. **Internet Traffic**: For any other IP (matching 0.0.0.0/0), the instance looks at the **Public Route Table** associated with its subnet.
3. **Internet Gateway**: The route table directs traffic for 0.0.0.0/0 to the **Internet Gateway (IGW)**.
4. **Outbound**: The IGW performs NAT (Network Address Translation) if needed (for public IPs) and routes the traffic out to the public internet.
5. **Inbound Path**: Returning traffic is recognized by the IGW and routed back to the correct instance via the same routing path.

## Usage

1. **Initialize Terraform**:
   ```bash
   terraform init
   ```

2. **Validate Configuration**:
   ```bash
   terraform validate
   ```

3. **Plan Changes**:
   ```bash
   terraform plan
   ```

4. **Apply Changes**:
   ```bash
   terraform apply
   ```

## Tagging Governance & Cost Tracking

This project enforces a set of **mandatory tags** for all resources via the AWS provider's `default_tags` feature.

### Mandatory Tags
- **Environment**: (e.g., `dev`, `prod`) For separating infrastructure stages.
- **Owner**: Person or team responsible for the resource.
- **Project**: The name of the project (`aura`).
- **CostCenter**: Used for financial reporting and budget allocation.

### Benefits
- **Financial Visibility**: Easily track spending per department or project in AWS Billing.
- **Automated Cleanup**: Enables scripts to identify and remove untagged or stale resources.
- **Resource Management**: Better organization in the AWS Console.
