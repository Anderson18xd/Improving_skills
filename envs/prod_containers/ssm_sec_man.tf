module "ssm_sec_man" {
  source            = "../../modules/ssm_secrect_manager"
  project           = var.project
  environment       = var.environment
  conf_app_variable = var.APP_ENV
  db_password       = var.db_password
}
