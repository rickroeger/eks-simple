output "iam_user_access_key_id" {
  value = module.iam_user1.access_key_id
}

output "iam_user_access_key_secret" {
  value     = module.iam_user1.access_key_secret
  sensitive = true
}
