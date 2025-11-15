
provider "jenkins" {
  server_url = "http://54.84.223.20:8080/"
  username = "admin"
  password = "admin123"
}

terraform {
  required_providers {
    jenkins = {
      source  = "yarlson/jenkins"
      version = "0.9.10"
    }
  }
}

resource "jenkins_folder" "folder"{
  count = length(var.folders)
  name    = element(var.folders, count.index)
  description = element(var.folders, count.index)
}

resource "jenkins_job" "app-jobs" {
  depends_on = [jenkins_folder.folder]
  count      = length(var.app-jobs)
  name       = element(var.app-jobs, count.index)
  folder     = "/job/applications"
  template = templatefile("${path.module}/multi-branch-job.xml", {
    git_repo = element(var.app-jobs, count.index)
  })
}
