locals {
  vm_web_name = "${var.vm_web_name_prefix}-${var.vm_web_name_env}-${var.vm_web_name_suffix}"
  vm_db_name  = "${var.vm_db_name_prefix}-${var.vm_db_name_env}-${var.vm_db_name_suffix}"
}