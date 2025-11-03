# Cresource "aws_instance" "ubuntu" {
#  ami           = "ami-0abac8735a38475db"
#  instance_type = "t3.micro"
#  subnet_id     = "subnet-0752188173bb08212"
#  key_name      = "prad-capstone"
#
#  tags = {
#    Name = "my-ubuntu-instance-prad"
#  }
#}

# modules/ecr/main.tf

module "ecr_repo" {
  source          = "./modules/ecr"
  repository_name = "my-app-dev"
  tags = {
    Environment = "dev"
  }
}

module "eks_cluster" {
  source               = "./modules/eks"
  cluster_name         = "eks-cluster-capstone-prad"
  eks_cluster_role_arn = "arn:aws:iam::975050024946:role/AmazonEKSAutoClusterRole"
  eks_node_role_arn    = "arn:aws:iam::975050024946:role/noderole-capstone-prad"
  kubernetes_version   = "1.34"
  subnet_ids           = ["subnet-0752188173bb08212", "subnet-07699020da3e9241c"]
  node_group_name      = "dev-workers"
  instance_types       = ["t3.medium"]
  desired_capacity     = 2
  max_capacity         = 3
  min_capacity         = 1
  tags = {
    Environment = "dev"
  }
}
