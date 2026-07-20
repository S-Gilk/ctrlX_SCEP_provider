rm -rf ./volumes/step
mkdir ./volumes/step
chmod -R 0777 ./volumes/step
docker compose up -d
sleep 2 # Would be better to monitor the init process in the docker container
MSYS_NO_PATHCONV=1 docker exec step-ca /bin/sh /home/scripts/init_intermediate_ca.sh
sleep 1
docker compose restart
MSYS_NO_PATHCONV=1 docker exec step-ca step ca provisioner add ctrlx_scep_provisioner --type SCEP --challenge "boschrexroth" --encryption-algorithm-identifier 2 --x509-default-dur 72h --scep-decrypter-certificate-file /home/step/certs/scep_ra.crt --scep-decrypter-key-file /home/step/secrets/scep_ra_key --scep-decrypter-key-password-file /home/step/secrets/password
sleep 1
docker compose restart
