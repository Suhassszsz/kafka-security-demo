  721  bin/kafka-run-class kafka.tools.GetOffsetShell --broker-list localhost:9093 --topic acl-demo --time -1
  722  # try 512MB heap
  723  KAFKA_HEAP_OPTS="-Xms128m -Xmx512m"   bin/kafka-run-class kafka.tools.GetOffsetShell --broker-list localhost:9093 --topic acl-demo --time -1
  724  suhasss@Suhas:~/confluent-7.6.0$ # try 512MB heap
  725  KAFKA_HEAP_OPTS="-Xms128m -Xmx512m"   bin/kafka-run-class kafka.tools.GetOffsetShell --broker-list localhost:9093 --topic acl-demo --time -1
  726  cd /home/suhasss/confluent-7.6.0
  727  bin/kafka-console-consumer   --topic acl-demo   --bootstrap-server localhost:9093   --consumer.config /home/suhasss/kafka-security-demo/config/client-sasl-plain-ssl.properties   --from-beginning --max-messages 10 --group quick-check-$(date +%s)
  728  tail -F /home/suhasss/confluent-7.6.0/logs/server.log | egrep --line-buffered -i "Produce|Fetch|JoinGroup|Sasl|SSL|NotAuthorized|AuthorizationException|SaslAuthenticationException|ERROR|WARN"
  729  bin/kafka-console-consumer   --topic acl-demo   --from-beginning   --bootstrap-server localhost:9093   --consumer.config /home/suhasss/kafka-security-demo/config/client-ssl.properties   --max-messages 10
  730  cd ~/confluent-7.6.0
  731  nano config/kafka_server_jaas.conf
  732  cd ~/confluent-7.6.0
  733  mkdir -p /home/suhasss/confluent-7.6.0/config
  734  nano /home/suhasss/confluent-7.6.0/config/kafka_server_jaas.conf
  735  nano /home/suhasss/confluent-7.6.0/etc/kafka/server.properties
  736  truncate -s 0 /home/suhasss/confluent-7.6.0/etc/kafka/server.properties
  737  nano /home/suhasss/confluent-7.6.0/etc/kafka/server.properties
  738  echo 'export KAFKA_OPTS="-Djava.security.auth.login.config=/home/suhasss/confluent-7.6.0/config/kafka_server_jaas.conf"' >> ~/.bashrc
  739  source ~/.bashrc
  740  cd ~/confluent-7.6.0
  741  bin/kafka-server-stop
  742  sleep 5
  743  bin/kafka-server-start -daemon etc/kafka/server.properties
  744  ss -tulpen | grep 909
  745  bin/kafka-console-producer   --bootstrap-server localhost:9094   --producer.config /home/suhasss/kafka-security-demo/config/client-sasl-plain-ssl.properties   --topic acl-demo
  746  nano /home/suhasss/kafka-security-demo/config/client-sasl-plain-ssl.properties
  747  bin/kafka-console-producer   --bootstrap-server localhost:9094   --producer.config /home/suhasss/kafka-security-demo/config/client-sasl-plain-ssl.properties   --topic acl-demo
  748  ls -l /home/suhasss/kafka-security-demo/certs/
  749  keytool -keystore /home/suhasss/kafka-security-demo/certs/client.truststore.jks   -alias CARoot   -import   -file /home/suhasss/kafka-security-demo/certs/ca.crt   -storepass password123   -noprompt
  750  ls -l /home/suhasss/kafka-security-demo/certs/client.truststore.jks
  751  bin/kafka-console-producer   --bootstrap-server localhost:9094   --producer.config /home/suhasss/kafka-security-demo/config/client-sasl-plain-ssl.properties   --topic acl-demo
  752  bin/kafka-topics --list   --bootstrap-server localhost:9094   --command-config /home/suhasss/kafka-security-demo/config/client-sasl-plain-ssl.properties
  753  bin/kafka-topics --create   --topic acl-demo   --bootstrap-server localhost:9094   --command-config /home/suhasss/kafka-security-demo/config/client-sasl-plain-ssl.properties   --partitions 1   --replication-factor 1
  754  cd ~/confluent-7.6.0
  755  bin/kafka-topics --list   --bootstrap-server localhost:9094   --command-config /home/suhasss/kafka-security-demo/config/client-sasl-plain-ssl.properties
  756  bin/kafka-topics --create   --topic acl-demo   --bootstrap-server localhost:9094   --command-config /home/suhasss/kafka-security-demo/config/client-sasl-plain-ssl.properties   --partitions 1   --replication-factor 1
  757  cd ~/confluent-7.6.0
  758  ./bin/kafka-topics --list   --bootstrap-server localhost:9094   --command-config /home/suhasss/kafka-security-demo/config/client-sasl-plain-ssl.properties
  759  ss -tulpen | grep 9094
  760  ./bin/kafka-topics --list   --bootstrap-server localhost:9094   --command-config /home/suhasss/kafka-security-demo/config/client-sasl-plain-ssl.properties
  761  tail -n 80 /home/suhasss/confluent-7.6.0/logs/server.log | egrep -i "SASL|PLAIN|SSL|ERROR|WARN"
  762  bin/kafka-acls   --authorizer-properties zookeeper.connect=localhost:2181   --add   --allow-principal "User:CN=localhost,OU=Demo,O=Demo,L=BLR,ST=KA,C=IN"   --operation All   --cluster   --topic '*'   --group '*'
  763  ./bin/kafka-topics --list   --bootstrap-server localhost:9094   --command-config /home/suhasss/kafka-security-demo/config/client-sasl-plain-ssl.properties
  764  openssl x509 -in /home/suhasss/kafka-security-demo/certs/broker.crt -noout -subject
  765  /home/suhasss/kafka-security-demo/config/client-sasl-plain-ssl.properties
  766  cat /home/suhasss/kafka-security-demo/config/client-sasl-plain-ssl.properties
  767  bin/kafka-acls   --authorizer-properties zookeeper.connect=localhost:2181   --add   --allow-principal "User:CN=localhost,OU=Demo,O=Demo,L=BLR,ST=KA,C=IN"   --operation All   --cluster   --topic '*'   --group '*'
  768  cd ~/confluent-7.6.0
  769  bin/kafka-server-stop
  770  sleep 5
  771  bin/kafka-server-start -daemon etc/kafka/server.properties
  772  ss -tulpen | grep 909
  773  tail -n 80 ~/confluent-7.6.0/logs/server.log
  774  truncate -s 0 ~/confluent-7.6.0/logs/server.log
  775  cd ~/confluent-7.6.0
  776  ./bin/kafka-server-start -daemon ./etc/kafka/server.properties
  777  tail -n 50 ~/confluent-7.6.0/logs/server.log
  778  ss -tulpen | grep 909
  779  bin/kafka-acls   --bootstrap-server localhost:9094   --add   --allow-principal "User:alice"   --operation All   --topic '*'   --group '*'   --cluster
  780  bin/kafka-acls --bootstrap-server localhost:9094 --list
  781  nano ~/confluent-7.6.0/bin/kafka-run-class
  782  cd ~/confluent-7.6.0
  783  bin/kafka-server-stop
  784  sleep 5
  785  bin/kafka-server-start -daemon etc/kafka/server.properties
  786  bin/kafka-acls --bootstrap-server localhost:9094 --list
  787  export KAFKA_HEAP_OPTS="-Xms512m -Xmx2g"
  788  echo $KAFKA_HEAP_OPTS
  789  KAFKA_HEAP_OPTS="-Xms512m -Xmx2g" bin/kafka-acls --bootstrap-server localhost:9094 --list
  790  echo $KAFKA_OPTS
  791  cat /home/suhasss/confluent-7.6.0/config/kafka_server_jaas.conf
  792  grep -iE "sasl|listener" /home/suhasss/confluent-7.6.0/etc/kafka/server.properties
  793  /home/suhasss/confluent-7.6.0/etc/kafka/server.properties
  794  nano /home/suhasss/confluent-7.6.0/etc/kafka/server.properties
  795  truncate -s 0 /home/suhasss/confluent-7.6.0/etc/kafka/server.properties
  796  nano /home/suhasss/confluent-7.6.0/etc/kafka/server.properties
  797  cd ~/confluent-7.6.0
  798  bin/kafka-server-stop
  799  sleep 5
  800  bin/kafka-server-start -daemon etc/kafka/server.properties
  801  KAFKA_HEAP_OPTS="-Xms512m -Xmx2g" bin/kafka-acls --bootstrap-server localhost:9094 --list
  802  ss -tulpen | grep 909
  803  nano /home/suhasss/confluent-7.6.0/etc/kafka/server.properties
  804  truncate -s 0 /home/suhasss/confluent-7.6.0/etc/kafka/server.properties
  805  nano /home/suhasss/confluent-7.6.0/etc/kafka/server.properties
  806  cd ~/confluent-7.6.0
  807  bin/kafka-server-stop
  808  sleep 5
  809  bin/kafka-server-start -daemon etc/kafka/server.properties
  810  ss -tulpen | grep 909
  811  WORK=/tmp/rbac-demo
  812  mkdir -p $WORK && cd $WORK
  813  # Create CA
  814  openssl req -new -x509 -days 3650 -nodes   -subj "/CN=Kafka-Local-CA" -keyout ca.key -out ca.crt
  815  # Broker keystore (JKS)
  816  keytool -keystore broker.keystore.jks -alias broker -storepass brokerpass   -keypass brokerpass -genkey -dname "CN=localhost" -keyalg RSA -validity 3650
  817  keytool -keystore broker.keystore.jks -alias broker -certreq -file broker.csr   -storepass brokerpass -keypass brokerpass
  818  openssl x509 -req -CA ca.crt -CAkey ca.key -CAcreateserial   -in broker.csr -out broker.crt -days 3650 -sha256
  819  keytool -keystore broker.keystore.jks -alias CARoot -import -file ca.crt   -storepass brokerpass -noprompt
  820  keytool -keystore broker.keystore.jks -alias broker -import -file broker.crt   -storepass brokerpass -keypass brokerpass
  821  # Broker truststore (contains CA)
  822  keytool -keystore broker.truststore.jks -alias CARoot -import -file ca.crt   -storepass brokertrustpass -noprompt
  823  # Client (alice) keystore + truststore
  824  keytool -keystore alice.keystore.jks -alias alice -storepass alicepass   -keypass alicepass -genkey -dname "CN=alice" -keyalg RSA -validity 3650
  825  keytool -keystore alice.keystore.jks -alias alice -certreq -file alice.csr   -storepass alicepass
  826  openssl x509 -req -CA ca.crt -CAkey ca.key -CAcreateserial   -in alice.csr -out alice.crt -days 3650 -sha256
  827  keytool -keystore alice.keystore.jks -alias CARoot -import -file ca.crt   -storepass alicepass -noprompt
  828  keytool -keystore alice.keystore.jks -alias alice -import -file alice.crt   -storepass alicepass -keypass alicepass
  829  keytool -keystore alice.truststore.jks -alias CARoot -import -file ca.crt   -storepass alicetrustpass -noprompt
  830  # set this to your broker config path
  831  BROKER_CONF=~/confluent-7.6.0/etc/kafka/server.properties
  832  # 1) stop the broker before editing (how you stop depends on how you start it)
  833  # If you started it with kafka-server-start in a terminal, stop that process (Ctrl+C) or kill it.
  834  # If using systemd/package: sudo systemctl stop confluent-kafka
  835  # (Do the stop method you normally use.)
  836  # 2) backup config
  837  cp "$BROKER_CONF" "${BROKER_CONF}.orig.$(date +%s)"
  838  echo "Backed up original to ${BROKER_CONF}.orig.*"
  839  # 3) remove any existing lines we will replace (so you don't end up with duplicates),
  840  #    then append the correct block at the end.
  841  grep -v -E '^(listeners=|advertised.listeners=|listener.security.protocol.map=|security.inter.broker.protocol=|ssl.keystore.location=|ssl.keystore.password=|ssl.key.password=|ssl.truststore.location=|ssl.truststore.password=|ssl.client.auth=|sasl.enabled.mechanisms=|listener.name.sasl_ssl.sasl.enabled.mechanisms=)' "$BROKER_CONF" > "${BROKER_CONF}.tmp"   && mv "${BROKER_CONF}.tmp" "$BROKER_CONF"
  842  cat >> "$BROKER_CONF" <<'EOF'
  843  # --- added for mTLS inter-broker + SASL/PLAIN over SSL external ---
  844  listeners=SSL://0.0.0.0:9092,SASL_SSL://0.0.0.0:9093
  845  advertised.listeners=SSL://localhost:9092,SASL_SSL://localhost:9093
  846  listener.security.protocol.map=SSL:SSL,SASL_SSL:SASL_SSL
  847  security.inter.broker.protocol=SSL
  848  ssl.keystore.location=/tmp/rbac-demo/broker.keystore.jks
  849  ssl.keystore.password=brokerpass
  850  ssl.key.password=brokerpass
  851  ssl.truststore.location=/tmp/rbac-demo/broker.truststore.jks
  852  ssl.truststore.password=brokertrustpass
  853  ssl.client.auth=required
  854  sasl.enabled.mechanisms=PLAIN
  855  listener.name.sasl_ssl.sasl.enabled.mechanisms=PLAIN
  856  EOF
  857  echo "Appended listener & SSL/SASL settings to $BROKER_CONF"
  858  mv ~/confluent-7.6.0/etc/kafka/server.properties.tmp ~/confluent-7.6.0/etc/kafka/server.properties
  859  cat >> ~/confluent-7.6.0/etc/kafka/server.properties <<'EOF'
  860  # --- added for mTLS inter-broker + SASL/PLAIN over SSL external ---
  861  listeners=SSL://0.0.0.0:9092,SASL_SSL://0.0.0.0:9093
  862  advertised.listeners=SSL://localhost:9092,SASL_SSL://localhost:9093
  863  listener.security.protocol.map=SSL:SSL,SASL_SSL:SASL_SSL
  864  security.inter.broker.protocol=SSL
  865  ssl.keystore.location=/tmp/rbac-demo/broker.keystore.jks
  866  ssl.keystore.password=brokerpass
  867  ssl.key.password=brokerpass
  868  ssl.truststore.location=/tmp/rbac-demo/broker.truststore.jks
  869  ssl.truststore.password=brokertrustpass
  870  ssl.client.auth=required
  871  sasl.enabled.mechanisms=PLAIN
  872  listener.name.sasl_ssl.sasl.enabled.mechanisms=PLAIN
  873  EOF
  874  grep -E 'listeners=|advertised.listeners|sasl|ssl.keystore' ~/confluent-7.6.0/etc/kafka/server.properties
  875  sed -i '/listener.name.external_sasl_ssl/d' ~/confluent-7.6.0/etc/kafka/server.properties
  876  sed -i '/plain.sasl.jaas.config/d' ~/confluent-7.6.0/etc/kafka/server.properties
  877  sed -i '/sasl.mechanism.inter.broker.protocol/d' ~/confluent-7.6.0/etc/kafka/server.properties
  878  # Remove duplicate listeners and ssl lines (keep only last occurrence)
  879  sed -i '0,/listeners=SSL/d' ~/confluent-7.6.0/etc/kafka/server.properties
  880  sed -i '0,/advertised.listeners=SSL/d' ~/confluent-7.6.0/etc/kafka/server.properties
  881  sed -i '0,/ssl.keystore.location=/d' ~/confluent-7.6.0/etc/kafka/server.properties
  882  sed -i '0,/ssl.keystore.password=/d' ~/confluent-7.6.0/etc/kafka/server.properties
  883  sed -i '0,/sasl.enabled.mechanisms=/d' ~/confluent-7.6.0/etc/kafka/server.properties
  884  sed -i '0,/listener.name.sasl_ssl.sasl.enabled.mechanisms=/d' ~/confluent-7.6.0/etc/kafka/server.properties
  885  cat >> ~/confluent-7.6.0/etc/kafka/server.properties <<'EOF'
  886  # --- Clean mTLS + SASL/PLAIN config ---
  887  listeners=SSL://0.0.0.0:9092,SASL_SSL://0.0.0.0:9093
  888  advertised.listeners=SSL://localhost:9092,SASL_SSL://localhost:9093
  889  listener.security.protocol.map=SSL:SSL,SASL_SSL:SASL_SSL
  890  security.inter.broker.protocol=SSL
  891  ssl.keystore.location=/tmp/rbac-demo/broker.keystore.jks
  892  ssl.keystore.password=brokerpass
  893  ssl.key.password=brokerpass
  894  ssl.truststore.location=/tmp/rbac-demo/broker.truststore.jks
  895  ssl.truststore.password=brokertrustpass
  896  ssl.client.auth=required
  897  sasl.enabled.mechanisms=PLAIN
  898  listener.name.sasl_ssl.sasl.enabled.mechanisms=PLAIN
  899  EOF
  900  grep -E 'listeners=|advertised.listeners|sasl|ssl.' ~/confluent-7.6.0/etc/kafka/server.properties
  901  sed -i '/^listeners=SSL/d' ~/confluent-7.6.0/etc/kafka/server.properties
  902  sed -i '/^advertised.listeners=SSL/d' ~/confluent-7.6.0/etc/kafka/server.properties
  903  sed -i '/listener.security.protocol.map=/d' ~/confluent-7.6.0/etc/kafka/server.properties
  904  sed -i '/security.inter.broker.protocol=/d' ~/confluent-7.6.0/etc/kafka/server.properties
  905  sed -i '/ssl.keystore.location=/d' ~/confluent-7.6.0/etc/kafka/server.properties
  906  sed -i '/ssl.keystore.password=/d' ~/confluent-7.6.0/etc/kafka/server.properties
  907  sed -i '/ssl.key.password=/d' ~/confluent-7.6.0/etc/kafka/server.properties
  908  sed -i '/ssl.truststore.location=/d' ~/confluent-7.6.0/etc/kafka/server.properties
  909  sed -i '/ssl.truststore.password=/d' ~/confluent-7.6.0/etc/kafka/server.properties
  910  sed -i '/ssl.client.auth=/d' ~/confluent-7.6.0/etc/kafka/server.properties
  911  sed -i '/^sasl.enabled.mechanisms=/d' ~/confluent-7.6.0/etc/kafka/server.properties
  912  sed -i '/listener.name.sasl_ssl.sasl.enabled.mechanisms=/d' ~/confluent-7.6.0/etc/kafka/server.properties
  913  cat >> ~/confluent-7.6.0/etc/kafka/server.properties <<'EOF'
  914  # --- Clean mTLS + SASL/PLAIN config ---
  915  listeners=SSL://0.0.0.0:9092,SASL_SSL://0.0.0.0:9093
  916  advertised.listeners=SSL://localhost:9092,SASL_SSL://localhost:9093
  917  listener.security.protocol.map=SSL:SSL,SASL_SSL:SASL_SSL
  918  security.inter.broker.protocol=SSL
  919  ssl.keystore.location=/tmp/rbac-demo/broker.keystore.jks
  920  ssl.keystore.password=brokerpass
  921  ssl.key.password=brokerpass
  922  ssl.truststore.location=/tmp/rbac-demo/broker.truststore.jks
  923  ssl.truststore.password=brokertrustpass
  924  ssl.client.auth=required
  925  sasl.enabled.mechanisms=PLAIN
  926  listener.name.sasl_ssl.sasl.enabled.mechanisms=PLAIN
  927  EOF
  928  grep -E 'listeners=|advertised.listeners|ssl.keystore|sasl.enabled|listener.name.sasl_ssl' ~/confluent-7.6.0/etc/kafka/server.properties
  929  cat >> ~/confluent-7.6.0/etc/kafka/server.properties <<'EOF'
  930  # Additional SSL settings required
  931  ssl.key.password=brokerpass
  932  ssl.truststore.location=/tmp/rbac-demo/broker.truststore.jks
  933  ssl.truststore.password=brokertrustpass
  934  ssl.client.auth=required
  935  listener.security.protocol.map=SSL:SSL,SASL_SSL:SASL_SSL
  936  security.inter.broker.protocol=SSL
  937  EOF
  938  grep -E 'ssl.key.password|ssl.truststore|client.auth|inter.broker|listener.security' ~/confluent-7.6.0/etc/kafka/server.properties
  939  sed -i '/ssl.key.password=/d' ~/confluent-7.6.0/etc/kafka/server.properties
  940  sed -i '/ssl.truststore.location=/d' ~/confluent-7.6.0/etc/kafka/server.properties
  941  sed -i '/ssl.truststore.password=/d' ~/confluent-7.6.0/etc/kafka/server.properties
  942  sed -i '/ssl.client.auth=/d' ~/confluent-7.6.0/etc/kafka/server.properties
  943  sed -i '/listener.security.protocol.map=/d' ~/confluent-7.6.0/etc/kafka/server.properties
  944  sed -i '/security.inter.broker.protocol=/d' ~/confluent-7.6.0/etc/kafka/server.properties
  945  cat >> ~/confluent-7.6.0/etc/kafka/server.properties <<'EOF'
  946  # --- Clean SSL + SASL/PLAIN settings ---
  947  listener.security.protocol.map=SSL:SSL,SASL_SSL:SASL_SSL
  948  security.inter.broker.protocol=SSL
  949  ssl.key.password=brokerpass
  950  ssl.truststore.location=/tmp/rbac-demo/broker.truststore.jks
  951  ssl.truststore.password=brokertrustpass
  952  ssl.client.auth=required
  953  EOF
  954  grep -E 'ssl.key.password|ssl.truststore|client.auth|inter.broker|listener.security' ~/confluent-7.6.0/etc/kafka/server.properties
  955  cat > /tmp/rbac-demo/kafka_server_jaas.conf << 'EOF'
  956  KafkaServer {
  957    org.apache.kafka.common.security.plain.PlainLoginModule required
  958    username="broker" password="broker-secret"
  959    user_alice="alice-secret"
  960    user_admin="admin-secret";
  961  };
  962  EOF
  963  export KAFKA_OPTS="-Djava.security.auth.login.config=/tmp/rbac-demo/kafka_server_jaas.conf"
  964  cat > /tmp/login.properties << 'EOF'
  965  admin=admin-secret
  966  alice=alice-secret
  967  mds=mds-secret
  968  EOF
  969  openssl genrsa -out /tmp/rbac-demo/tokenKeypair.pem 2048
  970  cat >> ~/confluent-7.6.0/etc/kafka/server.properties << 'EOF'
  971  ##############################
  972  # --- RBAC + MDS Settings ---
  973  ##############################
  974  # Enable Confluent Authorizer
  975  authorizer.class.name=io.confluent.kafka.security.authorizer.ConfluentServerAuthorizer
  976  confluent.authorizer.access.rule.providers=CONFLUENT,ZK_ACL
  977  # MDS listeners
  978  confluent.metadata.server.listeners=http://0.0.0.0:8090
  979  confluent.metadata.server.advertised.listeners=http://localhost:8090
  980  # Token signing key
  981  confluent.metadata.server.token.key.path=/tmp/rbac-demo/tokenKeypair.pem
  982  # Use BEARER authentication for RBAC
  983  confluent.metadata.server.authentication.method=BEARER
  984  # Hash Login Service (user store)
  985  confluent.metadata.server.user.store=FILE
  986  confluent.metadata.server.user.store.file.path=/tmp/login.properties
  987  # Super users for MDS and admin
  988  super.users=User:mds;User:admin
  989  EOF
  990  grep -E 'metadata.server|authorizer|super.users' ~/confluent-7.6.0/etc/kafka/server.properties
  991  ~/confluent-7.6.0/bin/kafka-server-start ~/confluent-7.6.0/etc/kafka/server.properties
  992  echo "zookeeper.connect=localhost:2181" >> ~/confluent-7.6.0/etc/kafka/server.properties
  993  ps aux | grep zookeeper
  994  export KAFKA_OPTS="-Djava.security.auth.login.config=/tmp/rbac-demo/kafka_server_jaas.conf"
  995  ~/confluent-7.6.0/bin/kafka-server-start ~/confluent-7.6.0/etc/kafka/server.properties
  996  wget https://packages.confluent.io/archive/7.6/confluent-7.6.0.tar.gz
  997  tar -xvzf confluent-7.6.0.tar.gz
  998  cd confluent-7.6.0
  999  ls bin | grep confluent
 1000  bin/kafka-server-start
 1001  bin/kafka-server-stop
 1002  set -euo pipefail
 1003  WORKDIR="$HOME/confluent-rbac"
 1004  echo "Using workspace: $WORKDIR"
 1005  mkdir -p "$WORKDIR"
 1006  cd "$WORKDIR"
 1007  echo "Generating token keypair (tokenKeypair.pem)..."
 1008  openssl genrsa -out tokenKeypair.pem 2048
 1009  cat > login.properties <<'EOF'
 1010  admin=admin-secret
 1011  alice=alice-secret
 1012  mds=mds-secret
 1013  EOF
 1014  echo "Created login.properties"
 1015  cat > docker-compose.yml <<'EOF'
 1016  version: '3.7'
 1017  services:
 1018    zookeeper:
 1019      image: confluentinc/cp-zookeeper:7.6.0
 1020      hostname: zookeeper
 1021      container_name: cr_zookeeper
 1022      environment:
 1023        ZOOKEEPER_CLIENT_PORT: 2181
 1024      ports:
 1025        - "2181:2181"
 1026    kafka:
 1027      image: confluentinc/cp-enterprise-kafka:7.6.0
 1028      hostname: kafka
 1029      container_name: cr_kafka
 1030      depends_on:
 1031        - zookeeper
 1032      ports:
 1033        - "9092:9092"
 1034        - "8090:8090"   # expose MDS (metadata service) port
 1035      environment:
 1036        # basic connectivity
 1037        KAFKA_BROKER_ID: 1
 1038        KAFKA_ZOOKEEPER_CONNECT: zookeeper:2181
 1039        KAFKA_ADVERTISED_LISTENERS: PLAINTEXT://localhost:9092
 1040        KAFKA_LISTENERS: PLAINTEXT://0.0.0.0:9092
 1041        # Enable Confluent RBAC authorizer (enterprise image contains the plugin)
 1042        KAFKA_AUTHORIZER_CLASS_NAME: io.confluent.kafka.security.authorizer.ConfluentServerAuthorizer
 1043        KAFKA_SUPER_USERS: "User:admin;User:mds"
 1044        # Configure Metadata Service (MDS)
 1045        KAFKA_CONFLUENT_METADATA_SERVER_LISTENERS: http://0.0.0.0:8090
 1046        KAFKA_CONFLUENT_METADATA_SERVER_ADVERTISED_LISTENERS: http://localhost:8090
 1047        KAFKA_CONFLUENT_METADATA_SERVER_TOKEN_KEY_PATH: /var/lib/confluent/tokenKeypair.pem
 1048        KAFKA_CONFLUENT_METADATA_SERVER_USER_STORE: FILE
 1049        KAFKA_CONFLUENT_METADATA_SERVER_USER_STORE_FILE_PATH: /var/lib/confluent/login.properties
 1050        KAFKA_CONFLUENT_METADATA_SERVER_AUTHENTICATION_METHOD: BEARER
 1051        # Keep auto topic creation enabled for quick tests
 1052        KAFKA_AUTO_CREATE_TOPICS_ENABLE: 'true'
 1053      volumes:
 1054        - ./tokenKeypair.pem:/var/lib/confluent/tokenKeypair.pem:ro
 1055        - ./login.properties:/var/lib/confluent/login.properties:ro
 1056    control-center:
 1057      image: confluentinc/cp-enterprise-control-center:7.6.0
 1058      hostname: control-center
 1059      container_name: cr_control-center
 1060      depends_on:
 1061        - kafka
 1062      ports:
 1063        - "9021:9021"
 1064      environment:
 1065        CONTROL_CENTER_BOOTSTRAP_SERVERS: PLAINTEXT://kafka:9092
 1066        CONTROL_CENTER_REST_ADVERTISED_HOST_NAME: localhost
 1067  EOF
 1068  echo "Created docker-compose.yml"
 1069  echo "Starting docker-compose stack..."
 1070  docker-compose up -d
 1071  sudo dockerd > /tmp/dockerd.log 2>&1 &
 1072  sleep 5
 1073  tail -n 80 /tmp/dockerd.log
 1074  ps aux | grep -E 'dockerd|docker' | sed -n '1,200p'
 1075  docker version
 1076  docker compose version
 1077  docker ps --format "table {{.Names}}\t{{.Status}}\t{{.Ports}}"
 1078  cd ~/confluent-rbac
 1079  # show the compose file to confirm it's there
 1080  ls -la docker-compose.yml || ls -la docker-compose.* || echo "No compose file in this folder"
 1081  # start services in detached mode
 1082  docker compose up -d
 1083  # shows process that listens on 2181
 1084  sudo ss -ltnp | grep ':2181' || sudo lsof -nP -iTCP:2181 -sTCP:LISTEN
 1085  ps -fp 69267
 1086  # and show full command line to see how it was started
 1087  sudo cat /proc/69267/cmdline | tr '\0' ' ' && echo
 1088  ~/confluent-7.6.0/bin/zookeeper-server-stop || true
 1089  sleep 2
 1090  # check if the process is gone and port freed
 1091  ps -fp 69267 || echo "process 69267 not found"
 1092  sudo ss -ltnp | grep ':2181' || echo "2181 is free"
 1093  cd ~/confluent-rbac
 1094  docker compose up -d
 1095  docker compose ps
 1096  curl -sS http://localhost:8090/v1/health || echo "MDS not responding (connection failed)"
 1097  docker logs cr_kafka --tail 200
 1098  docker logs cr_zookeeper --tail 200
 1099  docker compose ps
 1100  docker inspect -f '{{.Name}} -> {{range $net,$v := .NetworkSettings.Networks}}{{$net}} {{$v.IPAddress}}{{end}}' cr_kafka cr_zookeeper
 1101  cd ~/confluent-rbac
 1102  docker compose down
 1103  docker network ls | grep confluent || true
 1104  docker compose up -d
 1105  docker compose ps
 1106  docker logs cr_kafka --tail 200 | grep -i 'Started|Startup complete|Error'
 1107  docker logs cr_zookeeper --tail 200 | grep -i 'binding to port|Started'
 1108  docker exec -i cr_kafka bash -c 'cat > /etc/kafka/producer-sasl-plain.properties <<EOF
 1109  security.protocol=SASL_SSL
 1110  sasl.mechanism=PLAIN
 1111  sasl.jaas.config=org.apache.kafka.common.security.plain.PlainLoginModule required username="alice" password="pass123";
 1112  ssl.truststore.location=/etc/kafka/secrets/kafka.truststore.jks
 1113  ssl.truststore.password=confluent
 1114  EOF'
 1115  # show container status (all)
 1116  docker ps -a --filter "name=cr_kafka" --format "table {{.Names}}\t{{.Status}}\t{{.ExitCode}}\t{{.Ports}}"
 1117  docker ps -a --filter "name=cr_kafka" --format "table {{.Names}}\t{{.Status}}\t{{.Ports}}\t{{.ID}}"
 1118  docker logs cr_kafka --tail 500
 1119  cd ~/confluent-rbac || { echo "Directory ~/confluent-rbac not found"; exit 1; }
 1120  pwd
 1121  ls -l docker-compose.yml || { echo "docker-compose.yml not found in $(pwd)"; exit 1; }
 1122  cp docker-compose.yml docker-compose.yml.bak
 1123  awk '
 1124    $0 ~ /^services:/ {in_services=1}
 1125    in_services && $0 ~ /^[[:space:]]*kafka:/{in_kafka=1}
 1126    in_kafka && $0 ~ /^[[:space:]]*environment:/{print; print "      KAFKA_AUTHORIZER_CLASS_NAME: \"kafka.security.authorizer.AclAuthorizer\""; in_kafka=0; next}
 1127    {print}
 1128  ' docker-compose.yml.bak > docker-compose.yml.tmp && mv docker-compose.yml.tmp docker-compose.yml && echo "Inserted KAFKA_AUTHORIZER_CLASS_NAME into docker-compose.yml (backup at docker-compose.yml.bak)" || (echo "Automated insert failed — open docker-compose.yml.bak and add the env var manually under services -> kafka -> environment"; cp docker-compose.yml.bak docker-compose.yml)
 1129  ls -l ~/confluent-rbac/certs || echo "certs dir missing or not accessible"
 1130  chmod 644 ~/confluent-rbac/certs/*.jks ~/confluent-rbac/certs/*.crt 2>/dev/null || true
 1131  echo "Permissions fixed (if files existed).
 1132  cd ~/confluent-rbac || { echo "dir not found"; exit 1; }
 1133  # make certs dir
 1134  mkdir -p certs && cd certs
 1135  # 1) Create CA
 1136  openssl req -new -x509 -days 3650 -nodes   -subj "/CN=confluent-demo-ca"   -newkey rsa:4096 -keyout ca.key -out ca.crt
 1137  # 2) Create broker key & CSR
 1138  openssl req -new -nodes -newkey rsa:4096   -subj "/CN=kafka" -keyout kafka.key -out kafka.csr
 1139  # 3) SANs for broker cert (adjust if you use other hostnames)
 1140  cat > san.txt <<'EOF'
 1141  subjectAltName=DNS:kafka, DNS:localhost, IP:127.0.0.1
 1142  EOF
 1143  # 4) Sign broker CSR with CA
 1144  openssl x509 -req -in kafka.csr -CA ca.crt -CAkey ca.key -CAcreateserial   -out kafka.crt -days 3650 -sha256 -extfile san.txt
 1145  # 5) Export to PKCS12
 1146  openssl pkcs12 -export -in kafka.crt -inkey kafka.key -certfile ca.crt   -name kafka -passout pass:confluent -out kafka.p12
 1147  # 6) Create Java keystore from PKCS12
 1148  keytool -importkeystore -deststorepass confluent -destkeypass confluent   -destkeystore kafka.keystore.jks -srckeystore kafka.p12 -srcstoretype PKCS12   -srcstorepass confluent -alias kafka
 1149  # 7) Create truststore and import CA
 1150  keytool -keystore kafka.truststore.jks -storepass confluent -noprompt   -import -alias CA -file ca.crt
 1151  # 8) cleanup CSR/temp
 1152  rm -f kafka.csr san.txt kafka.p12
 1153  # run from ~/confluent-rbac/certs
 1154  cd ~/confluent-rbac/certs
 1155  # make certs readable and private keys secure
 1156  chmod 644 ca.crt kafka.crt kafka.keystore.jks kafka.truststore.jks || true
 1157  chmod 600 ca.key kafka.key || true
 1158  # show files
 1159  ls -l
 1160  docker compose up -d --force-recreate --remove-orphans cr_kafka || { echo "docker compose up failed"; docker compose ps; exit 1; }
 1161  cd ~/confluent-rbac || { echo "dir not found"; exit 1; }
 1162  # quick check container
 1163  if ! docker ps --filter "name=cr_kafka" --format '{{.Names}}' | grep -q cr_kafka; then   echo "cr_kafka container not running. Run 'docker compose up -d kafka' or check container name."; exit 1; fi
 1164  cd ~/confluent-rbac || true
 1165  docker-compose ps
 1166  docker ps --filter "name=cr_" --format "table {{.Names}}\t{{.Status}}\t{{.Ports}}"
 1167  # update + prereqs
 1168  sudo apt update
 1169  sudo apt install -y ca-certificates curl gnupg lsb-release
 1170  # add Docker's official GPG key and repo
 1171  sudo mkdir -p /etc/apt/keyrings
 1172  curl -fsSL https://download.docker.com/linux/ubuntu/gpg | sudo gpg --dearmor -o /etc/apt/keyrings/docker.gpg
 1173  echo   "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.gpg] https://download.docker.com/linux/ubuntu \
 1174    $(lsb_release -cs) stable" |   sudo tee /etc/apt/sources.list.d/docker.list > /dev/null
 1175  sudo apt update
 1176  sudo apt install -y docker-ce docker-ce-cli containerd.io docker-compose-plugin
 1177  # allow your user to use docker without sudo (log out/in or newgrp)
 1178  sudo usermod -aG docker $USER
 1179  newgrp docker || true
 1180  # verify
 1181  docker version
 1182  docker compose version
 1183  cd ~/confluent-rbac
 1184  echo "==== occurrences of the key (with line numbers) ===="
 1185  grep -n "KAFKA_AUTHORIZER_CLASS_NAME" -n docker-compose.yml || true
 1186  cd ~/confluent-rbac || { echo "dir not found"; exit 1; }
 1187  # 1) backup current compose (you already have backups, but make another safe copy)
 1188  cp docker-compose.yml docker-compose.yml.fix-auth.bak
 1189  echo "Backup written to docker-compose.yml.fix-auth.bak"
 1190  sed -i.bak '/ConfluentServerAuthorizer/d' docker-compose.yml || true
 1191  echo "Removed ConfluentServerAuthorizer lines (if present)."
 1192  echo "Occurrences after removal:"
 1193  grep -n "KAFKA_AUTHORIZER_CLASS_NAME" docker-compose.yml || true
 1194  if ! grep -q "KAFKA_AUTHORIZER_CLASS_NAME" docker-compose.yml; then   awk '
 1195      $0 ~ /^services:/ {in_services=1}
 1196      in_services && $0 ~ /^[[:space:]]*kafka:/{in_kafka=1}
 1197      in_kafka && $0 ~ /^[[:space:]]*environment:/{print; print "      KAFKA_AUTHORIZER_CLASS_NAME: \"kafka.security.authorizer.AclAuthorizer\""; in_kafka=0; next}
 1198      {print}
 1199    ' docker-compose.yml > docker-compose.yml.tmp && mv docker-compose.yml.tmp docker-compose.yml && echo "Inserted KAFKA_AUTHORIZER_CLASS_NAME under kafka.environment"; fi
 1200  echo "Final occurrences (should be 1):"
 1201  grep -n "KAFKA_AUTHORIZER_CLASS_NAME" docker-compose.yml || true
 1202  if ! docker ps >/dev/null 2>&1; then   echo "docker access failed — attempting to add $USER to docker group (requires sudo).";   sudo usermod -aG docker $USER && echo "Added $USER to docker group."
 1203    newgrp docker || true;   echo "Tried newgrp docker (may require re-login to fully take effect)."; fi
 1204  if docker ps >/dev/null 2>&1; then   echo "Bringing up kafka (no sudo)...";   docker compose up -d --force-recreate --remove-orphans cr_kafka || { echo "docker compose up failed; try running with sudo"; }; else   echo "Bringing up kafka with sudo...";   sudo docker compose up -d --force-recreate --remove-orphans cr_kafka || { echo "sudo docker compose up failed; aborting"; exit 1; }; fi
 1205  cd ~/confluent-rbac
 1206  # 1) List services defined in the compose file (quick check)
 1207  docker compose config --services
 1208  cd ~/confluent-rbac || { echo "dir not found"; exit 1; }
 1209  # 1) start/restore the kafka service
 1210  docker compose up -d --force-recreate --remove-orphans kafka || { echo "compose up failed (try with sudo)"; }
 1211  # show kafka-related containers
 1212  docker ps -a --filter "name=kafka" --format "table {{.Names}}\t{{.Status}}\t{{.Ports}}\t{{.ID}}"
 1213  # show last 200 lines of kafka logs
 1214  docker logs cr_kafka --tail 200 > /tmp/cr_kafka.lastlogs.txt 2>/dev/null || docker logs kafka --tail 200 > /tmp/cr_kafka.lastlogs.txt 2>/dev/null || true
 1215  # print the last 120 lines for quick inspection
 1216  sed -n '1,120p' /tmp/cr_kafka.lastlogs.txt
 1217  cd ~/confluent-rbac || { echo "dir not found"; exit 1; }
 1218  echo; echo "==== 1) Broker env (key KAFKA_*) ===="
 1219  docker inspect --format '{{json .Config.Env}}' cr_kafka | tr ',' '\n' | egrep 'KAFKA_|listeners|security' || true
 1220  echo; echo "==== 2) Show effective advertised.listeners from logs (grep) ===="
 1221  docker logs cr_kafka --tail 200 | egrep -i 'advertis|listeners|listener' | sed -n '1,120p' || true
 1222  cd ~/confluent-rbac || { echo "dir not found"; exit 1; }
 1223  cat > docker-compose.override.yml <<'YML'
 1224  version: '3.8'
 1225  services:
 1226    kafka:
 1227      environment:
 1228        - KAFKA_LISTENERS=INTERNAL://0.0.0.0:9093,EXTERNAL://0.0.0.0:9092
 1229        - KAFKA_ADVERTISED_LISTENERS=INTERNAL://kafka:9093,EXTERNAL://localhost:9092
 1230        - KAFKA_LISTENER_SECURITY_PROTOCOL_MAP=INTERNAL:SSL,EXTERNAL:SASL_SSL
 1231        - KAFKA_INTER_BROKER_LISTENER_NAME=INTERNAL
 1232        - KAFKA_SSL_ENDPOINT_IDENTIFICATION_ALGORITHM=
 1233        - KAFKA_SASL_ENABLED_MECHANISMS=PLAIN
 1234        - KAFKA_SASL_MECHANISM_INTER_BROKER_PROTOCOL=PLAIN
 1235  YML
 1236  echo "Wrote docker-compose.override.yml (inspect it if you want):"
 1237  sed -n '1,200p' docker-compose.override.yml
 1238  # bring up only kafka with the override (use sudo if needed)
 1239  docker compose up -d --force-recreate --remove-orphans kafka || sudo docker compose up -d --force-recreate --remove-orphans kafka
 1240  # quick container status
 1241  docker ps --filter "name=kafka" --format "table {{.Names}}\t{{.Status}}\t{{.Ports}}\t{{.ID}}" || sudo docker ps --filter "name=kafka" --format "table {{.Names}}\t{{.Status}}\t{{.Ports}}\t{{.ID}}"
 1242  # tail logs for 20s so you can confirm listeners/advertised lines (press Ctrl+C to stop)
 1243  timeout 20s docker logs -f kafka --tail 200 || timeout 20s sudo docker logs -f kafka --tail 200 || true
 1244  # capture last logs for inspection
 1245  docker logs kafka --tail 300 > /tmp/kafka.startup.logs 2>/dev/null || sudo docker logs kafka --tail 300 > /tmp/kafka.startup.logs 2>/dev/null
 1246  echo "Saved last logs to /tmp/kafka.startup.logs"
 1247  egrep -i 'advertis|listener|listeners|SASL|SSL|ERROR|Exception' /tmp/kafka.startup.logs | sed -n '1,80p' || true
 1248  # write producer config
 1249  docker exec -i kafka bash -c 'cat > /etc/kafka/producer-sasl-plain.properties <<EOF
 1250  security.protocol=SASL_SSL
 1251  sasl.mechanism=PLAIN
 1252  sasl.jaas.config=org.apache.kafka.common.security.plain.PlainLoginModule required username="alice" password="pass123";
 1253  ssl.truststore.location=/etc/kafka/secrets/kafka.truststore.jks
 1254  ssl.truststore.password=confluent
 1255  EOF'
 1256  # write consumer config
 1257  docker exec -i kafka bash -c 'cat > /etc/kafka/consumer-sasl-plain.properties <<EOF
 1258  security.protocol=SASL_SSL
 1259  sasl.mechanism=PLAIN
 1260  sasl.jaas.config=org.apache.kafka.common.security.plain.PlainLoginModule required username="alice" password="pass123";
 1261  ssl.truststore.location=/etc/kafka/secrets/kafka.truststore.jks
 1262  ssl.truststore.password=confluent
 1263  group.id=alice-group
 1264  auto.offset.reset=earliest
 1265  EOF'
 1266  # verify
 1267  docker exec kafka ls -l /etc/kafka/producer-sasl-plain.properties /etc/kafka/consumer-sasl-plain.properties || sudo docker exec kafka ls -l /etc/kafka/producer-sasl-plain.properties /etc/kafka/consumer-sasl-plain.properties
 1268  # confirm running kafka container name (should show cr_kafka Up)
 1269  docker ps --filter "name=kafka" --format "table {{.Names}}\t{{.Status}}\t{{.Ports}}\t{{.ID}}"
 1270  # capture and show the last 120 log lines (helps confirm listeners)
 1271  docker logs cr_kafka --tail 120 > /tmp/cr_kafka.lastlogs.txt
 1272  sed -n '1,120p' /tmp/cr_kafka.lastlogs.txt
 1273  # producer config
 1274  docker exec -i cr_kafka bash -c 'cat > /etc/kafka/producer-sasl-plain.properties <<EOF
 1275  security.protocol=SASL_SSL
 1276  sasl.mechanism=PLAIN
 1277  sasl.jaas.config=org.apache.kafka.common.security.plain.PlainLoginModule required username="alice" password="pass123";
 1278  ssl.truststore.location=/etc/kafka/secrets/kafka.truststore.jks
 1279  ssl.truststore.password=confluent
 1280  EOF'
 1281  # consumer config
 1282  docker exec -i cr_kafka bash -c 'cat > /etc/kafka/consumer-sasl-plain.properties <<EOF
 1283  security.protocol=SASL_SSL
 1284  sasl.mechanism=PLAIN
 1285  sasl.jaas.config=org.apache.kafka.common.security.plain.PlainLoginModule required username="alice" password="pass123";
 1286  ssl.truststore.location=/etc/kafka/secrets/kafka.truststore.jks
 1287  ssl.truststore.password=confluent
 1288  group.id=alice-group
 1289  auto.offset.reset=earliest
 1290  EOF'
 1291  # verify files exist in container
 1292  docker exec cr_kafka ls -l /etc/kafka/producer-sasl-plain.properties /etc/kafka/consumer-sasl-plain.properties
 1293  cd ~/confluent-rbac || { echo "dir not found"; exit 1; }
 1294  # 1) write an override that includes listeners + keystore/truststore settings
 1295  cat > docker-compose.override.yml <<'YML'
 1296  version: '3.8'
 1297  services:
 1298    kafka:
 1299      environment:
 1300        - KAFKA_LISTENERS=INTERNAL://0.0.0.0:9093,EXTERNAL://0.0.0.0:9092
 1301        - KAFKA_ADVERTISED_LISTENERS=INTERNAL://kafka:9093,EXTERNAL://localhost:9092
 1302        - KAFKA_LISTENER_SECURITY_PROTOCOL_MAP=INTERNAL:SSL,EXTERNAL:SASL_SSL
 1303        - KAFKA_INTER_BROKER_LISTENER_NAME=INTERNAL
 1304        - KAFKA_SSL_ENDPOINT_IDENTIFICATION_ALGORITHM=
 1305        - KAFKA_SASL_ENABLED_MECHANISMS=PLAIN
 1306        - KAFKA_SASL_MECHANISM_INTER_BROKER_PROTOCOL=PLAIN
 1307        # SSL keystore/truststore for INTERNAL (inter-broker) and server SSL
 1308        - KAFKA_SSL_KEYSTORE_LOCATION=/etc/kafka/secrets/kafka.keystore.jks
 1309        - KAFKA_SSL_KEYSTORE_PASSWORD=confluent
 1310        - KAFKA_SSL_KEY_PASSWORD=confluent
 1311        - KAFKA_SSL_TRUSTSTORE_LOCATION=/etc/kafka/secrets/kafka.truststore.jks
 1312        - KAFKA_SSL_TRUSTSTORE_PASSWORD=confluent
 1313        # (optional) require client auth on INTERNAL if you want mutual TLS:
 1314        # - KAFKA_SSL_CLIENT_AUTH=required
 1315  YML
 1316  echo "Wrote docker-compose.override.yml (inspect if you want):"
 1317  sed -n '1,200p' docker-compose.override.yml
 1318  # 2) ensure the mounted cert files are readable by container
 1319  chmod 644 ./certs/*.jks ./certs/*.crt 2>/dev/null || true
 1320  chmod 600 ./certs/*.key 2>/dev/null || true
 1321  ls -l ./certs
 1322  # 3) recreate only the kafka service so changes take effect
 1323  docker compose up -d --force-recreate --remove-orphans kafka || { echo "docker compose up failed; consider running with sudo"; }
 1324  # 4) show kafka container status
 1325  docker ps --filter "name=kafka" --format "table {{.Names}}\t{{.Status}}\t{{.Ports}}\t{{.ID}}"
 1326  # 5) tail logs for 30s so you can watch startup (Ctrl+C to stop)
 1327  timeout 30s docker logs -f kafka --tail 200 || timeout 30s docker logs -f cr_kafka --tail 200 || true
 1328  # 6) save last logs for inspection
 1329  docker logs kafka --tail 400 > /tmp/kafka.startup.logs 2>/dev/null || docker logs cr_kafka --tail 400 > /tmp/kafka.startup.logs 2>/dev/null
 1330  echo "Saved logs: /tmp/kafka.startup.logs"
 1331  egrep -i "advertis|listener|listeners|SSL|SASL|ERROR|Exception" /tmp/kafka.startup.logs | sed -n '1,120p' || true
 1332  cd ~/confluent-rbac || { echo "dir not found"; exit 1; }
 1333  # 1) write an override that includes listeners + keystore/truststore settings
 1334  cat > docker-compose.override.yml <<'YML'
 1335  version: '3.8'
 1336  services:
 1337    kafka:
 1338      environment:
 1339        - KAFKA_LISTENERS=INTERNAL://0.0.0.0:9093,EXTERNAL://0.0.0.0:9092
 1340        - KAFKA_ADVERTISED_LISTENERS=INTERNAL://kafka:9093,EXTERNAL://localhost:9092
 1341        - KAFKA_LISTENER_SECURITY_PROTOCOL_MAP=INTERNAL:SSL,EXTERNAL:SASL_SSL
 1342        - KAFKA_INTER_BROKER_LISTENER_NAME=INTERNAL
 1343        - KAFKA_SSL_ENDPOINT_IDENTIFICATION_ALGORITHM=
 1344        - KAFKA_SASL_ENABLED_MECHANISMS=PLAIN
 1345        - KAFKA_SASL_MECHANISM_INTER_BROKER_PROTOCOL=PLAIN
 1346        # SSL keystore/truststore for INTERNAL (inter-broker) and server SSL
 1347        - KAFKA_SSL_KEYSTORE_LOCATION=/etc/kafka/secrets/kafka.keystore.jks
 1348        - KAFKA_SSL_KEYSTORE_PASSWORD=confluent
 1349        - KAFKA_SSL_KEY_PASSWORD=confluent
 1350        - KAFKA_SSL_TRUSTSTORE_LOCATION=/etc/kafka/secrets/kafka.truststore.jks
 1351        - KAFKA_SSL_TRUSTSTORE_PASSWORD=confluent
 1352        # (optional) require client auth on INTERNAL if you want mutual TLS:
 1353        # - KAFKA_SSL_CLIENT_AUTH=required
 1354  YML
 1355  echo "Wrote docker-compose.override.yml (inspect if you want):"
 1356  sed -n '1,200p' docker-compose.override.yml
 1357  # 2) ensure the mounted cert files are readable by container
 1358  chmod 644 ./certs/*.jks ./certs/*.crt 2>/dev/null || true
 1359  chmod 600 ./certs/*.key 2>/dev/null || true
 1360  ls -l ./certs
 1361  # 3) recreate only the kafka service so changes take effect
 1362  docker compose up -d --force-recreate --remove-orphans kafka || { echo "docker compose up failed; consider running with sudo"; }
 1363  # 4) show kafka container status
 1364  docker ps --filter "name=kafka" --format "table {{.Names}}\t{{.Status}}\t{{.Ports}}\t{{.ID}}"
 1365  # 5) tail logs for 30s so you can watch startup (Ctrl+C to stop)
 1366  timeout 30s docker logs -f kafka --tail 200 || timeout 30s docker logs -f cr_kafka --tail 200 || true
 1367  # 6) save last logs for inspection
 1368  docker logs kafka --tail 400 > /tmp/kafka.startup.logs 2>/dev/null || docker logs cr_kafka --tail 400 > /tmp/kafka.startup.logs 2>/dev/null
 1369  echo "Saved logs: /tmp/kafka.startup.logs"
 1370  egrep -i "advertis|listener|listeners|SSL|SASL|ERROR|Exception" /tmp/kafka.startup.logs | sed -n '1,120p' || true
 1371  cd ~/confluent-rbac || { echo "dir not found"; exit 1; }
 1372  cat > docker-compose.override.yml <<'YML'
 1373  version: '3.8'
 1374  services:
 1375    kafka:
 1376      volumes:
 1377        - ./certs:/etc/kafka/secrets:ro
 1378  YML
 1379  echo "Override written (docker-compose.override.yml):"
 1380  sed -n '1,200p' docker-compose.override.yml
 1381  ls -l ./certs || { echo "certs dir missing - create certs first"; exit 1; }
 1382  chmod 644 ./certs/*.jks ./certs/*.crt 2>/dev/null || true
 1383  chmod 600 ./certs/*.key 2>/dev/null || true
 1384  # recreate the kafka service (use sudo if needed)
 1385  docker compose up -d --force-recreate --remove-orphans kafka || sudo docker compose up -d --force-recreate --remove-orphans kafka
 1386  # show mounts for the container
 1387  docker inspect --format '{{range .Mounts}}{{println .Source "->" .Destination}}{{end}}' cr_kafka || docker inspect --format '{{range .Mounts}}{{println .Source "->" .Destination}}{{end}}' kafka
 1388  # check files inside container (should list kafka.keystore.jks etc)
 1389  docker exec -it cr_kafka bash -c 'ls -l /etc/kafka/secrets || echo "no secrets dir inside container"'
 1390  # tail logs to watch startup
 1391  docker logs -f cr_kafka --tail 200
 1392  cd ~/confluent-rbac || { echo "dir not found"; exit 1; }
 1393  # quick check container
 1394  if ! docker ps --filter "name=cr_kafka" --format '{{.Names}}' | grep -q cr_kafka; then   echo "cr_kafka container not running. Run 'docker compose up -d kafka' or check container name."; exit 1; fi
 1395  echo "==== 1) create topic (idempotent) ===="
 1396  docker exec -i cr_kafka bash -c "kafka-topics --create --bootstrap-server localhost:9092 --replication-factor 1 --partitions 1 --topic acl-demo || true"
 1397  echo; echo "==== 2) allow ANONYMOUS on cluster ===="
 1398  docker exec -i cr_kafka bash -c "kafka-acls --bootstrap-server localhost:9092 --add --allow-principal 'User:ANONYMOUS' --operation All --cluster || true"
 1399  echo; echo "==== 3) allow ANONYMOUS on topic acl-demo ===="
 1400  docker exec -i cr_kafka bash -c "kafka-acls --bootstrap-server localhost:9092 --add --allow-principal 'User:ANONYMOUS' --operation All --topic acl-demo || true"
 1401  echo; echo "==== 4) allow ANONYMOUS on group alice-group ===="
 1402  docker exec -i cr_kafka bash -c "kafka-acls --bootstrap-server localhost:9092 --add --allow-principal 'User:ANONYMOUS' --operation All --group alice-group || true"
 1403  echo; echo "==== 5) list ACLs (filtered) ===="
 1404  docker exec -i cr_kafka bash -c "kafka-acls --bootstrap-server localhost:9092 --list | egrep -i 'ANONYMOUS|acl-demo|alice-group' || true"
 1405  echo; echo "==== 6) produce one test message ===="
 1406  docker exec -i cr_kafka bash -c "printf 'hello-anon\n' | kafka-console-producer --broker-list localhost:9092 --topic acl-demo --timeout-ms 60000 || true"
 1407  echo; echo "==== 7) consume one test message ===="
 1408  docker exec -i cr_kafka bash -c "kafka-console-consumer --bootstrap-server localhost:9092 --topic acl-demo --from-beginning --max-messages 1 --timeout-ms 10000 || true"
 1409  echo; echo "Done. If the consumer printed 'hello-anon' and step 5 shows the ACL entries, paste those outputs here. To remove these test ACLs later, I can give the commands."
 1410  cd ~/confluent-rbac
 1411  docker ps --format "table {{.Names}}\t{{.Status}}"
 1412  sudo mkdir -p /etc/kafka/secrets
 1413  sudo mkdir -p /etc/kafka/mds
 1414  mkdir -p ~/kafka-security-demo/config
 1415  # Broker keystore
 1416  keytool -genkey -alias broker -keystore /etc/kafka/secrets/broker.keystore.jks   -storepass changeit -keypass changeit -dname "CN=broker,O=Demo,L=BLR,C=IN"
 1417  # Broker truststore
 1418  keytool -import -alias brokerCA -file ca-cert.pem   -keystore /etc/kafka/secrets/broker.truststore.jks -storepass changeit -noprompt
 1419  # Interbroker truststore
 1420  keytool -import -alias interCA -file ca-cert.pem   -keystore /etc/kafka/secrets/interbroker.truststore.jks -storepass changeit -noprompt
 1421  keytool -genkey -alias broker   -keystore /etc/kafka/secrets/broker.keystore.jks   -storepass changeit -keypass changeit   -dname "CN=broker,O=Demo,L=BLR,C=IN"   -keyalg RSA
 1422  sudo keytool -genkey -alias broker   -keystore /etc/kafka/secrets/broker.keystore.jks   -storepass changeit -keypass changeit   -dname "CN=broker,O=Demo,L=BLR,C=IN"   -keyalg RSA
 1423  openssl req -new -x509 -keyout /etc/kafka/secrets/ca-key.pem   -out /etc/kafka/secrets/ca-cert.pem   -days 365 -nodes   -subj "/CN=DemoCA/O=Demo/L=BLR/C=IN"
 1424  sudo openssl req -new -x509   -keyout /etc/kafka/secrets/ca-key.pem   -out /etc/kafka/secrets/ca-cert.pem   -days 365 -nodes   -subj "/CN=DemoCA/O=Demo/L=BLR/C=IN"
 1425  sudo keytool -certreq -alias broker   -keystore /etc/kafka/secrets/broker.keystore.jks   -file /etc/kafka/secrets/broker.csr   -storepass changeit
 1426  sudo openssl x509 -req -in /etc/kafka/secrets/broker.csr   -CA /etc/kafka/secrets/ca-cert.pem -CAkey /etc/kafka/secrets/ca-key.pem   -CAcreateserial -out /etc/kafka/secrets/broker-signed.crt   -days 365 -sha256
 1427  sudo keytool -import -alias brokerCA   -file /etc/kafka/secrets/ca-cert.pem   -keystore /etc/kafka/secrets/broker.keystore.jks   -storepass changeit -noprompt
 1428  sudo keytool -import -alias broker   -file /etc/kafka/secrets/broker-signed.crt   -keystore /etc/kafka/secrets/broker.keystore.jks   -storepass changeit
 1429  sudo keytool -import -alias brokerCA   -file /etc/kafka/secrets/ca-cert.pem   -keystore /etc/kafka/secrets/broker.truststore.jks   -storepass changeit -noprompt
 1430  sudo keytool -import -alias interCA   -file /etc/kafka/secrets/ca-cert.pem   -keystore /etc/kafka/secrets/interbroker.truststore.jks   -storepass changeit -noprompt
 1431  sudo mkdir -p /etc/kafka/mds
 1432  cat <<EOF | sudo tee /etc/kafka/mds/mds-users.properties
mds_admin: {bcrypt}$2a$10$YDrk... ,Administrator
alice: {bcrypt}$2a$10$kZ0... ,DeveloperRead,ResourceOwner
EOF

 1433  python3 -c 'import bcrypt; print(bcrypt.hashpw(b"alice-secret", bcrypt.gensalt()).decode())'
 1434  cat <<EOF > ~/kafka-security-demo/config/broker-jaas.conf
listener.name.sasl_ssl.plain.sasl.jaas.config=org.apache.kafka.common.security.plain.PlainLoginModule required   username="broker" password="broker-secret"   user_alice="alice-secret";
EOF

 1435  cat <<EOF > ~/kafka-security-demo/config/client-sasl-plain-ssl.properties
security.protocol=SASL_SSL
sasl.mechanism=PLAIN
sasl.jaas.config=org.apache.kafka.common.security.plain.PlainLoginModule required username="alice" password="alice-secret";
ssl.truststore.location=/etc/kafka/secrets/broker.truststore.jks
ssl.truststore.password=changeit
EOF

 1436  cat <<EOF > ~/kafka-security-demo/config/server-rbac.properties
listeners=SASL_SSL://0.0.0.0:9093,INTERNAL://0.0.0.0:9092
advertised.listeners=SASL_SSL://localhost:9093,INTERNAL://localhost:9092
listener.security.protocol.map=SASL_SSL:SASL_SSL,INTERNAL:SSL
inter.broker.listener.name=INTERNAL

ssl.keystore.location=/etc/kafka/secrets/broker.keystore.jks
ssl.keystore.password=changeit
ssl.key.password=changeit
ssl.truststore.location=/etc/kafka/secrets/broker.truststore.jks
ssl.truststore.password=changeit

listener.name.internal.ssl.client.auth=required
listener.name.internal.ssl.truststore.location=/etc/kafka/secrets/interbroker.truststore.jks
listener.name.internal.ssl.truststore.password=changeit
listener.name.internal.ssl.keystore.location=/etc/kafka/secrets/broker.keystore.jks
listener.name.internal.ssl.keystore.password=changeit
listener.name.internal.ssl.key.password=changeit

listener.name.sasl_ssl.sasl.enabled.mechanisms=PLAIN
listener.name.sasl_ssl.sasl.mechanism=PLAIN
include=~/kafka-security-demo/config/broker-jaas.conf

confluent.authorizer.class=io.confluent.kafka.security.authorizer.ConfluentServerAuthorizer
allow.everyone.if.no.acl=false
super.users=User:mds_admin

confluent.metadata.server.listeners=http://0.0.0.0:8090
confluent.metadata.server.authentication.method=BASIC
confluent.metadata.server.userstore=file:/etc/kafka/mds/mds-users.properties
confluent.metadata.server.token.key.path=/etc/kafka/mds/token.key
confluent.metadata.bootstrap.server.urls=http://localhost:8090
EOF

 1437  sudo openssl genrsa -out /etc/kafka/mds/token.key 2048
 1438  bin/kafka-server-start ~/kafka-security-demo/config/server-rbac.properties
 1439  cat <<EOF > ~/kafka-security-demo/config/server-rbac.properties
listeners=SASL_SSL://0.0.0.0:9093,INTERNAL://0.0.0.0:9092
advertised.listeners=SASL_SSL://localhost:9093,INTERNAL://localhost:9092
listener.security.protocol.map=SASL_SSL:SASL_SSL,INTERNAL:SSL
inter.broker.listener.name=INTERNAL

ssl.keystore.location=/etc/kafka/secrets/broker.keystore.jks
ssl.keystore.password=changeit
ssl.key.password=changeit
ssl.truststore.location=/etc/kafka/secrets/broker.truststore.jks
ssl.truststore.password=changeit

listener.name.internal.ssl.client.auth=required
listener.name.internal.ssl.truststore.location=/etc/kafka/secrets/interbroker.truststore.jks
listener.name.internal.ssl.truststore.password=changeit
listener.name.internal.ssl.keystore.location=/etc/kafka/secrets/broker.keystore.jks
listener.name.internal.ssl.keystore.password=changeit
listener.name.internal.ssl.key.password=changeit

listener.name.sasl_ssl.sasl.enabled.mechanisms=PLAIN
listener.name.sasl_ssl.sasl.mechanism=PLAIN
include=~/kafka-security-demo/config/broker-jaas.conf

confluent.authorizer.class=io.confluent.kafka.security.authorizer.ConfluentServerAuthorizer
allow.everyone.if.no.acl=false
super.users=User:mds_admin

confluent.metadata.server.listeners=http://0.0.0.0:8090
confluent.metadata.server.authentication.method=BASIC
confluent.metadata.server.userstore=file:/etc/kafka/mds/mds-users.properties
confluent.metadata.server.token.key.path=/etc/kafka/mds/token.key
confluent.metadata.bootstrap.server.urls=http://localhost:8090
EOF

 1440  cd /home/suhasss/confluent-7.6.0
 1441  bin/kafka-server-start ~/kafka-security-demo/config/server-rbac.properties
 1442  cat <<EOF >> ~/kafka-security-demo/config/server-rbac.properties
process.roles=broker,controller
node.id=1
controller.quorum.voters=1@localhost:9094
listeners=SASL_SSL://0.0.0.0:9093,INTERNAL://0.0.0.0:9092,CONTROLLER://0.0.0.0:9094
listener.security.protocol.map=SASL_SSL:SASL_SSL,INTERNAL:SSL,CONTROLLER:PLAINTEXT
inter.broker.listener.name=INTERNAL
EOF

 1443  echo "zookeeper.connect=localhost:2181" | tee -a ~/kafka-security-demo/config/server-rbac.properties
 1444  bin/kafka-server-start ~/kafka-security-demo/config/server-rbac.properties
 1445  # Add ZK connect and remove any KRaft-specific entries if you added them earlier
 1446  sed -i '/^process.roles=/d' ~/kafka-security-demo/config/server-rbac.properties
 1447  sed -i '/^node.id=/d' ~/kafka-security-demo/config/server-rbac.properties
 1448  sed -i '/^controller.quorum.voters=/d' ~/kafka-security-demo/config/server-rbac.properties
 1449  sed -i '/^controller.listener.names=/d' ~/kafka-security-demo/config/server-rbac.properties
 1450  echo "zookeeper.connect=localhost:2181" | tee -a ~/kafka-security-demo/config/server-rbac.properties
 1451  cd /home/suhasss/confluent-7.6.0
 1452  # Start ZooKeeper in a separate terminal or tmux pane
 1453  bin/zookeeper-server-start etc/kafka/zookeeper.properties
 1454  # Start Kafka broker with your RBAC/SSL config
 1455  bin/kafka-server-start ~/kafka-security-demo/config/server-rbac.properties
 1456  ps -ef | grep zookeeper
 1457  netstat -tulnp | grep 2181
 1458  tail -f /var/log/kafka/zookeeper.log
 1459  ss -tulnp | grep 2181
 1460  SECRETS=/home/suhasss/kafka-security-demo/secrets
 1461  STOREPASS=changeit
 1462  KEYPASS=changeit
 1463  rm -f $SECRETS/broker.keystore.jks $SECRETS/broker.truststore.jks broker.cer
 1464  keytool -genkeypair -alias broker   -dname "CN=127.0.0.1, OU=Dev, O=Demo, L=Bengaluru, S=KA, C=IN"   -keyalg RSA -keysize 2048 -sigalg SHA256withRSA   -keystore $SECRETS/broker.keystore.jks   -storepass "$STOREPASS" -keypass "$KEYPASS" -validity 365   -ext "SAN=IP:127.0.0.1,DNS:localhost,DNS:Suhas.localdomain"
 1465  keytool -export -alias broker -keystore $SECRETS/broker.keystore.jks   -storepass "$STOREPASS" -file broker.cer
 1466  keytool -import -noprompt -alias broker -file broker.cer   -keystore $SECRETS/broker.truststore.jks -storepass "$STOREPASS"
 1467  keytool -list -v -keystore $SECRETS/broker.keystore.jks -storepass "$STOREPASS" | grep -i "SubjectAlternativeName"
 1468  SECRETS=/home/suhasss/kafka-security-demo/secrets
 1469  STOREPASS=changeit
 1470  KEYPASS=changeit
 1471  rm -f $SECRETS/broker.keystore.jks $SECRETS/broker.truststore.jks broker.csr broker.cer
 1472  keytool -genkeypair -alias broker   -dname "CN=127.0.0.1, OU=Dev, O=Demo, L=Bengaluru, S=KA, C=IN"   -keyalg RSA -keysize 2048 -sigalg SHA256withRSA   -keystore $SECRETS/broker.keystore.jks   -storepass "$STOREPASS" -keypass "$KEYPASS" -validity 365
 1473  keytool -certreq -alias broker   -keystore $SECRETS/broker.keystore.jks   -storepass "$STOREPASS" -file broker.csr
 1474  keytool -gencert -alias broker   -infile broker.csr -outfile broker.cer   -keystore $SECRETS/broker.keystore.jks   -storepass "$STOREPASS"   -ext "SAN=IP:127.0.0.1,DNS:localhost,DNS:Suhas.localdomain"   -validity 365
 1475  keytool -importcert -alias broker -file broker.cer   -keystore $SECRETS/broker.keystore.jks -storepass "$STOREPASS"
 1476  keytool -import -noprompt -alias broker -file broker.cer   -keystore $SECRETS/broker.truststore.jks -storepass "$STOREPASS"
 1477  keytool -list -v -keystore $SECRETS/broker.keystore.jks -storepass "$STOREPASS" | grep -i "SubjectAlternativeName"
 1478  pkill -f kafka.Kafka || true
 1479  rm -rf /tmp/kafka-logs /tmp/broker-logs/*
 1480  mkdir -p /tmp/broker-logs
 1481  env -i PATH="$PATH" HOME="$HOME"   KAFKA_OPTS="-Djava.security.auth.login.config=$HOME/kafka-security-demo/config/kafka_server_jaas.conf"   KAFKA_LOG4J_OPTS="-Dkafka.logs.dir=/tmp/broker-logs"   ~/confluent-7.6.0/bin/kafka-server-start ~/confluent-7.6.0/etc/kafka/server.properties   --override zookeeper.connect=localhost:2181   --override listeners=SASL_SSL://0.0.0.0:9093   --override advertised.listeners=SASL_SSL://127.0.0.1:9093   --override listener.security.protocol.map=SASL_SSL:SASL_SSL   --override inter.broker.listener.name=SASL_SSL   --override sasl.enabled.mechanisms=PLAIN   --override sasl.mechanism.inter.broker.protocol=PLAIN   --override ssl.client.auth=required   --override ssl.keystore.location=$SECRETS/broker.keystore.jks   --override ssl.keystore.password=changeit   --override ssl.key.password=changeit   --override ssl.truststore.location=$SECRETS/broker.truststore.jks   --override ssl.truststore.password=changeit   > /tmp/broker.out 2>&1 &
 1482  sleep 6
 1483  ss -ltnp | grep 9093 || echo "Port 9093 not listening"
 1484  tail -n 200 /tmp/broker.out | egrep -i 'ERROR|FATAL|exception' || echo "No fatal errors"
 1485  openssl s_client -connect 127.0.0.1:9093 -tls1_2 -servername 127.0.0.1 </dev/null | egrep -i 'Protocol|subject|issuer|Verify return code'
 1486  keytool -list -v -keystore $SECRETS/broker.keystore.jks -storepass "$STOREPASS" | sed -n '/SubjectAlternativeName/,/Issuer/p'
 1487  cat > /tmp/broker-overrides.properties <<'EOF'
zookeeper.connect=localhost:2181

listeners=SASL_SSL://0.0.0.0:9093
advertised.listeners=SASL_SSL://127.0.0.1:9093
listener.security.protocol.map=SASL_SSL:SASL_SSL
inter.broker.listener.name=SASL_SSL

sasl.enabled.mechanisms=PLAIN
sasl.mechanism.inter.broker.protocol=PLAIN

ssl.client.auth=required
ssl.keystore.location=/home/suhasss/kafka-security-demo/secrets/broker.keystore.jks
ssl.keystore.password=changeit
ssl.key.password=changeit
ssl.truststore.location=/home/suhasss/kafka-security-demo/secrets/broker.truststore.jks
ssl.truststore.password=changeit
EOF

 1488  pkill -f kafka.Kafka || true
 1489  rm -rf /tmp/kafka-logs /tmp/broker-logs/*
 1490  mkdir -p /tmp/broker-logs
 1491  env -i PATH="$PATH" HOME="$HOME"   KAFKA_OPTS="-Djava.security.auth.login.config=$HOME/kafka-security-demo/config/kafka_server_jaas.conf"   KAFKA_LOG4J_OPTS="-Dkafka.logs.dir=/tmp/broker-logs"   ~/confluent-7.6.0/bin/kafka-server-start ~/confluent-7.6.0/etc/kafka/server.properties   --override-property-file /tmp/broker-overrides.properties   > /tmp/broker.out 2>&1 &
 1492  sleep 6
 1493  ss -ltnp | grep 9093 || echo "Port 9093 not listening"
 1494  tail -n 200 /tmp/broker.out | egrep -i 'ERROR|FATAL|exception' || echo "No fatal errors"
 1495  openssl s_client -connect 127.0.0.1:9093 -tls1_2 -servername 127.0.0.1 </dev/null | egrep -i 'Protocol|subject|issuer|Verify return code'
 1496  tail -n 400 /tmp/broker.out
 1497  ls ~/confluent-7.6.0/etc/kafka/log4j.properties
 1498  KAFKA_LOG4J_OPTS="-Dlog4j.configuration=file:$HOME/confluent-7.6.0/etc/kafka/log4j.properties -Dkafka.logs.dir=/tmp/broker-logs"
 1499  BASE=~/confluent-7.6.0/etc/kafka/server.properties
 1500  MERGED=/tmp/server-merged.properties
 1501  cp "$BASE" "$MERGED"
 1502  cat >> "$MERGED" <<'EOF'
zookeeper.connect=localhost:2181

listeners=SASL_SSL://0.0.0.0:9093
advertised.listeners=SASL_SSL://127.0.0.1:9093
listener.security.protocol.map=SASL_SSL:SASL_SSL
inter.broker.listener.name=SASL_SSL

sasl.enabled.mechanisms=PLAIN
sasl.mechanism.inter.broker.protocol=PLAIN

ssl.client.auth=required
ssl.keystore.location=/home/suhasss/kafka-security-demo/secrets/broker.keystore.jks
ssl.keystore.password=changeit
ssl.key.password=changeit
ssl.truststore.location=/home/suhasss/kafka-security-demo/secrets/broker.truststore.jks
ssl.truststore.password=changeit
EOF

 1503  pkill -f kafka.Kafka || true
 1504  rm -rf /tmp/kafka-logs /tmp/broker-logs/*
 1505  mkdir -p /tmp/broker-logs
 1506  env -i PATH="$PATH" HOME="$HOME"   KAFKA_OPTS="-Djava.security.auth.login.config=$HOME/kafka-security-demo/config/kafka_server_jaas.conf"   KAFKA_LOG4J_OPTS="-Dlog4j.configuration=file:$HOME/confluent-7.6.0/etc/kafka/log4j.properties -Dkafka.logs.dir=/tmp/broker-logs"   ~/confluent-7.6.0/bin/kafka-server-start "$MERGED"   > /tmp/broker.out 2>&1 &
 1507  sleep 6
 1508  ss -ltnp | grep 9093 || echo "Port 9093 not listening"
 1509  tail -n 120 /tmp/broker.out
 1510  tail -n 120 /tmp/broker-logs/server.log
 1511  grep -n 'security.inter.broker.protocol' ~/confluent-7.6.0/etc/kafka/server.properties || echo "Not in base"
 1512  grep -n 'security.inter.broker.protocol' /tmp/server-merged.properties || echo "Not in merged"
 1513  sed -i '/^security\.inter\.broker\.protocol/d' /tmp/server-merged.properties
 1514  grep -n 'security.inter.broker.protocol' /tmp/server-merged.properties || echo "Removed successfully"
 1515  pkill -f kafka.Kafka || true
 1516  rm -rf /tmp/kafka-logs /tmp/broker-logs/*
 1517  mkdir -p /tmp/broker-logs
 1518  env -i PATH="$PATH" HOME="$HOME"   KAFKA_OPTS="-Djava.security.auth.login.config=$HOME/kafka-security-demo/config/kafka_server_jaas.conf"   KAFKA_LOG4J_OPTS="-Dlog4j.configuration=file:$HOME/confluent-7.6.0/etc/kafka/log4j.properties -Dkafka.logs.dir=/tmp/broker-logs"   ~/confluent-7.6.0/bin/kafka-server-start /tmp/server-merged.properties   > /tmp/broker.out 2>&1 &
 1519  sleep 6
 1520  ss -ltnp | grep 9093 || echo "Port 9093 not listening"
 1521  tail -n 120 /tmp/broker-logs/server.log | egrep -i 'ERROR|FATAL|exception' || echo "No fatal errors"
 1522  egrep -n 'authorizer\.class\.name|super\.users|allow\.everyone\.if\.no\.acl\.found' /tmp/server-merged.properties || echo "No authorizer settings in merged"
 1523  egrep -n 'authorizer\.class\.name' ~/confluent-7.6.0/etc/kafka/server.properties || echo "No authorizer in base"
 1524  sed -i '/^authorizer\.class\.name/d' /tmp/server-merged.properties
 1525  sed -i '/^super\.users/d' /tmp/server-merged.properties
 1526  sed -i '/^allow\.everyone\.if\.no\.acl\.found/d' /tmp/server-merged.properties
 1527  cat >> /tmp/server-merged.properties <<'EOF'
authorizer.class.name=org.apache.kafka.security.authorizer.AclAuthorizer
super.users=User:broker
allow.everyone.if.no.acl.found=false
EOF

 1528  pkill -f kafka.Kafka || true
 1529  rm -rf /tmp/kafka-logs /tmp/broker-logs/*
 1530  mkdir -p /tmp/broker-logs
 1531  env -i PATH="$PATH" HOME="$HOME"   KAFKA_OPTS="-Djava.security.auth.login.config=$HOME/kafka-security-demo/config/kafka_server_jaas.conf"   KAFKA_LOG4J_OPTS="-Dlog4j.configuration=file:$HOME/confluent-7.6.0/etc/kafka/log4j.properties -Dkafka.logs.dir=/tmp/broker-logs"   ~/confluent-7.6.0/bin/kafka-server-start /tmp/server-merged.properties   > /tmp/broker.out 2>&1 &
 1532  sleep 6
 1533  ss -ltnp | grep 9093 || echo "Port 9093 not listening"
 1534  tail -n 120 /tmp/broker-logs/server.log | egrep -i 'ERROR|FATAL|exception' || echo "No fatal errors"
 1535  sed -i 's/^authorizer\.class\.name=.*/authorizer.class.name=kafka.security.authorizer.AclAuthorizer/' /tmp/server-merged.properties
 1536  grep -n 'authorizer.class.name' /tmp/server-merged.properties
 1537  pkill -f kafka.Kafka || true
 1538  rm -rf /tmp/kafka-logs /tmp/broker-logs/*
 1539  mkdir -p /tmp/broker-logs
 1540  env -i PATH="$PATH" HOME="$HOME"   KAFKA_OPTS="-Djava.security.auth.login.config=$HOME/kafka-security-demo/config/kafka_server_jaas.conf"   KAFKA_LOG4J_OPTS="-Dlog4j.configuration=file:$HOME/confluent-7.6.0/etc/kafka/log4j.properties -Dkafka.logs.dir=/tmp/broker-logs"   ~/confluent-7.6.0/bin/kafka-server-start /tmp/server-merged.properties   > /tmp/broker.out 2>&1 &
 1541  sleep 6
 1542  ss -ltnp | grep 9093 || echo "Port 9093 not listening"
 1543  tail -n 160 /tmp/broker-logs/server.log | sed -n '1,160p'
 1544  cat ~/kafka-security-demo/config/kafka_server_jaas.conf
 1545  cat > ~/kafka-security-demo/config/kafka_server_jaas.conf <<'EOF'
KafkaServer {
  org.apache.kafka.common.security.plain.PlainLoginModule required
  username="broker"
  password="broker-secret"
  user_broker="broker-secret"
  user_admin="admin-secret"
  user_alice="alice-secret";
};
EOF

 1546  pkill -f kafka.Kafka || true
 1547  rm -rf /tmp/kafka-logs /tmp/broker-logs/*
 1548  mkdir -p /tmp/broker-logs
 1549  env -i PATH="$PATH" HOME="$HOME"   KAFKA_OPTS="-Djava.security.auth.login.config=$HOME/kafka-security-demo/config/kafka_server_jaas.conf"   KAFKA_LOG4J_OPTS="-Dlog4j.configuration=file:$HOME/confluent-7.6.0/etc/kafka/log4j.properties -Dkafka.logs.dir=/tmp/broker-logs"   ~/confluent-7.6.0/bin/kafka-server-start /tmp/server-merged.properties   > /tmp/broker.out 2>&1 &
 1550  pkill -f kafka.Kafka || true
 1551  rm -rf /tmp/kafka-logs /tmp/broker-logs/*
 1552  mkdir -p /tmp/broker-logs
 1553  env -i PATH="$PATH" HOME="$HOME"   KAFKA_OPTS="-Djava.security.auth.login.config=$HOME/kafka-security-demo/config/kafka_server_jaas.conf"   KAFKA_LOG4J_OPTS="-Dlog4j.configuration=file:$HOME/confluent-7.6.0/etc/kafka/log4j.properties -Dkafka.logs.dir=/tmp/broker-logs"   ~/confluent-7.6.0/bin/kafka-server-start /tmp/server-merged.properties   > /tmp/broker.out 2>&1 &
 1554  tail -n 200 /tmp/broker-logs/server.log
 1555  pkill -f kafka.Kafka
 1556  ~/confluent-7.6.0/bin/zookeeper-shell localhost:2181
 1557  echo 'broker.id=1' >> /tmp/server-merged.properties
 1558  rm -rf /tmp/kafka-logs /tmp/broker-logs/*
 1559  mkdir -p /tmp/broker-logs
 1560  env -i PATH="$PATH" HOME="$HOME"   KAFKA_OPTS="-Djava.security.auth.login.config=$HOME/kafka-security-demo/config/kafka_server_jaas.conf"   KAFKA_LOG4J_OPTS="-Dlog4j.configuration=file:$HOME/confluent-7.6.0/etc/kafka/log4j.properties -Dkafka.logs.dir=/tmp/broker-logs"   ~/confluent-7.6.0/bin/kafka-server-start /tmp/server-merged.properties   > /tmp/broker.out 2>&1 &
 1561  sleep 6
 1562  ss -ltnp | grep 9093 || echo "Port 9093 not listening"
 1563  tail -n 120 /tmp/broker-logs/server.log | egrep -i 'ERROR|FATAL|exception' || echo "No fatal errors"
 1564  cat >> ~/kafka-security-demo/config/kafka_server_jaas.conf <<'EOF'

Client {
  org.apache.kafka.common.security.plain.PlainLoginModule required
  username="broker"
  password="broker-secret";
};
EOF

 1565  cat ~/kafka-security-demo/config/kafka_server_jaas.conf
 1566  pkill -f kafka.Kafka || true
 1567  rm -rf /tmp/kafka-logs /tmp/broker-logs/*
 1568  mkdir -p /tmp/broker-logs
 1569  env -i PATH="$PATH" HOME="$HOME"   KAFKA_OPTS="-Djava.security.auth.login.config=$HOME/kafka-security-demo/config/kafka_server_jaas.conf"   KAFKA_LOG4J_OPTS="-Dlog4j.configuration=file:$HOME/confluent-7.6.0/etc/kafka/log4j.properties -Dkafka.logs.dir=/tmp/broker-logs"   ~/confluent-7.6.0/bin/kafka-server-start /tmp/server-merged.properties   > /tmp/broker.out 2>&1 &
 1570  sleep 6
 1571  ss -ltnp | grep 9093 || echo "Port 9093 not listening"
 1572  tail -n 120 /tmp/broker-logs/server.log | egrep -i 'ERROR|FATAL|exception' || echo "No fatal errors"
 1573  # Delete any existing zookeeper.sasl.enabled line
 1574  sed -i '/^zookeeper\.sasl\.enabled/d' /tmp/server-merged.properties
 1575  # Ensure zookeeper.set.acl=false is present
 1576  grep -q '^zookeeper.set.acl' /tmp/server-merged.properties   && sed -i 's/^zookeeper\.set\.acl.*/zookeeper.set.acl=false/' /tmp/server-merged.properties   || echo 'zookeeper.set.acl=false' >> /tmp/server-merged.properties
 1577  egrep 'zookeeper\.sasl\.enabled|zookeeper\.set\.acl' /tmp/server-merged.properties || echo "ZooKeeper SASL disabled, ACL set to false"
 1578  pkill -f kafka.Kafka || true
 1579  rm -rf /tmp/kafka-logs /tmp/broker-logs/*
 1580  mkdir -p /tmp/broker-logs
 1581  env -i PATH="$PATH" HOME="$HOME"   KAFKA_OPTS="-Djava.security.auth.login.config=$HOME/kafka-security-demo/config/kafka_server_jaas.conf"   KAFKA_LOG4J_OPTS="-Dlog4j.configuration=file:$HOME/confluent-7.6.0/etc/kafka/log4j.properties -Dkafka.logs.dir=/tmp/broker-logs"   ~/confluent-7.6.0/bin/kafka-server-start /tmp/server-merged.properties   > /tmp/broker.out 2>&1 &
 1582  sleep 6
 1583  ss -ltnp | grep 9093 || echo "Port 9093 not listening"
 1584  tail -n 120 /tmp/broker-logs/server.log | egrep -i 'ERROR|FATAL|exception' || echo "No fatal errors"
 1585  sed -i '/^Client {/,/^};/d' ~/kafka-security-demo/config/kafka_server_jaas.conf
 1586  egrep 'zookeeper\.sasl\.enabled|zookeeper\.set\.acl' /tmp/server-merged.properties
 1587  pkill -f kafka.Kafka || true
 1588  rm -rf /tmp/kafka-logs /tmp/broker-logs/*
 1589  mkdir -p /tmp/broker-logs
 1590  env -i PATH="$PATH" HOME="$HOME"   KAFKA_OPTS="-Djava.security.auth.login.config=$HOME/kafka-security-demo/config/kafka_server_jaas.conf"   KAFKA_LOG4J_OPTS="-Dlog4j.configuration=file:$HOME/confluent-7.6.0/etc/kafka/log4j.properties -Dkafka.logs.dir=/tmp/broker-logs"   ~/confluent-7.6.0/bin/kafka-server-start /tmp/server-merged.properties   > /tmp/broker.out 2>&1 &
 1591  sleep 6
 1592  ss -ltnp | grep 9093 || echo "Port 9093 not listening"
 1593  
 1594  pkill -f kafka.Kafka || true
 1595  rm -rf /tmp/kafka-logs /tmp/broker-logs/*
 1596  mkdir -p /tmp/broker-logs
 1597  env -i PATH="$PATH" HOME="$HOME"   KAFKA_LOG4J_OPTS="-Dlog4j.configuration=file:$HOME/confluent-7.6.0/etc/kafka/log4j.properties -Dkafka.logs.dir=/tmp/broker-logs"   ~/confluent-7.6.0/bin/kafka-server-start /tmp/server-merged.properties   > /tmp/broker.out 2>&1 &
 1598  sleep 6
 1599  ss -ltnp | grep 9093 || echo "Port 9093 not listening"
 1600  tail -n 120 /tmp/broker-logs/server.log | egrep -i 'ERROR|FATAL|exception' || echo "No fatal errors"
 1601  sed -i 's/^inter\.broker\.listener\.name.*/inter.broker.listener.name=SASL_SSL/' /tmp/server-merged.properties
 1602  grep -q '^sasl.enabled.mechanisms' /tmp/server-merged.properties   && sed -i 's/^sasl\.enabled\.mechanisms.*/sasl.enabled.mechanisms=PLAIN/' /tmp/server-merged.properties   || echo 'sasl.enabled.mechanisms=PLAIN' >> /tmp/server-merged.properties
 1603  grep -q '^listener.name.sasl_ssl.sasl.jaas.config' /tmp/server-merged.properties   && sed -i 's|^listener\.name\.sasl_ssl\.sasl\.jaas\.config.*|listener.name.sasl_ssl.sasl.jaas.config=org.apache.kafka.common.security.plain.PlainLoginModule required username="broker" password="broker-secret";|' /tmp/server-merged.properties   || echo 'listener.name.sasl_ssl.sasl.jaas.config=org.apache.kafka.common.security.plain.PlainLoginModule required username="broker" password="broker-secret";' >> /tmp/server-merged.properties
 1604  # Ensure listener SASL mechanism is PLAIN
 1605  grep -q '^listener.name.sasl_ssl.sasl.enabled.mechanisms' /tmp/server-merged.properties grep -q '^listener.name.sasl_ssl.sasl.enabled.mechanisms' /tmp/server-merged.properties   && sed -i 's/^listener\.name\.sasl_ssl\.sasl\.enabled\.mechanisms.*/listener.name.sasl_ssl.sasl.enabled.mechanisms=PLAIN/' /tmp/server-merged.properties   || echo 'listener.name.sasl_ssl.sasl.enabled.mechanisms=PLAIN' >> /tmp/server-merged.properties
 1606  egrep 'listener.name.sasl_ssl.sasl.jaas.config|listener.name.sasl_ssl.sasl.enabled.mechanisms' /tmp/server-merged.properties
 1607  pkill -f kafka.Kafka || true
 1608  rm -rf /tmp/kafka-logs /tmp/broker-logs/*
 1609  mkdir -p /tmp/broker-logs
 1610  env -i PATH="$PATH" HOME="$HOME"   KAFKA_LOG4J_OPTS="-Dlog4j.configuration=file:$HOME/confluent-7.6.0/etc/kafka/log4j.properties -Dkafka.logs.dir=/tmp/broker-logs"   ~/confluent-7.6.0/bin/kafka-server-start /tmp/server-merged.properties   > /tmp/broker.out 2>&1 &
 1611  sleep 6
 1612  ss -ltnp | grep 9093 || echo "Port 9093 not listening"
 1613  tail -n 150 /tmp/broker-logs/server.log | egrep -i 'ERROR|FATAL|exception' || echo "No fatal errors"
 1614  # Set inter-broker protocol to SASL_SSL and mechanism to PLAIN
 1615  grep -q '^inter.broker.listener.name' /tmp/server-merged.properties   && sed -i 's/^inter\.broker\.listener\.name.*/inter.broker.listener.name=SASL_SSL/' /tmp/server-merged.properties   || echo 'inter.broker.listener.name=SASL_SSL' >> /tmp/server-merged.properties
 1616  grep -q '^sasl.mechanism.inter.broker.protocol' /tmp/server-merged.properties   && sed -i 's/^sasl\.mechanism\.inter\.broker\.protocol.*/sasl.mechanism.inter.broker.protocol=PLAIN/' /tmp/server-merged.properties   || echo 'sasl.mechanism.inter.broker.protocol=PLAIN' >> /tmp/server-merged.properties
 1617  # Provide broker-wide JAAS (so KafkaServer is satisfied), without using KAFKA_OPTS
 1618  grep -q '^sasl.jaas.config' /tmp/server-merged.properties   && sed -i 's|^sasl\.jaas\.config.*|sasl.jaas.config=org.apache.kafka.common.security.plain.PlainLoginModule required username="broker" password="broker-secret";|' /tmp/server-merged.properties   || echo 'sasl.jaas.config=org.apache.kafka.common.security.plain.PlainLoginModule required username="broker" password="broker-secret";' >> /tmp/server-merged.properties
 1619  # Keep SASL enabled mechanisms aligned
 1620  grep -q '^sasl.enabled.mechanisms' /tmp/server-merged.properties   && sed -i 's/^sasl\.enabled\.mechanisms.*/sasl.enabled.mechanisms=PLAIN/' /tmp/server-merged.properties   || echo 'sasl.enabled.mechanisms=PLAIN' >> /tmp/server-merged.properties
 1621  grep -q '^listeners' /tmp/server-merged.properties || echo 'listeners=SASL_SSL://0.0.0.0:9093' >> /tmp/server-merged.properties
 1622  grep -q '^advertised.listeners' /tmp/server-merged.properties || echo 'advertised.listeners=SASL_SSL://127.0.0.1:9093' >> /tmp/server-merged.properties
 1623  egrep 'inter.broker.listener.name|sasl.mechanism.inter.broker.protocol|sasl.jaas.config|sasl.enabled.mechanisms' /tmp/server-merged.properties
 1624  pkill -f kafka.Kafka || true
 1625  rm -rf /tmp/kafka-logs /tmp/broker-logs/*
 1626  mkdir -p /tmp/broker-logs
 1627  env -i PATH="$PATH" HOME="$HOME"   KAFKA_LOG4J_OPTS="-Dlog4j.configuration=file:$HOME/confluent-7.6.0/etc/kafka/log4j.properties -Dkafka.logs.dir=/tmp/broker-logs"   ~/confluent-7.6.0/bin/kafka-server-start /tmp/server-merged.properties   > /tmp/broker.out 2>&1 &
 1628  sleep 6
 1629  ss -ltnp | grep 9093 || echo "Port 9093 not listening"
 1630  tail -n 180 /tmp/broker-logs/server.log | egrep -i 'ERROR|FATAL|exception' || echo "No fatal errors"
 1631  cat > ~/kafka-security-demo/config/broker_only_jaas.conf <<'EOF'
KafkaServer {
  org.apache.kafka.common.security.plain.PlainLoginModule required
  username="broker"
  password="broker-secret";
};
EOF

 1632  # Keep ACL disabled and ensure no SASL flags for ZooKeeper
 1633  sed -i '/^zookeeper\.sasl\.enabled/d' /tmp/server-merged.properties
 1634  grep -q '^zookeeper.set.acl' /tmp/server-merged.properties   && sed -i 's/^zookeeper\.set\.acl.*/zookeeper.set.acl=false/' /tmp/server-merged.properties   || echo 'zookeeper.set.acl=false' >> /tmp/server-merged.properties
 1635  pkill -f kafka.Kafka || true
 1636  rm -rf /tmp/kafka-logs /tmp/broker-logs/*
 1637  mkdir -p /tmp/broker-logs
 1638  env -i PATH="$PATH" HOME="$HOME"   KAFKA_OPTS="-Djava.security.auth.login.config=$HOME/kafka-security-demo/config/broker_only_jaas.conf"   KAFKA_LOG4J_OPTS="-Dlog4j.configuration=file:$HOME/confluent-7.6.0/etc/kafka/log4j.properties -Dkafka.logs.dir=/tmp/broker-logs"   ~/confluent-7.6.0/bin/kafka-server-start /tmp/server-merged.properties   > /tmp/broker.out 2>&1 &
 1639  sleep 6
 1640  ss -ltnp | grep 9093 || echo "Port 9093 not listening"
 1641  tail -n 180 /tmp/broker-logs/server.log | egrep -i 'ERROR|FATAL|exception' || echo "No fatal errors"
 1642  # Add server-side user entries so the listener can validate PLAIN users
 1643  # We add user_broker and optionally user_admin/user_alice for future tests.
 1644  awk '
  BEGIN{added=0}
  {print}
  /^KafkaServer {/ {print "  org.apache.kafka.common.security.plain.PlainLoginModule required"; next}
  /PlainLoginModule required/ && added==0 {
    print "  username=\"broker\""
    print "  password=\"broker-secret\""
    print "  user_broker=\"broker-secret\""
    print "  user_admin=\"admin-secret\""
    print "  user_alice=\"alice-secret\";"
    added=1
    next
  }
' ~/kafka-security-demo/config/broker_only_jaas.conf > /tmp/_jaas.tmp && mv /tmp/_jaas.tmp ~/kafka-security-demo/config/broker_only_jaas.conf
 1645  # Show resulting JAAS
 1646  cat ~/kafka-security-demo/config/broker_only_jaas.conf
 1647  # Add server-side user entries so the listener can validate PLAIN users
 1648  # We add user_broker and optionally user_admin/user_alice for future tests.
 1649  awk '
  BEGIN{added=0}
  {print}
  /^KafkaServer {/ {print "  org.apache.kafka.common.security.plain.PlainLoginModule required"; next}
  /PlainLoginModule required/ && added==0 {
    print "  username=\"broker\""
    print "  password=\"broker-secret\""
    print "  user_broker=\"broker-secret\""
    print "  user_admin=\"admin-secret\""
    print "  user_alice=\"alice-secret\";"
    added=1
    next
  }
' ~/kafka-security-demo/config/broker_only_jaas.conf > /tmp/_jaas.tmp && mv /tmp/_jaas.tmp ~/kafka-security-demo/config/broker_only_jaas.conf
 1650  # Show resulting JAAS
 1651  cat ~/kafka-security-demo/config/broker_only_jaas.conf
 1652  cat > ~/kafka-security-demo/config/broker_only_jaas.conf <<'EOF'
KafkaServer {
  org.apache.kafka.common.security.plain.PlainLoginModule required
  username="broker"
  password="broker-secret"
  user_broker="broker-secret"
  user_admin="admin-secret"
  user_alice="alice-secret";
};
EOF

 1653  # Verify
 1654  cat ~/kafka-security-demo/config/broker_only_jaas.conf
 1655  grep -q '^super.users' /tmp/server-merged.properties   && sed -i 's/^super\.users.*/super.users=User:broker/' /tmp/server-merged.properties   || echo 'super.users=User:broker' >> /tmp/server-merged.properties
 1656  pkill -f kafka.Kafka || true
 1657  rm -rf /tmp/kafka-logs /tmp/broker-logs/*
 1658  mkdir -p /tmp/broker-logs
 1659  env -i PATH="$PATH" HOME="$HOME"   KAFKA_OPTS="-Djava.security.auth.login.config=$HOME/kafka-security-demo/config/broker_only_jaas.conf"   KAFKA_LOG4J_OPTS="-Dlog4j.configuration=file:$HOME/confluent-7.6.0/etc/kafka/log4j.properties -Dkafka.logs.dir=/tmp/broker-logs"   ~/confluent-7.6.0/bin/kafka-server-start /tmp/server-merged.properties   > /tmp/broker.out 2>&1 &
 1660  sleep 6
 1661  ss -ltnp | grep 9093 || echo "Port 9093 not listening"
 1662  tail -n 200 /tmp/broker-logs/server.log | egrep -i 'ERROR|FATAL|exception|Auth' || echo "No fatal errors"
 1663  pkill -f kafka.Kafka || true
 1664  ~/confluent-7.6.0/bin/zookeeper-shell localhost:2181 <<'EOF'
ls /brokers/ids
get /brokers/ids/1
delete /brokers/ids/1
ls /brokers/ids
quit
EOF

 1665  rm -rf /tmp/kafka-logs /tmp/broker-logs/*
 1666  mkdir -p /tmp/broker-logs
 1667  grep -E '^broker.id=|^inter.broker.listener.name=|^advertised.listeners=|^listeners=' /tmp/server-merged.properties
 1668  env -i PATH="$PATH" HOME="$HOME"   KAFKA_OPTS="-Djava.security.auth.login.config=$HOME/kafka-security-demo/config/broker_only_jaas.conf"   KAFKA_LOG4J_OPTS="-Dlog4j.configuration=file:$HOME/confluent-7.6.0/etc/kafka/log4j.properties -Dkafka.logs.dir=/tmp/broker-logs"   ~/confluent-7.6.0/bin/kafka-server-start /tmp/server-merged.properties   > /tmp/broker.out 2>&1 &
 1669  sleep 6
 1670  ss -ltnp | grep 9093 || echo "Port 9093 not listening"
 1671  tail -n 200 /tmp/broker-logs/server.log | egrep -i 'ERROR|FATAL|exception|Auth|Keeper|NodeExists' || echo "No fatal errors"
 1672  cat > ~/kafka-security-demo/config/client-sasl-plain-ssl.properties <<'EOF'
security.protocol=SASL_SSL
sasl.mechanism=PLAIN
sasl.jaas.config=org.apache.kafka.common.security.plain.PlainLoginModule required username="alice" password="alice-secret";
ssl.truststore.location=/home/suhasss/kafka-security-demo/secrets/broker.truststore.jks
ssl.truststore.password=changeit
EOF

 1673  ~/confluent-7.6.0/bin/kafka-topics   --bootstrap-server 127.0.0.1:9093   --command-config ~/kafka-security-demo/config/client-sasl-plain-ssl.properties   --list
 1674  ~/confluent-7.6.0/bin/kafka-topics   --bootstrap-server 127.0.0.1:9093   --command-config ~/kafka-security-demo/config/client-sasl-plain-ssl.properties   --create --topic demo --partitions 1 --replication-factor 1
 1675  sed -i '/^authorizer\.class\.name/d' /tmp/server-merged.properties
 1676  echo 'authorizer.class.name=kafka.security.authorizer.AclAuthorizer' >> /tmp/server-merged.properties
 1677  sed -i '/^allow\.everyone\.if\.no\.acl/d' /tmp/server-merged.properties
 1678  echo 'allow.everyone.if.no.acl=false' >> /tmp/server-merged.properties
 1679  pkill -f kafka.Kafka || true
 1680  rm -rf /tmp/kafka-logs /tmp/broker-logs/*
 1681  mkdir -p /tmp/broker-logs
 1682  env -i PATH="$PATH" HOME="$HOME"   KAFKA_OPTS="-Djava.security.auth.login.config=$HOME/kafka-security-demo/config/broker_only_jaas.conf"   KAFKA_LOG4J_OPTS="-Dlog4j.configuration=file:$HOME/confluent-7.6.0/etc/kafka/log4j.properties -Dkafka.logs.dir=/tmp/broker-logs"   ~/confluent-7.6.0/bin/kafka-server-start /tmp/server-merged.properties   > /tmp/broker.out 2>&1 &
 1683  sleep 6
 1684  # Cluster-level (allow topic creation and describe configs)
 1685  ~/confluent-7.6.0/bin/kafka-acls   --bootstrap-server 127.0.0.1:9093   --command-config ~/kafka-security-demo/config/client-sasl-plain-ssl.properties   --add --allow-principal User:alice   --operation All --cluster
 1686  # Topic-level
 1687  ~/confluent-7.6.0/bin/kafka-acls   --bootstrap-server 127.0.0.1:9093   --command-config ~/kafka-security-demo/config/client-sasl-plain-ssl.properties   --add --allow-principal User:alice   --operation All --topic demo
 1688  cat > ~/kafka-security-demo/config/admin-sasl-plain-ssl.properties <<'EOF'
security.protocol=SASL_SSL
sasl.mechanism=PLAIN
sasl.jaas.config=org.apache.kafka.common.security.plain.PlainLoginModule required username="broker" password="broker-secret";
ssl.truststore.location=/home/suhasss/kafka-security-demo/secrets/broker.truststore.jks
ssl.truststore.password=changeit
EOF

 1689  egrep 'authorizer.class.name|allow.everyone.if.no.acl|super.users' /tmp/server-merged.properties
 1690  ~/confluent-7.6.0/bin/kafka-acls   --bootstrap-server 127.0.0.1:9093   --command-config ~/kafka-security-demo/config/admin-sasl-plain-ssl.properties   --add --allow-principal User:alice   --operation All --cluster
 1691  ~/confluent-7.6.0/bin/kafka-acls   --bootstrap-server 127.0.0.1:9093   --command-config ~/kafka-security-demo/config/admin-sasl-plain-ssl.properties   --add --allow-principal User:alice   --operation All --topic demo
 1692  ~/confluent-7.6.0/bin/kafka-acls   --bootstrap-server 127.0.0.1:9093   --command-config ~/kafka-security-demo/config/admin-sasl-plain-ssl.properties   --add --allow-principal User:alice   --operation All --group '*'
 1693  ~/confluent-7.6.0/bin/kafka-topics   --bootstrap-server 127.0.0.1:9093   --command-config ~/kafka-security-demo/config/client-sasl-plain-ssl.properties   --create --topic demo --partitions 1 --replication-factor 1
 1694* 
 1695  ~/confluent-7.6.0/bin/kafka-console-producer   --bootstrap-server 127.0.0.1:9093   --producer.config ~/kafka-security-demo/config/client-sasl-plain-ssl.properties   --topic demo
 1696  ~/confluent-7.6.0/bin/kafka-acls   --bootstrap-server 127.0.0.1:9093   --command-config ~/kafka-security-demo/config/admin-sasl-plain-ssl.properties   --list --principal User:alice
 1697  echo 'offsets.topic.replication.factor=1' >> /tmp/server-merged.properties
 1698  echo 'transaction.state.log.replication.factor=1' >> /tmp/server-merged.properties
 1699  echo 'transaction.state.log.min.isr=1' >> /tmp/server-merged.properties
 1700  pkill -f kafka.Kafka || true
 1701  rm -rf /tmp/kafka-logs /tmp/broker-logs/*
 1702  mkdir -p /tmp/broker-logs
 1703  env -i PATH="$PATH" HOME="$HOME"   KAFKA_OPTS="-Djava.security.auth.login.config=$HOME/kafka-security-demo/config/broker_only_jaas.conf"   KAFKA_LOG4J_OPTS="-Dlog4j.configuration=file:$HOME/confluent-7.6.0/etc/kafka/log4j.properties -Dkafka.logs.dir=/tmp/broker-logs"   ~/confluent-7.6.0/bin/kafka-server-start /tmp/server-merged.properties   > /tmp/broker.out 2>&1 &
 1704  sleep 6
 1705  ss -ltnp | grep 9093 || echo "Port 9093 not listening"
 1706  tail -n 150 /tmp/broker-logs/server.log | egrep -i 'ERROR|FATAL|exception|Auth|Keeper' || echo "No fatal errors"
 1707  ~/confluent-7.6.0/bin/kafka-console-producer   --bootstrap-server 127.0.0.1:9093   --producer.config ~/kafka-security-demo/config/client-sasl-plain-ssl.properties   --topic demo
 1708  # Add single-broker replication settings
 1709  echo 'offsets.topic.replication.factor=1' >> /tmp/server-merged.properties
 1710  echo 'transaction.state.log.replication.factor=1' >> /tmp/server-merged.properties
 1711  echo 'transaction.state.log.min.isr=1' >> /tmp/server-merged.properties
 1712  # Restart broker cleanly
 1713  pkill -f kafka.Kafka || true
 1714  rm -rf /tmp/kafka-logs /tmp/broker-logs/*
 1715  mkdir -p /tmp/broker-logs
 1716  env -i PATH="$PATH" HOME="$HOME"   KAFKA_OPTS="-Djava.security.auth.login.config=$HOME/kafka-security-demo/config/broker_only_jaas.conf"   KAFKA_LOG4J_OPTS="-Dlog4j.configuration=file:$HOME/confluent-7.6.0/etc/kafka/log4j.properties -Dkafka.logs.dir=/tmp/broker-logs"   ~/confluent-7.6.0/bin/kafka-server-start /tmp/server-merged.properties   > /tmp/broker.out 2>&1 &
 1717  sleep 6
 1718  ~/confluent-7.6.0/bin/kafka-topics   --bootstrap-server 127.0.0.1:9093   --command-config ~/kafka-security-demo/config/admin-sasl-plain-ssl.properties   --list
 1719  ~/confluent-7.6.0/bin/kafka-console-producer   --bootstrap-server 127.0.0.1:9093   --producer.config ~/kafka-security-demo/config/client-sasl-plain-ssl.properties   --topic demo
 1720  history > ~/kafka-security-demo/snapshots/terminal-23-history.sh
