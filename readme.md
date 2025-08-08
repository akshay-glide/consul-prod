To Run Prod Consul:

## Source the env file
* source .env.prod

## Run the docker command
* docker compose up -d

## check the consul is running hit the below curl
*  curl --cacert ./certs/ca.pem --cert ./certs/consul.pem --key ./certs/consul-key.pem https://localhost:8501/
*  curl --cacert ./certs/ca.pem --cert ./certs/consul.pem --key ./certs/consul-key.pem https://localhost:8501/v1/status/leader