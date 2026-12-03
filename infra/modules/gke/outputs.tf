output "cluster_name" {
  value = google_container_cluster.this.name
}

output "workload_pool" {
  description = "Use this to bind tenant service accounts with Workload Identity."
  value       = "${var.project_id}.svc.id.goog"
}

output "kubeconfig_command" {
  value = "gcloud container clusters get-credentials ${google_container_cluster.this.name} --zone ${var.zone} --project ${var.project_id}"
}
