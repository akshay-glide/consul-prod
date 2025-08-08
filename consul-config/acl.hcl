data_dir = "/consul-prod/data"

acl {
  enabled = true
  default_policy = "deny"
  enable_token_persistence = true
  tokens {
    initial_management = "${CONSUL_MASTER_TOKEN}"
  }
}

tls {
  defaults {
    ca_file   = "/consul-prod/certs/ca.pem"
    cert_file = "/consul-prod/certs/consul.pem"
    key_file  = "/consul/certs/consul-key.pem"
    verify_incoming = true
    verify_outgoing = true
  }

  internal_rpc {
    verify_server_hostname = true
  }
}