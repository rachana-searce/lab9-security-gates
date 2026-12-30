resource "google_storage_bucket" "data" {
  name     = "lab9-demo-bucket-change-me"
  location = "US"
  # VULNERABLE: no uniform bucket-level access, no versioning
}

# VULNERABLE: bucket readable by anyone on the internet
resource "google_storage_bucket_iam_member" "public" {
  bucket = google_storage_bucket.data.name
  role   = "roles/storage.objectViewer"
  member = "allUsers"
}

# VULNERABLE: SSH open to the whole internet
resource "google_compute_firewall" "ssh_open" {
  name    = "allow-ssh-all"
  network = "default"

  allow {
    protocol = "tcp"
    ports    = ["22"]
  }

  source_ranges = ["0.0.0.0/0"]
}
