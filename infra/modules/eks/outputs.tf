output "cluster_name" { value = module.eks.cluster_name }
output "cluster_endpoint" { value = module.eks.cluster_endpoint }

output "oidc_provider_arn" {
  description = "OIDC provider ARN — used for IRSA roles like the Load Balancer Controller."
  value       = module.eks.oidc_provider_arn
}
