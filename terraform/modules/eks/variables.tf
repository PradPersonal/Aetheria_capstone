variable "cluster_name" {
  description = "The name of the EKS cluster."
  type        = string
}

variable "eks_cluster_role_arn" {
  description = "The ARN of the IAM role for the EKS cluster."
  type        = string
}

variable "eks_node_role_arn" {
  description = "The ARN of the IAM role for the EKS worker nodes."
  type        = string
}

variable "kubernetes_version" {
  description = "The Kubernetes version to use for the EKS cluster."
  type        = string
}

variable "subnet_ids" {
  description = "A list of subnet IDs for the EKS cluster and node groups."
  type        = list(string)
}

variable "node_group_name" {
  description = "The name of the EKS node group."
  type        = string
}

variable "instance_types" {
  description = "A list of instance types for the EKS node group."
  type        = list(string)
}

variable "desired_capacity" {
  description = "The desired number of instances in the node group."
  type        = number
}

variable "max_capacity" {
  description = "The maximum number of instances in the node group."
  type        = number
}

variable "min_capacity" {
  description = "The minimum number of instances in the node group."
  type        = number
}

variable "tags" {
  description = "A map of tags to assign to the EKS cluster and node group."
  type        = map(string)
  default     = {}
}