1- 
# AWS
created in Arch1-aws with screenshoots in photos directory
# GCP
created in Arch1-GCP with screenshoots in photos directory

---------

2-Why Use Modules?

1. Reusability

Define a VPC module once → reuse in multiple projects.

Define an EC2 module once → spin up multiple instances with different configs.

2. Maintainability

Changes only need to be made in one place (the module).
Keeps root configurations clean and readable.

3. Consistency

Avoids copy-pasting code between environments.
Ensures all environments follow the same structure.

4. Abstraction

You don’t have to repeat complex logic (like networking, IAM, etc.).
Consumers only provide variables.

---------

3- provided in Arch2-module-aws directory with screenshoots in photos directory
# AWS
provided in Arch2-module-GCP directory with screenshoots in photos directory
# GCP
---------

4- provided in terra-back directory with screenshoots in photos directory
# using a s3 bucket for Terraform remote backends
provided in Arch2-module-GCP directory with screenshoots in photos directory
# using terraform cloud by hashicorb
---------

5- 
# AWS
command:
terraform state rm aws_instance.private_ec2
terraform destroy

OR

terraform destroy \
  -target="aws_internet_gateway.igw" \
  -target="aws_nat_gateway.natgw" \
  -target="aws_eip.nat" \
  -target="aws_route_table.public" \
  -target="aws_route_table.private" \
  -target="aws_route_table_association.public_assoc" \
  -target="aws_route_table_association.private_assoc" \
  -target="aws_security_group.private_sg"


# GCP

terraform destroy \
  -target="google_compute_router_nat.nat" \
  -target="google_compute_router.router" \
  -target="google_compute_firewall.private_fw"

#
In both AWS and GCP, attempting to delete a VPC that still contains dependent resources—such as an EC2 instance or a NAT Gateway in AWS, or a VM and Cloud NAT in GCP—will result in an error. This is because these resources are inherently dependent on the VPC and must be removed or migrated before the VPC itself can be deleted.
#
---------

6- Added line in aws_nat_gateway resource

lifecycle {aws_nat_gateway
    prevent_destroy = true
  }

for GCP in google_compute_router_nat

lifecycle {
    prevent_destroy = true
  }

# screenshoots are provided in photos directory