  847  echo 'advertised.listeners=SASL_SSL://localhost:9093,INTERNAL://localhost:9092' >> ~/kafka-security-demo/config/server-acl.properties
  848  pkill -f kafka.Kafka || true
  849  rm -rf /tmp/kafka-logs
  850  cd ~/confluent-platform-7.6.0-full
  851  export KAFKA_OPTS="-Djava.security.auth.login.config=$HOME/kafka-security-demo/config/kafka_server_jaas.conf"
  852  bin/kafka-server-start ~/kafka-security-demo/config/server-acl.properties
  853  tail -n 100 ~/confluent-platform-7.6.0-full/logs/server.log | grep -i "controller"
  854  ~/confluent-platform-7.6.0-full/bin/kafka-topics   --bootstrap-server localhost:9093   --command-config ~/kafka-security-demo/config/client-sasl-plain-ssl.properties   --create --topic acl-demo --partitions 1 --replication-factor 1
  855  tail -n 100 ~/confluent-platform-7.6.0-full/logs/server.log | grep -i controller
  856  ~/confluent-platform-7.6.0-full/bin/kafka-topics   --bootstrap-server localhost:9093   --command-config ~/kafka-security-demo/config/client-sasl-plain-ssl.properties   --create --topic acl-demo --partitions 1 --replication-factor 1
  857  # Backup
  858  cp ~/kafka-security-demo/config/server-acl.properties{,.bak}
  859  # Remove the wrong line
  860  sed -i -E '/^security\.inter\.broker\.protocol=/d' ~/kafka-security-demo/config/server-acl.properties
  861  # Ensure inter-broker listener is set
  862  grep -q '^inter.broker.listener.name=' ~/kafka-security-demo/config/server-acl.properties || echo 'inter.broker.listener.name=INTERNAL' >> ~/kafka-security-demo/config/server-acl.properties
  863  # Ensure advertised listeners match cert SAN
  864  sed -i -E '/^advertised\.listeners=/d' ~/kafka-security-demo/config/server-acl.properties
  865  echo 'advertised.listeners=SASL_SSL://localhost:9093,INTERNAL://localhost:9092' >> ~/kafka-security-demo/config/server-acl.properties
  866  pkill -f kafka.Kafka || true
  867  rm -rf /tmp/kafka-logs
  868  cd ~/confluent-platform-7.6.0-full
  869  export KAFKA_OPTS="-Djava.security.auth.login.config=$HOME/kafka-security-demo/config/kafka_server_jaas.conf"
  870  bin/kafka-server-start ~/kafka-security-demo/config/server-acl.properties
  871  tail -n 50 ~/confluent-platform-7.6.0-full/logs/server.log | grep -i controller
  872  ~/confluent-platform-7.6.0-full/bin/kafka-topics   --bootstrap-server localhost:9093   --command-config ~/kafka-security-demo/config/client-sasl-plain-ssl.properties   --create --topic acl-demo --partitions 1 --replication-factor 1
  873  # Backup
  874  cp ~/kafka-security-demo/config/server-acl.properties{,.bak}
  875  # Remove wrong line
  876  sed -i -E '/^security\.inter\.broker\.protocol=/d' ~/kafka-security-demo/config/server-acl.properties
  877  # Ensure correct inter-broker listener is set
  878  grep -q '^inter.broker.listener.name=' ~/kafka-security-demo/config/server-acl.properties || echo 'inter.broker.listener.name=INTERNAL' >> ~/kafka-security-demo/config/server-acl.properties
  879  # Ensure advertised listeners match cert SAN
  880  sed -i -E '/^advertised\.listeners=/d' ~/kafka-security-demo/config/server-acl.properties
  881  echo 'advertised.listeners=SASL_SSL://localhost:9093,INTERNAL://localhost:9092' >> ~/kafka-security-demo/config/server-acl.properties
  882  pkill -f kafka.Kafka || true
  883  rm -rf /tmp/kafka-logs
  884  cd ~/confluent-platform-7.6.0-full
  885  export KAFKA_OPTS="-Djava.security.auth.login.config=$HOME/kafka-security-demo/config/kafka_server_jaas.conf"
  886  bin/kafka-server-start ~/kafka-security-demo/config/server-acl.properties
  887  # Backup config
  888  cp ~/kafka-security-demo/config/server-acl.properties{,.bak}
  889  # Remove the wrong line
  890  sed -i -E '/^security\.inter\.broker\.protocol=/d' ~/kafka-security-demo/config/server-acl.properties
  891  # Ensure inter-broker listener is set
  892  grep -q '^inter.broker.listener.name=' ~/kafka-security-demo/config/server-acl.properties || echo 'inter.broker.listener.name=INTERNAL' >> ~/kafka-security-demo/config/server-acl.properties
  893  # Ensure advertised listeners match your cert SAN
  894  sed -i -E '/^advertised\.listeners=/d' ~/kafka-security-demo/config/server-acl.properties
  895  echo 'advertised.listeners=SASL_SSL://localhost:9093,INTERNAL://localhost:9092' >> ~/kafka-security-demo/config/server-acl.properties
  896  pkill -f kafka.Kafka || true
  897  rm -rf /tmp/kafka-logs
  898  cd ~/confluent-platform-7.6.0-full
  899  export KAFKA_OPTS="-Djava.security.auth.login.config=$HOME/kafka-security-demo/config/kafka_server_jaas.conf"
  900  bin/kafka-server-start ~/kafka-security-demo/config/server-acl.properties
  901  ps -ef | grep kafka.Kafka
  902  ss -tulnp | grep -E '9093|9092'
  903  openssl s_client -connect localhost:9093 -servername localhost </dev/null 2>/dev/null | grep -E 'Protocol|subject=|issuer=|DNS:|IP:'
  904  cat > ~/kafka-security-demo/config/client-sasl-plain-ssl.properties <<EOF
  905  security.protocol=SASL_SSL
  906  sasl.mechanism=PLAIN
  907  sasl.jaas.config=org.apache.kafka.common.security.plain.PlainLoginModule required username="alice" password="alice-secret";
  908  ssl.truststore.location=/home/suhasss/kafka-security-demo/secrets/broker.truststore.jks
  909  ssl.truststore.password=changeit
  910  EOF
  911  ~/confluent-platform-7.6.0-full/bin/kafka-topics   --bootstrap-server localhost:9093   --command-config ~/kafka-security-demo/config/client-sasl-plain-ssl.properties   --create --topic acl-demo --partitions 1 --replication-factor 1
  912  ps -ef | grep zookeeper
  913  ss -tulnp | grep 2181
  914  tail -n 50 ~/confluent-platform-7.6.0-full/logs/server.log | grep -i controller
  915  cat > ~/kafka-security-demo/config/server-acl.properties <<EOF
  916  zookeeper.connect=localhost:2181
  917  confluent.http.server.enable=false
  918  confluent.telemetry.enabled=false
  919  confluent.telemetry.auto.enable=false
  920  confluent.telemetry.reporters=
  921  metric.reporters=
  922  kafka.metrics.reporters=
  923  authorizer.class.name=kafka.security.authorizer.AclAuthorizer
  924  listeners=SASL_SSL://0.0.0.0:9093,INTERNAL://0.0.0.0:9092
  925  listener.security.protocol.map=SASL_SSL:SASL_SSL,INTERNAL:SSL
  926  inter.broker.listener.name=INTERNAL
  927  security.inter-broker.protocol=SSL
  928  sasl.enabled.mechanisms=PLAIN
  929  sasl.mechanism.inter.broker.protocol=PLAIN
  930  ssl.keystore.location=/home/suhasss/kafka-security-demo/secrets/broker.keystore.jks
  931  ssl.keystore.password=changeit
  932  ssl.key.password=changeit
  933  ssl.truststore.location=/home/suhasss/kafka-security-demo/secrets/broker.truststore.jks
  934  ssl.truststore.password=changeit
  935  ssl.protocol=TLSv1.3
  936  ssl.enabled.protocols=TLSv1.2,TLSv1.3
  937  ssl.endpoint.identification.algorithm=https
  938  advertised.listeners=SASL_SSL://localhost:9093,INTERNAL://localhost:9092
  939  broker.id=1
  940  log.dir=/tmp/kafka-logs
  941  EOF
  942  pkill -f kafka.Kafka || true
  943  rm -rf /tmp/kafka-logs
  944  cd ~/confluent-platform-7.6.0-full
  945  export KAFKA_OPTS="-Djava.security.auth.login.config=$HOME/kafka-security-demo/config/kafka_server_jaas.conf"
  946  bin/kafka-server-start ~/kafka-security-demo/config/server-acl.properties
  947  export KAFKA_OPTS="-Djava.security.auth.login.config=$HOME/kafka-security-demo/config/kafka_server_jaas.conf"
  948  cd ~/confluent-platform-7.6.0-full
  949  bin/kafka-server-start ~/kafka-security-demo/config/server-acl.properties
  950  pkill -f kafka.Kafka || true
  951  pkill -f zookeeper || true
  952  rm -rf /tmp/kafka-logs /tmp/zookeeper
  953  mkdir -p ~/kafka-security-demo/secrets
  954  # Generate broker keystore with SANs
  955  keytool -genkeypair -alias broker -keyalg RSA -keysize 2048   -keystore ~/kafka-security-demo/secrets/broker.keystore.jks   -storepass changeit -keypass changeit   -dname "CN=localhost, OU=Dev, O=Test, L=BLR, S=KA, C=IN"   -ext SAN=DNS:localhost,IP:127.0.0.1
  956  # Export cert
  957  keytool -exportcert -alias broker   -keystore ~/kafka-security-demo/secrets/broker.keystore.jks   -storepass changeit   -rfc -file ~/kafka-security-demo/secrets/broker.cer
  958  # Create truststore
  959  keytool -importcert -alias broker   -file ~/kafka-security-demo/secrets/broker.cer   -keystore ~/kafka-security-demo/secrets/broker.truststore.jks   -storepass changeit -noprompt
  960  rm -f ~/kafka-security-demo/secrets/broker.keystore.jks
  961  rm -f ~/kafka-security-demo/secrets/broker.truststore.jks
  962  rm -f ~/kafka-security-demo/secrets/broker.cer
  963  keytool -genkeypair -alias broker -keyalg RSA -keysize 2048   -keystore ~/kafka-security-demo/secrets/broker.keystore.jks   -storepass changeit -keypass changeit   -dname "CN=localhost, OU=Dev, O=Test, L=BLR, S=KA, C=IN"   -ext SAN=DNS:localhost,IP:127.0.0.1
  964  keytool -exportcert -alias broker   -keystore ~/kafka-security-demo/secrets/broker.keystore.jks   -storepass changeit   -rfc -file ~/kafka-security-demo/secrets/broker.cer
  965  keytool -importcert -alias broker   -file ~/kafka-security-demo/secrets/broker.cer   -keystore ~/kafka-security-demo/secrets/broker.truststore.jks   -storepass changeit -noprompt
  966  keytool -importcert -alias broker   -file ~/kafka-security-demo/secrets/broker.cer   -keystore ~/kafka-security-demo/secrets/broker.truststore.jks   -storepass changeit -noprompt
  967  cat > ~/kafka-security-demo/config/kafka_server_jaas.conf <<EOF
  968  KafkaServer {
  969    org.apache.kafka.common.security.plain.PlainLoginModule required
  970    username="broker"
  971    password="broker-secret"
  972    user_alice="alice-secret";
  973  };
  974  EOF
  975  cat > ~/kafka-security-demo/config/server-acl.properties <<EOF
  976  zookeeper.connect=localhost:2181
  977  # Disable telemetry
  978  confluent.http.server.enable=false
  979  confluent.telemetry.enabled=false
  980  confluent.telemetry.auto.enable=false
  981  confluent.telemetry.reporters=
  982  metric.reporters=
  983  kafka.metrics.reporters=
  984  # Authorizer
  985  authorizer.class.name=kafka.security.authorizer.AclAuthorizer
  986  # Listeners
  987  listeners=SASL_SSL://0.0.0.0:9093,INTERNAL://0.0.0.0:9092
  988  listener.security.protocol.map=SASL_SSL:SASL_SSL,INTERNAL:SSL
  989  inter.broker.listener.name=INTERNAL
  990  security.inter-broker.protocol=SSL
  991  # SASL
  992  sasl.enabled.mechanisms=PLAIN
  993  sasl.mechanism.inter.broker.protocol=PLAIN
  994  # SSL
  995  ssl.keystore.location=/home/suhasss/kafka-security-demo/secrets/broker.keystore.jks
  996  ssl.keystore.password=changeit
  997  ssl.key.password=changeit
  998  ssl.truststore.location=/home/suhasss/kafka-security-demo/secrets/broker.truststore.jks
  999  ssl.truststore.password=changeit
 1000  ssl.protocol=TLSv1.3
 1001  ssl.enabled.protocols=TLSv1.2,TLSv1.3
 1002  ssl.endpoint.identification.algorithm=https
 1003  # Advertised listeners
 1004  advertised.listeners=SASL_SSL://localhost:9093,INTERNAL://localhost:9092
 1005  broker.id=1
 1006  log.dir=/tmp/kafka-logs
 1007  EOF
 1008  cd ~/confluent-platform-7.6.0-full
 1009  bin/zookeeper-server-start etc/kafka/zookeeper.properties
 1010  suhasss@Suhas:~/kafka-security-demo-old$ tail -n 100 ~/confluent-platform-7.6.0-full/logs/server.log | grep -i "controller"
 1011  suhasss@Suhas:~/kafka-security-demo-old$ ~/confluent-platform-7.6.0-full/bin/kafka-topics   --bootstrap-server localhost:9093   --command-config ~/kafka-security-demo/config/client-sasl-plain-ssl.properties   --create --topic acl-demo --partitions 1 --replication-factor 1
 1012  pkill -f kafka.Kafka || true
 1013  pkill -f zookeeper || true
 1014  rm -rf /tmp/kafka-logs /tmp/zookeeper
 1015  cd ~/confluent-platform-7.6.0-full
 1016  bin/zookeeper-server-start etc/kafka/zookeeper.properties > /tmp/zk.out 2>&1 &
 1017  sleep 3
 1018  ss -tulnp | grep 2181 || echo "[!] ZK not listening on 2181"
 1019  CFG=~/kafka-security-demo/config/server-acl.properties
 1020  cp "$CFG"{,.bak}
 1021  sed -i -E '
 1022  /^security\.inter\.broker\.protocol=/d
 1023  /^process\.roles=/d
 1024  /^controller\.listener\.names=/d
 1025  /^controller\.quorum\./d
 1026  /^controller\.quota\./d
 1027  /^bootstrap\.controllers=/d
 1028  /^early\.start\.listeners=/d
 1029  /^advertised\.listeners=/d
 1030  /^listeners=/d
 1031  /^listener\.security\.protocol\.map=/d
 1032  /^inter\.broker\.listener\.name=/d
 1033  /^zookeeper\.connect=/d
 1034  ' "$CFG"
 1035  cat <<'EOF' >> "$CFG"
 1036  # --- ZK mode canonical ---
 1037  zookeeper.connect=localhost:2181
 1038  EOF
 1039  CFG=~/kafka-security-demo/config/server-acl.properties
 1040  cat <<'EOF' >> "$CFG"
 1041  # --- ZK mode canonical ---
 1042  zookeeper.connect=localhost:2181
 1043  # --- Listeners: external SASL_SSL for clients, INTERNAL SSL for inter-broker ---
 1044  listeners=SASL_SSL://0.0.0.0:9093,INTERNAL://0.0.0.0:9092
 1045  listener.security.protocol.map=SASL_SSL:SASL_SSL,INTERNAL:SSL
 1046  inter.broker.listener.name=INTERNAL
 1047  advertised.listeners=SASL_SSL://localhost:9093,INTERNAL://localhost:9092
 1048  # --- SSL keystore/truststore ---
 1049  ssl.keystore.location=/home/suhasss/kafka-security-demo/secrets/broker.keystore.jks
 1050  ssl.keystore.password=changeit
 1051  ssl.key.password=changeit
 1052  ssl.truststore.location=/home/suhasss/kafka-security-demo/secrets/broker.truststore.jks
 1053  ssl.truststore.password=changeit
 1054  ssl.protocol=TLSv1.3
 1055  ssl.enabled.protocols=TLSv1.2,TLSv1.3
 1056  ssl.endpoint.identification.algorithm=https
 1057  # --- SASL (clients) ---
 1058  sasl.enabled.mechanisms=PLAIN
 1059  sasl.mechanism.inter.broker.protocol=PLAIN
 1060  # --- Authorizer ---
 1061  authorizer.class.name=kafka.security.authorizer.AclAuthorizer
 1062  # --- Basics ---
 1063  broker.id=1
 1064  log.dir=/tmp/kafka-logs
 1065  auto.create.topics.enable=true
 1066  EOF
 1067  grep -E '^(zookeeper\.connect|listeners=|listener\.security\.protocol\.map=|inter\.broker\.listener\.name=|advertised\.listeners=|ssl\.keystore\.location=|ssl\.truststore\.location=|sasl\.enabled\.mechanisms=|authorizer\.class\.name=|broker\.id=|log\.dir=)' "$CFG"
 1068  CFG=~/kafka-security-demo/config/server-acl.properties
 1069  # 1) Backup
 1070  cp "$CFG"{,.bak}
 1071  # 2) Remove all existing instances of these keys
 1072  sed -i -E '
 1073  /^zookeeper\.connect=/d
 1074  /^listeners=/d
 1075  /^listener\.security\.protocol\.map=/d
 1076  /^inter\.broker\.listener\.name=/d
 1077  /^advertised\.listeners=/d
 1078  /^ssl\.keystore\.location=/d
 1079  /^ssl\.keystore\.password=/d
 1080  /^ssl\.key\.password=/d
 1081  /^ssl\.truststore\.location=/d
 1082  /^ssl\.truststore\.password=/d
 1083  /^ssl\.protocol=/d
 1084  /^ssl\.enabled\.protocols=/d
 1085  /^ssl\.endpoint\.identification\.algorithm=/d
 1086  /^sasl\.enabled\.mechanisms=/d
 1087  /^sasl\.mechanism\.inter\.broker\.protocol=/d
 1088  /^authorizer\.class\.name=/d
 1089  /^broker\.id=/d
 1090  /^log\.dir=/d
 1091  /^security\.inter\.broker\.protocol=/d
 1092  /^process\.roles=/d
 1093  /^controller\.listener\.names=/d
 1094  /^controller\.quorum\./d
 1095  /^bootstrap\.controllers=/d
 1096  ' "$CFG"
 1097  # 3) Append a single clean canonical block
 1098  cat <<'EOF' >> "$CFG"
 1099  # --- ZK mode canonical ---
 1100  zookeeper.connect=localhost:2181
 1101  # --- Listeners ---
 1102  listeners=SASL_SSL://0.0.0.0:9093,INTERNAL://0.0.0.0:9092
 1103  listener.security.protocol.map=SASL_SSL:SASL_SSL,INTERNAL:SSL
 1104  inter.broker.listener.name=INTERNAL
 1105  advertised.listeners=SASL_SSL://localhost:9093,INTERNAL://localhost:9092
 1106  # --- SSL ---
 1107  ssl.keystore.location=/home/suhasss/kafka-security-demo/secrets/broker.keystore.jks
 1108  ssl.keystore.password=changeit
 1109  ssl.key.password=changeit
 1110  ssl.truststore.location=/home/suhasss/kafka-security-demo/secrets/broker.truststore.jks
 1111  ssl.truststore.password=changeit
 1112  ssl.protocol=TLSv1.3
 1113  ssl.enabled.protocols=TLSv1.2,TLSv1.3
 1114  ssl.endpoint.identification.algorithm=https
 1115  # --- SASL ---
 1116  sasl.enabled.mechanisms=PLAIN
 1117  sasl.mechanism.inter.broker.protocol=PLAIN
 1118  # --- Authorizer and basics ---
 1119  authorizer.class.name=kafka.security.authorizer.AclAuthorizer
 1120  broker.id=1
 1121  log.dir=/tmp/kafka-logs
 1122  EOF
 1123  cd ~/confluent-platform-7.6.0-full
 1124  bin/zookeeper-shell localhost:2181 <<'EOF'
 1125  ls /brokers/ids
 1126  delete /brokers/ids/1
 1127  ls /controller
 1128  delete /controller
 1129  quit
 1130  EOF
 1131  pkill -f kafka.Kafka || true
 1132  rm -rf /tmp/kafka-logs
 1133  cd ~/confluent-platform-7.6.0-full
 1134  export KAFKA_OPTS="-Djava.security.auth.login.config=$HOME/kafka-security-demo/config/kafka_server_jaas.conf"
 1135  bin/kafka-server-start ~/kafka-security-demo/config/server-acl.properties > /tmp/broker.out 2>&1 &
 1136  sleep 5
 1137  ss -tulnp | grep -E '9092|9093'
 1138  tail -n 200 ~/confluent-platform-7.6.0-full/logs/server.log | grep -i 'elected as controller\|controller'
 1139  grep -R "process.roles" ~/confluent-platform-7.6.0-full/etc/kafka ~/kafka-security-demo/config
 1140  grep -R "bootstrap.controllers" ~/confluent-platform-7.6.0-full/etc/kafka ~/kafka-security-demo/config
 1141  grep -R "controller.listener.names" ~/confluent-platform-7.6.0-full/etc/kafka ~/kafka-security-demo/config
 1142  CFG=~/kafka-security-demo/config/server-acl.properties
 1143  # Backup
 1144  cp "$CFG"{,.bak}
 1145  # Purge any conflicting or duplicate lines
 1146  sed -i -E '
 1147  /^process\.roles=/d
 1148  /^controller\.listener\.names=/d
 1149  /^controller\.quorum\./d
 1150  /^bootstrap\.controllers=/d
 1151  /^security\.inter\.broker\.protocol=/d
 1152  /^zookeeper\.connect=/d
 1153  /^listeners=/d
 1154  /^listener\.security\.protocol\.map=/d
 1155  /^inter\.broker\.listener\.name=/d
 1156  /^advertised\.listeners=/d
 1157  /^ssl\.client\.auth=/d
 1158  /^sasl\.enabled\.mechanisms=/d
 1159  /^sasl\.mechanism\.inter\.broker\.protocol=/d
 1160  /^authorizer\.class\.name=/d
 1161  /^super\.users=/d
 1162  /^broker\.id=/d
 1163  /^log\.dir=/d
 1164  /^ssl\.keystore\.location=/d
 1165  /^ssl\.keystore\.password=/d
 1166  /^ssl\.key\.password=/d
 1167  /^ssl\.truststore\.location=/d
 1168  /^ssl\.truststore\.password=/d
 1169  /^ssl\.protocol=/d
 1170  /^ssl\.enabled\.protocols=/d
 1171  /^ssl\.endpoint\.identification\.algorithm=/d
 1172  ' "$CFG"
 1173  # Append a single canonical ZK-mode block with secure INTERNAL mTLS
 1174  cat <<'EOF' >> "$CFG"
 1175  # --- ZooKeeper mode ---
 1176  zookeeper.connect=localhost:2181
 1177  # --- Listeners ---
 1178  listeners=SASL_SSL://0.0.0.0:9093,INTERNAL://0.0.0.0:9092
 1179  # Make INTERNAL use SSL with mutual TLS so brokers authenticate to each other
 1180  listener.security.protocol.map=SASL_SSL:SASL_SSL,INTERNAL:SSL
 1181  inter.broker.listener.name=INTERNAL
 1182  advertised.listeners=SASL_SSL://localhost:9093,INTERNAL://localhost:9092
 1183  # --- SSL (server + client) ---
 1184  ssl.keystore.location=/home/suhasss/kafka-security-demo/secrets/broker.keystore.jks
 1185  ssl.keystore.password=changeit
 1186  ssl.key.password=changeit
 1187  ssl.truststore.location=/home/suhasss/kafka-security-demo/secrets/broker.truststore.jks
 1188  ssl.truststore.password=changeit
 1189  ssl.protocol=TLSv1.3
 1190  ssl.enabled.protocols=TLSv1.2,TLSv1.3
 1191  ssl.endpoint.identification.algorithm=https
 1192  # Require client certs on INTERNAL so principal is not ANONYMOUS
 1193  ssl.client.auth=required
 1194  # --- SASL (for external clients) ---
 1195  sasl.enabled.mechanisms=PLAIN
 1196  sasl.mechanism.inter.broker.protocol=PLAIN
 1197  # --- Authorizer and super users ---
 1198  authorizer.class.name=kafka.security.authorizer.AclAuthorizer
 1199  # Whitelist broker principals; CN from your cert is 'localhost'
 1200  super.users=User:CN=localhost,User:ANONYMOUS
 1201  # --- Basics ---
 1202  broker.id=1
 1203  log.dir=/tmp/kafka-logs
 1204  auto.create.topics.enable=true
 1205  EOF
 1206  cd ~/confluent-platform-7.6.0-full
 1207  bin/zookeeper-shell localhost:2181 <<'EOF'
 1208  ls /brokers/ids
 1209  delete /brokers/ids/1
 1210  ls /controller
 1211  delete /controller
 1212  quit
 1213  EOF
 1214  CFG=~/kafka-security-demo/config/server-acl.properties
 1215  cp "$CFG"{,.bak}
 1216  # Remove any KRaft or conflicting lines
 1217  sed -i -E '
 1218  /^process\.roles=/d
 1219  /^bootstrap\.controllers=/d
 1220  /^controller\.listener\.names=/d
 1221  /^controller\.quorum\./d
 1222  /^security\.inter\.broker\.protocol=/d
 1223  ' "$CFG"
 1224  # Ensure canonical ZK-mode block (dedup first, then append)
 1225  sed -i -E '
 1226  /^zookeeper\.connect=/d
 1227  /^listeners=/d
 1228  /^listener\.security\.protocol\.map=/d
 1229  /^inter\.broker\.listener\.name=/d
 1230  /^advertised\.listeners=/d
 1231  /^ssl\.client\.auth=/d
 1232  /^ssl\.(keystore|truststore|protocol|enabled\.protocols|endpoint\.identification\.algorithm)=/d
 1233  /^sasl\.enabled\.mechanisms=/d
 1234  /^sasl\.mechanism\.inter\.broker\.protocol=/d
 1235  /^authorizer\.class\.name=/d
 1236  /^super\.users=/d
 1237  /^allow\.everyone\.if\.no\.acl\.found=/d
 1238  /^broker\.id=/d
 1239  /^log\.dir=/d
 1240  ' "$CFG"
 1241  cat <<'EOF' >> "$CFG"
 1242  zookeeper.connect=localhost:2181
 1243  listeners=SASL_SSL://0.0.0.0:9093,INTERNAL://0.0.0.0:9092
 1244  listener.security.protocol.map=SASL_SSL:SASL_SSL,INTERNAL:SSL
 1245  inter.broker.listener.name=INTERNAL
 1246  advertised.listeners=SASL_SSL://localhost:9093,INTERNAL://localhost:9092
 1247  ssl.keystore.location=/home/suhasss/kafka-security-demo/secrets/broker.keystore.jks
 1248  ssl.keystore.password=changeit
 1249  ssl.key.password=changeit
 1250  ssl.truststore.location=/home/suhasss/kafka-security-demo/secrets/broker.truststore.jks
 1251  ssl.truststore.password=changeit
 1252  ssl.protocol=TLSv1.3
 1253  ssl.enabled.protocols=TLSv1.2,TLSv1.3
 1254  ssl.endpoint.identification.algorithm=https
 1255  ssl.client.auth=required
 1256  sasl.enabled.mechanisms=PLAIN
 1257  sasl.mechanism.inter.broker.protocol=PLAIN
 1258  authorizer.class.name=kafka.security.authorizer.AclAuthorizer
 1259  allow.everyone.if.no.acl.found=true
 1260  super.users=User:ANONYMOUS,User:CN=localhost
 1261  broker.id=1
 1262  log.dir=/tmp/kafka-logs
 1263  auto.create.topics.enable=true
 1264  EOF
 1265  keytool -list -rfc -keystore /home/suhasss/kafka-security-demo/secrets/broker.keystore.jks -storepass changeit | grep -m1 "Subject:"
 1266  # If CN is not 'localhost', update super.users=User:ANONYMOUS,User:CN=<your-cn> in $CFG
 1267  pkill -f zookeeper || true
 1268  rm -rf /tmp/zookeeper
 1269  cd ~/confluent-platform-7.6.0-full
 1270  bin/zookeeper-server-start etc/kafka/zookeeper.properties > /tmp/zk.out 2>&1 &
 1271  sleep 3
 1272  tail -n 200 /tmp/zk.out
 1273  ss -tulnp | grep 2181
 1274  ps -ef | grep zookeeper | grep -v grep
 1275  CFG=~/kafka-security-demo/config/server-acl.properties
 1276  # Backup
 1277  cp "$CFG"{,.bak}
 1278  # Remove KRaft and conflicting lines
 1279  sed -i -E '
 1280  /^process\.roles=/d
 1281  /^bootstrap\.controllers=/d
 1282  /^controller\.listener\.names=/d
 1283  /^controller\.quorum\./d
 1284  /^security\.inter\.broker\.protocol=/d
 1285  ' "$CFG"
 1286  # Deduplicate the canonical ZK-mode block
 1287  sed -i -E '
 1288  /^zookeeper\.connect=/d
 1289  /^listeners=/d
 1290  /^listener\.security\.protocol\.map=/d
 1291  /^inter\.broker\.listener\.name=/d
 1292  /^advertised\.listeners=/d
 1293  /^ssl\.client\.auth=/d
 1294  /^ssl\.(keystore|truststore|protocol|enabled\.protocols|endpoint\.identification\.algorithm)=/d
 1295  /^sasl\.enabled\.mechanisms=/d
 1296  /^sasl\.mechanism\.inter\.broker\.protocol=/d
 1297  /^authorizer\.class\.name=/d
 1298  /^super\.users=/d
 1299  /^broker\.id=/d
 1300  /^log\.dir=/d
 1301  ' "$CFG"
 1302  cat <<'EOF' >> "$CFG"
 1303  zookeeper.connect=localhost:2181
 1304  listeners=SASL_SSL://0.0.0.0:9093,INTERNAL://0.0.0.0:9092
 1305  listener.security.protocol.map=SASL_SSL:SASL_SSL,INTERNAL:SSL
 1306  inter.broker.listener.name=INTERNAL
 1307  advertised.listeners=SASL_SSL://localhost:9093,INTERNAL://localhost:9092
 1308  ssl.keystore.location=/home/suhasss/kafka-security-demo/secrets/broker.keystore.jks
 1309  ssl.keystore.password=changeit
 1310  ssl.key.password=changeit
 1311  ssl.truststore.location=/home/suhasss/kafka-security-demo/secrets/broker.truststore.jks
 1312  ssl.truststore.password=changeit
 1313  ssl.protocol=TLSv1.3
 1314  ssl.enabled.protocols=TLSv1.2,TLSv1.3
 1315  ssl.endpoint.identification.algorithm=https
 1316  ssl.client.auth=required
 1317  sasl.enabled.mechanisms=PLAIN
 1318  sasl.mechanism.inter.broker.protocol=PLAIN
 1319  authorizer.class.name=kafka.security.authorizer.AclAuthorizer
 1320  super.users=User:ANONYMOUS,User:CN=localhost
 1321  broker.id=1
 1322  log.dir=/tmp/kafka-logs
 1323  auto.create.topics.enable=true
 1324  EOF
 1325  pkill -f kafka.Kafka || true
 1326  rm -rf /tmp/kafka-logs
 1327  export KAFKA_OPTS="-Djava.security.auth.login.config=$HOME/kafka-security-demo/config/kafka_server_jaas.conf"
 1328  cd ~/confluent-platform-7.6.0-full
 1329  bin/kafka-server-start "$CFG" > /tmp/broker.out 2>&1 &
 1330  sleep 5
 1331  ss -tulnp | grep -E '9092|9093' || echo "[!] Broker ports not listening"
 1332  grep -n "KafkaConfig values" -n logs/server.log
 1333  sed -n '/KafkaConfig values:/,/kafka.server.KafkaConfig/p' logs/server.log | tail -n +1
 1334  CFG=~/kafka-security-demo/config/server-acl.properties
 1335  # Backup
 1336  cp "$CFG"{,.bak}
 1337  # Remove the bad line
 1338  sed -i -E '/^security\.inter\.broker\.protocol=/d' "$CFG"
 1339  # Ensure inter-broker listener is set
 1340  grep -q '^inter.broker.listener.name=' "$CFG" || echo 'inter.broker.listener.name=INTERNAL' >> "$CFG"
 1341  # Ensure advertised listeners are correct
 1342  sed -i -E '/^advertised\.listeners=/d' "$CFG"
 1343  echo 'advertised.listeners=SASL_SSL://localhost:9093,INTERNAL://localhost:9092' >> "$CFG"
 1344  pkill -f kafka.Kafka || true
 1345  rm -rf /tmp/kafka-logs
 1346  cd ~/confluent-platform-7.6.0-full
 1347  export KAFKA_OPTS="-Djava.security.auth.login.config=$HOME/kafka-security-demo/config/kafka_server_jaas.conf"
 1348  bin/kafka-server-start "$CFG" > /tmp/broker.out 2>&1 &
 1349  sleep 5
 1350  tail -n 200 ~/confluent-platform-7.6.0-full/logs/server.log | grep -i 'Successfully elected as controller\|controller znode'
 1351  grep -n "KafkaConfig values" -n logs/server.log
 1352  sed -n '/KafkaConfig values:/,/kafka.server.KafkaConfig/p' logs/server.log | grep -i 'security\.inter\.broker\.protocol\|inter\.broker\.listener\.name\|bootstrap\.controllers\|process\.roles'
 1353  # Backup the default config
 1354  cp ~/confluent-platform-7.6.0-full/etc/kafka/server.properties{,.bak}
 1355  # Remove any conflicting lines
 1356  sed -i -E '
 1357  /^security\.inter\.broker\.protocol=/d
 1358  /^process\.roles=/d
 1359  /^bootstrap\.controllers=/d
 1360  /^controller\.listener\.names=/d
 1361  ' ~/confluent-platform-7.6.0-full/etc/kafka/server.properties
 1362  # Verify they are gone
 1363  grep -nE "security\.inter\.broker\.protocol|process\.roles|bootstrap\.controllers|controller\.listener\.names"   ~/confluent-platform-7.6.0-full/etc/kafka/server.properties || echo "No conflicts remain"
 1364  pkill -f kafka.Kafka || true
 1365  rm -rf /tmp/kafka-logs
 1366  export KAFKA_OPTS="-Djava.security.auth.login.config=$HOME/kafka-security-demo/config/kafka_server_jaas.conf"
 1367  cd ~/confluent-platform-7.6.0-full
 1368  bin/kafka-server-start ~/kafka-security-demo/config/server-acl.properties > /tmp/broker.out 2>&1 &
 1369  sleep 5
 1370  tail -n 200 ~/confluent-platform-7.6.0-full/logs/server.log | grep -i 'Successfully elected as controller\|controller znode'
 1371  sed -n '/KafkaConfig values:/,/kafka.server.KafkaConfig/p' ~/confluent-platform-7.6.0-full/logs/server.log | grep -i 'security\.inter\.broker\.protocol'
 1372  # Backup all configs
 1373  cp -r ~/confluent-platform-7.6.0-full/etc/kafka ~/confluent-platform-7.6.0-full/etc/kafka.bak
 1374  # Remove PLAINTEXT and KRaft lines everywhere
 1375  find ~/confluent-platform-7.6.0-full/etc/kafka -type f -name "*.properties" -exec   sed -i -E '/^security\.inter\.broker\.protocol=/d;/^process\.roles=/d;/^bootstrap\.controllers=/d;/^controller\.listener\.names=/d' {} \;
 1376  # Verify nothing remains
 1377  grep -R -nE "security\.inter\.broker\.protocol|process\.roles|bootstrap\.controllers|controller\.listener\.names" ~/confluent-platform-7.6.0-full/etc/kafka || echo "No conflicts remain"
 1378  pkill -f kafka.Kafka || true
 1379  rm -rf /tmp/kafka-logs
 1380  export KAFKA_OPTS="-Djava.security.auth.login.config=$HOME/kafka-security-demo/config/kafka_server_jaas.conf"
 1381  cd ~/confluent-platform-7.6.0-full
 1382  bin/kafka-server-start ~/kafka-security-demo/config/server-acl.properties > /tmp/broker.out 2>&1 &
 1383  sleep 5
 1384  tail -n 200 logs/server.log | grep -i 'Successfully elected as controller'
 1385  sed -n '/KafkaConfig values:/,/kafka.server.KafkaConfig/p' logs/server.log | grep -i 'security\.inter\.broker\.protocol'
 1386  # Force inter-broker protocol to SASL_SSL in BOTH configs (custom + default), overriding PLAINTEXT
 1387  for f in ~/kafka-security-demo/config/server-acl.properties          ~/confluent-platform-7.6.0-full/etc/kafka/server.properties; do   [ -f "$f" ] || continue;   cp "$f"{,.bak}
 1388    sed -i -E '/^security\.inter\.broker\.protocol=/d' "$f"
 1389    echo 'security.inter.broker.protocol=SASL_SSL' >> "$f"; done
 1390  # Clean restart
 1391  pkill -f kafka.Kafka || true
 1392  rm -rf /tmp/kafka-logs
 1393  export KAFKA_OPTS="-Djava.security.auth.login.config=$HOME/kafka-security-demo/config/kafka_server_jaas.conf"
 1394  cd ~/confluent-platform-7.6.0-full
 1395  bin/kafka-server-start ~/kafka-security-demo/config/server-acl.properties > /tmp/broker.out 2>&1 &
 1396  sleep 5
 1397  # Controller election
 1398  tail -n 200 logs/server.log | grep -i 'Successfully elected as controller\|controller znode'
 1399  # Confirm PLAINTEXT is gone and SASL_SSL is set
 1400  sed -n '/KafkaConfig values:/,/kafka.server.KafkaConfig/p' logs/server.log |   grep -i 'security\.inter\.broker\.protocol\|inter\.broker\.listener\.name'
 1401  pkill -f kafka.Kafka || true
 1402  rm -rf /tmp/kafka-logs
 1403  export KAFKA_OPTS="-Djava.security.auth.login.config=$HOME/kafka-security-demo/config/kafka_server_jaas.conf"
 1404  cd ~/confluent-platform-7.6.0-full
 1405  bin/kafka-server-start ~/kafka-security-demo/config/server-acl.properties   --override security.inter.broker.protocol=SASL_SSL   --override inter.broker.listener.name=INTERNAL   --override sasl.mechanism.inter.broker.protocol=PLAIN   > /tmp/broker.out 2>&1 &
 1406  sleep 5
 1407  tail -n 200 ~/confluent-platform-7.6.0-full/logs/server.log | grep -i 'Successfully elected as controller\|controller znode'
 1408  sed -n '/KafkaConfig values:/,/kafka.server.KafkaConfig/p' ~/confluent-platform-7.6.0-full/logs/server.log | grep -i 'security\.inter\.broker\.protocol\|inter\.broker\.listener\.name\|sasl\.mechanism\.inter\.broker\.protocol'
 1409  CFG=~/kafka-security-demo/config/server-acl.properties
 1410  # Backup
 1411  cp "$CFG"{,.bak}
 1412  # Remove conflicting lines and INTERNAL listener
 1413  sed -i -E '
 1414  /^listeners=/d
 1415  /^advertised\.listeners=/d
 1416  /^listener\.security\.protocol\.map=/d
 1417  /^inter\.broker\.listener\.name=/d
 1418  /^security\.inter\.broker\.protocol=/d
 1419  ' "$CFG"
 1420  # Set a single SASL_SSL listener and use it for inter-broker
 1421  cat <<'EOF' >> "$CFG"
 1422  listeners=SASL_SSL://0.0.0.0:9093
 1423  advertised.listeners=SASL_SSL://localhost:9093
 1424  listener.security.protocol.map=SASL_SSL:SASL_SSL
 1425  inter.broker.listener.name=SASL_SSL
 1426  # Keep your SSL and SASL config
 1427  ssl.keystore.location=/home/suhasss/kafka-security-demo/secrets/broker.keystore.jks
 1428  ssl.keystore.password=changeit
 1429  ssl.key.password=changeit
 1430  ssl.truststore.location=/home/suhasss/kafka-security-demo/secrets/broker.truststore.jks
 1431  ssl.truststore.password=changeit
 1432  ssl.protocol=TLSv1.3
 1433  ssl.enabled.protocols=TLSv1.2,TLSv1.3
 1434  ssl.endpoint.identification.algorithm=https
 1435  ssl.client.auth=required
 1436  sasl.enabled.mechanisms=PLAIN
 1437  sasl.mechanism.inter.broker.protocol=PLAIN
 1438  EOF
 1439  pkill -f kafka.Kafka || true
 1440  rm -rf /tmp/kafka-logs
 1441  export KAFKA_OPTS="-Djava.security.auth.login.config=$HOME/kafka-security-demo/config/kafka_server_jaas.conf"
 1442  cd ~/confluent-platform-7.6.0-full
 1443  bin/kafka-server-start "$CFG"   --override inter.broker.listener.name=SASL_SSL   --override sasl.mechanism.inter.broker.protocol=PLAIN   > /tmp/broker.out 2>&1 &
 1444  sleep 5
 1445  # Controller election
 1446  tail -n 200 logs/server.log | grep -i 'Successfully elected as controller\|controller znode'
 1447  # Check effective values
 1448  sed -n '/KafkaConfig values:/,/kafka.server.KafkaConfig/p' logs/server.log |   grep -i 'security\.inter\.broker\.protocol\|inter\.broker\.listener\.name\|listeners\|advertised\.listeners'
 1449  # Kill and clean
 1450  pkill -f kafka.Kafka || true
 1451  rm -rf /tmp/kafka-logs
 1452  # Environment overrides to force SASL_SSL inter-broker
 1453  export KAFKA_SECURITY_INTER_BROKER_PROTOCOL=SASL_SSL
 1454  export KAFKA_INTER_BROKER_LISTENER_NAME=SASL_SSL
 1455  export KAFKA_SASL_MECHANISM_INTER_BROKER_PROTOCOL=PLAIN
 1456  # JAAS for SASL
 1457  export KAFKA_OPTS="-Djava.security.auth.login.config=$HOME/kafka-security-demo/config/kafka_server_jaas.conf"
 1458  # Optionally simplify listeners to one SASL_SSL
 1459  CFG=~/kafka-security-demo/config/server-acl.properties
 1460  sed -i -E '/^listeners=/d;/^advertised\.listeners=/d;/^listener\.security\.protocol\.map=/d;/^inter\.broker\.listener\.name=/d' "$CFG"
 1461  cat <<'EOF' >> "$CFG"
 1462  listeners=SASL_SSL://0.0.0.0:9093
 1463  advertised.listeners=SASL_SSL://localhost:9093
 1464  listener.security.protocol.map=SASL_SSL:SASL_SSL
 1465  inter.broker.listener.name=SASL_SSL
 1466  EOF
 1467  # Start
 1468  cd ~/confluent-platform-7.6.0-full
 1469  bin/kafka-server-start "$CFG" > /tmp/broker.out 2>&1 &
 1470  sleep 5
 1471  tail -n 200 logs/server.log | grep -i 'Successfully elected as controller\|controller znode'
 1472  sed -n '/KafkaConfig values:/,/kafka.server.KafkaConfig/p' logs/server.log |   grep -i 'security\.inter\.broker\.protocol\|inter\.broker\.listener\.name'
 1473  head -n 200 /tmp/broker.out
 1474  pkill -f kafka.Kafka || true
 1475  rm -rf /tmp/kafka-logs
 1476  CFG=~/kafka-security-demo/config/server-acl.properties
 1477  cp "$CFG"{,.bak}
 1478  sed -i -E '
 1479  /^listeners=/d;
 1480  /^advertised\.listeners=/d;
 1481  /^listener\.security\.protocol\.map=/d;
 1482  /^inter\.broker\.listener\.name=/d;
 1483  /^security\.inter\.broker\.protocol=/d;
 1484  /^sasl\.enabled\.mechanisms=/d;
 1485  /^sasl\.mechanism\.inter\.broker\.protocol=/d;
 1486  /^zookeeper\.connect=/d;
 1487  ' "$CFG"
 1488  cat <<'EOF' >> "$CFG"
 1489  # Zookeeper mode
 1490  zookeeper.connect=localhost:2181
 1491  # Listeners
 1492  listeners=SASL_SSL://0.0.0.0:9093
 1493  advertised.listeners=SASL_SSL://localhost:9093
 1494  listener.security.protocol.map=SASL_SSL:SASL_SSL
 1495  # Inter-broker on SASL_SSL + PLAIN
 1496  inter.broker.listener.name=SASL_SSL
 1497  security.inter.broker.protocol=SASL_SSL
 1498  sasl.enabled.mechanisms=PLAIN
 1499  sasl.mechanism.inter.broker.protocol=PLAIN
 1500  # SSL settings
 1501  ssl.client.auth=required
 1502  ssl.enabled.protocols=TLSv1.2,TLSv1.3
 1503  ssl.protocol=TLSv1.3
 1504  ssl.keystore.location=/home/suhasss/kafka-security-demo/secrets/broker.keystore.jks
 1505  ssl.keystore.password=changeit
 1506  ssl.key.password=changeit
 1507  ssl.truststore.location=/home/suhasss/kafka-security-demo/secrets/broker.truststore.jks
 1508  ssl.truststore.password=changeit
 1509  ssl.endpoint.identification.algorithm=https
 1510  # Authorization
 1511  authorizer.class.name=kafka.security.authorizer.AclAuthorizer
 1512  EOF
 1513  export KAFKA_OPTS="-Djava.security.auth.login.config=$HOME/kafka-security-demo/config/kafka_server_jaas.conf"
 1514  cd ~/confluent-platform-7.6.0-full
 1515  bin/kafka-server-start "$CFG" > /tmp/broker.out 2>&1 &
 1516  sleep 5
 1517  tail -n 200 logs/server.log | grep -i 'Successfully elected as controller\|controller znode'
 1518  sed -n '/KafkaConfig values:/,/kafka.server.KafkaConfig/p' logs/server.log |   grep -i 'security\.inter\.broker\.protocol\|inter\.broker\.listener\.name\|listeners\|advertised\.listeners\|sasl\.mechanism\.inter\.broker\.protocol'
 1519  # Kill and clean
 1520  pkill -f kafka.Kafka || true
 1521  rm -rf /tmp/kafka-logs
 1522  # JAAS for SASL
 1523  export KAFKA_OPTS="-Djava.security.auth.login.config=$HOME/kafka-security-demo/config/kafka_server_jaas.conf"
 1524  # Start with definitive overrides (bypass any hidden INTERNAL/PLAINTEXT)
 1525  cd ~/confluent-platform-7.6.0-full
 1526  bin/kafka-server-start "$HOME/kafka-security-demo/config/server-acl.properties"   --override listeners=SASL_SSL://0.0.0.0:9093   --override advertised.listeners=SASL_SSL://localhost:9093   --override listener.security.protocol.map=SASL_SSL:SASL_SSL   --override inter.broker.listener.name=SASL_SSL   --override security.inter.broker.protocol=SASL_SSL   --override sasl.enabled.mechanisms=PLAIN   --override sasl.mechanism.inter.broker.protocol=PLAIN   --override ssl.client.auth=required   --override ssl.keystore.location=/home/suhasss/kafka-security-demo/secrets/broker.keystore.jks   --override ssl.keystore.password=changeit   --override ssl.key.password=changeit   --override ssl.truststore.location=/home/suhasss/kafka-security-demo/secrets/broker.truststore.jks   --override ssl.truststore.password=changeit   --override zookeeper.connect=localhost:2181   > /tmp/broker.out 2>&1 &
 1527  sleep 6
 1528  sed -n '/KafkaConfig values:/,/kafka.server.KafkaConfig/p' logs/server.log |   grep -E 'inter\.broker\.listener\.name|security\.inter\.broker\.protocol|listener\.security\.protocol\.map|listeners|advertised\.listeners|sasl\.mechanism\.inter\.broker\.protocol'
 1529  CFG="$HOME/kafka-security-demo/config/server-acl.properties"
 1530  cp "$CFG"{,.bak}
 1531  # Remove INTERNAL listener and any inter-broker / protocol map conflicts
 1532  sed -i -E '
 1533    /^listeners=/d;
 1534    /^advertised\.listeners=/d;
 1535    /^listener\.security\.protocol\.map=/d;
 1536    /^inter\.broker\.listener\.name=/d;
 1537    /^security\.inter\.broker\.protocol=/d;
 1538    /^sasl\.enabled\.mechanisms=/d;
 1539    /^sasl\.mechanism\.inter\.broker\.protocol=/d
 1540  ' "$CFG"
 1541  # Append canonical SASL_SSL block
 1542  cat <<'EOF' >> "$CFG"
 1543  # Zookeeper
 1544  zookeeper.connect=localhost:2181
 1545  # Listeners
 1546  listeners=SASL_SSL://0.0.0.0:9093
 1547  advertised.listeners=SASL_SSL://localhost:9093
 1548  listener.security.protocol.map=SASL_SSL:SASL_SSL
 1549  # Inter-broker on SASL_SSL + PLAIN
 1550  inter.broker.listener.name=SASL_SSL
 1551  security.inter.broker.protocol=SASL_SSL
 1552  sasl.enabled.mechanisms=PLAIN
 1553  sasl.mechanism.inter.broker.protocol=PLAIN
 1554  # SSL
 1555  ssl.client.auth=required
 1556  ssl.enabled.protocols=TLSv1.2,TLSv1.3
 1557  ssl.protocol=TLSv1.3
 1558  ssl.keystore.location=/home/suhasss/kafka-security-demo/secrets/broker.keystore.jks
 1559  ssl.keystore.password=changeit
 1560  ssl.key.password=changeit
 1561  ssl.truststore.location=/home/suhasss/kafka-security-demo/secrets/broker.truststore.jks
 1562  ssl.truststore.password=changeit
 1563  # Authorization
 1564  authorizer.class.name=kafka.security.authorizer.AclAuthorizer
 1565  EOF
 1566  ss -ltnp | grep 9093
 1567  openssl s_client -connect localhost:9093 -tls1_2 -brief
 1568  tail -n 200 /tmp/broker.out | egrep -i 'ERROR|FATAL|exception'
 1569  # 1) Kill broker and clean runtime
 1570  pkill -f kafka.Kafka || true
 1571  rm -rf /tmp/kafka-logs
 1572  # 2) Remove security.inter.broker.protocol from ALL configs
 1573  sed -i -E '/^security\.inter\.broker\.protocol=/d'   ~/kafka-security-demo/config/server-acl.properties
 1574  find ~/confluent-platform-7.6.0-full/etc/kafka -type f -name "*.properties" -exec   sed -i -E '/^security\.inter\.broker\.protocol=/d' {} \;
 1575  # 3) Sanitize your active broker config (single SASL_SSL listener, no INTERNAL)
 1576  CFG=~/kafka-security-demo/config/server-acl.properties
 1577  cp "$CFG"{,.bak}
 1578  # Drop duplicates that can override the good values
 1579  sed -i -E '
 1580    /^listeners=/d;
 1581    /^advertised\.listeners=/d;
 1582    /^listener\.security\.protocol\.map=/d;
 1583    /^inter\.broker\.listener\.name=/d;
 1584    /^sasl\.enabled\.mechanisms=/d;
 1585    /^sasl\.mechanism\.inter\.broker\.protocol=/d;
 1586    /^zookeeper\.connect=/d
 1587  ' "$CFG"
 1588  # Append canonical block (NO security.inter.broker.protocol here)
 1589  cat <<'EOF' >> "$CFG"
 1590  # Zookeeper mode
 1591  zookeeper.connect=localhost:2181
 1592  # Single SASL_SSL listener (no INTERNAL)
 1593  listeners=SASL_SSL://0.0.0.0:9093
 1594  advertised.listeners=SASL_SSL://localhost:9093
 1595  listener.security.protocol.map=SASL_SSL:SASL_SSL
 1596  # Inter-broker on SASL_SSL + PLAIN
 1597  inter.broker.listener.name=SASL_SSL
 1598  sasl.enabled.mechanisms=PLAIN
 1599  sasl.mechanism.inter.broker.protocol=PLAIN
 1600  # SSL
 1601  ssl.client.auth=required
 1602  ssl.enabled.protocols=TLSv1.2,TLSv1.3
 1603  ssl.protocol=TLSv1.3
 1604  ssl.keystore.location=/home/suhasss/kafka-security-demo/secrets/broker.keystore.jks
 1605  ssl.keystore.password=changeit
 1606  ssl.key.password=changeit
 1607  ssl.truststore.location=/home/suhasss/kafka-security-demo/secrets/broker.truststore.jks
 1608  ssl.truststore.password=changeit
 1609  ssl.endpoint.identification.algorithm=https
 1610  # Authorization
 1611  authorizer.class.name=kafka.security.authorizer.AclAuthorizer
 1612  EOF
 1613  # 4) Export JAAS for SASL
 1614  export KAFKA_OPTS="-Djava.security.auth.login.config=$HOME/kafka-security-demo/config/kafka_server_jaas.conf"
 1615  # 5) Start broker cleanly
 1616  cd ~/confluent-platform-7.6.0-full
 1617  bin/kafka-server-start "$CFG" > /tmp/broker.out 2>&1 &
 1618  # 6) Verify decisive values and controller election
 1619  sleep 6
 1620  sed -n '/KafkaConfig values:/,/kafka.server.KafkaConfig/p' logs/server.log |   grep -E 'inter\.broker\.listener\.name|listeners|advertised\.listeners|listener\.security\.protocol\.map|sasl\.mechanism\.inter\.broker\.protocol'
 1621  tail -n 200 logs/server.log | grep -i 'Successfully elected as controller\|controller znode'
 1622  # 7) If it still exits, show the first errors fast
 1623  head -n 200 /tmp/broker.out | egrep -i 'ERROR|FATAL|exception'
 1624  # 0) Stop broker and clean runtime
 1625  pkill -f kafka.Kafka || true
 1626  rm -rf /tmp/kafka-logs
 1627  # 1) Inspect and clear environment overrides that can inject listeners
 1628  printenv | egrep -i '^KAFKA_|^CONFLUENT_' || true
 1629  # Unset any Kafka listener-related envs if present
 1630  unset KAFKA_LISTENERS KAFKA_ADVERTISED_LISTENERS KAFKA_LISTENER_SECURITY_PROTOCOL_MAP       KAFKA_INTER_BROKER_LISTENER_NAME KAFKA_SECURITY_INTER_BROKER_PROTOCOL       KAFKA_SASL_ENABLED_MECHANISMS KAFKA_SASL_MECHANISM_INTER_BROKER_PROTOCOL
 1631  # 2) Remove INTERNAL and inter-broker conflicts from all properties files
 1632  # Your active config:
 1633  CFG=~/kafka-security-demo/config/server-acl.properties
 1634  cp "$CFG"{,.bak}
 1635  # Confluent etc dir:
 1636  ETC=~/confluent-platform-7.6.0-full/etc/kafka
 1637  # Purge lines globally
 1638  sed -i -E '/^security\.inter\.broker\.protocol=/d' "$CFG"
 1639  sed -i -E '/^inter\.broker\.listener\.name=/d' "$CFG"
 1640  sed -i -E '/^listeners=/d' "$CFG"
 1641  sed -i -E '/^advertised\.listeners=/d' "$CFG"
 1642  sed -i -E '/^listener\.security\.protocol\.map=/d' "$CFG"
 1643  sed -i -E '/^sasl\.enabled\.mechanisms=/d' "$CFG"
 1644  sed -i -E '/^sasl\.mechanism\.inter\.broker\.protocol=/d' "$CFG"
 1645  sed -i -E '/^zookeeper\.connect=/d' "$CFG"
 1646  # Nuke INTERNAL anywhere under etc/kafka to prevent accidental inclusion
 1647  grep -RIl 'INTERNAL' "$ETC" | xargs -r sed -i -E '/^listeners=/d'
 1648  grep -RIl 'INTERNAL' "$ETC" | xargs -r sed -i -E '/^advertised\.listeners=/d'
 1649  grep -RIl 'INTERNAL' "$ETC" | xargs -r sed -i -E '/^listener\.security\.protocol\.map=/d'
 1650  sed -i -E '/^security\.inter\.broker\.protocol=/d' "$ETC"/server.properties "$ETC"/kraft/server.properties 2>/dev/null || true
 1651  sed -i -E '/^inter\.broker\.listener\.name=/d' "$ETC"/server.properties "$ETC"/kraft/server.properties 2>/dev/null || true
 1652  # 3) Write a fresh, canonical SASL_SSL config (no INTERNAL, and only inter.broker.listener.name)
 1653  cat > "$CFG" <<'EOF'
 1654  # Zookeeper mode
 1655  zookeeper.connect=localhost:2181
 1656  # Single SASL_SSL listener
 1657  listeners=SASL_SSL://0.0.0.0:9093
 1658  advertised.listeners=SASL_SSL://localhost:9093
 1659  listener.security.protocol.map=SASL_SSL:SASL_SSL
 1660  # Inter-broker on SASL_SSL + SASL/PLAIN
 1661  inter.broker.listener.name=SASL_SSL
 1662  sasl.enabled.mechanisms=PLAIN
 1663  sasl.mechanism.inter.broker.protocol=PLAIN
 1664  # SSL
 1665  ssl.client.auth=required
 1666  ssl.enabled.protocols=TLSv1.2,TLSv1.3
 1667  ssl.protocol=TLSv1.3
 1668  ssl.keystore.location=/home/suhasss/kafka-security-demo/secrets/broker.keystore.jks
 1669  ssl.keystore.password=changeit
 1670  ssl.key.password=changeit
 1671  ssl.truststore.location=/home/suhasss/kafka-security-demo/secrets/broker.truststore.jks
 1672  ssl.truststore.password=changeit
 1673  ssl.endpoint.identification.algorithm=https
 1674  # Authorization
 1675  authorizer.class.name=kafka.security.authorizer.AclAuthorizer
 1676  EOF
 1677  # 4) Export JAAS for SASL
 1678  export KAFKA_OPTS="-Djava.security.auth.login.config=$HOME/kafka-security-demo/config/kafka_server_jaas.conf"
 1679  # 5) Start broker with no extra overrides (let the clean file speak)
 1680  cd ~/confluent-platform-7.6.0-full
 1681  bin/kafka-server-start "$CFG" > /tmp/broker.out 2>&1 &
 1682  # 6) Verify the decisive values
 1683  sleep 6
 1684  sed -n '/KafkaConfig values:/,/kafka.server.KafkaConfig/p' logs/server.log |   grep -E 'inter\.broker\.listener\.name|listeners|advertised\.listeners|listener\.security\.protocol\.map|sasl\.mechanism\.inter\.broker\.protocol'
 1685  tail -n 200 logs/server.log | grep -i 'Successfully elected as controller\|controller znode' || true
 1686  # 7) If it exits, show first errors
 1687  head -n 200 /tmp/broker.out | egrep -i 'ERROR|FATAL|exception' || true
 1688  pkill -f kafka.Kafka || true
 1689  rm -rf /tmp/kafka-logs
 1690  unset KAFKA_LISTENERS KAFKA_ADVERTISED_LISTENERS KAFKA_LISTENER_SECURITY_PROTOCOL_MAP
 1691  unset KAFKA_INTER_BROKER_LISTENER_NAME KAFKA_SECURITY_INTER_BROKER_PROTOCOL
 1692  unset KAFKA_SASL_ENABLED_MECHANISMS KAFKA_SASL_MECHANISM_INTER_BROKER_PROTOCOL
 1693  find ~/confluent-platform-7.6.0-full/etc/kafka -type f -name "*.properties"   -exec sed -i -E '/INTERNAL/d;/PLAINTEXT/d;/^security\.inter\.broker\.protocol=/d;/^inter\.broker\.listener\.name=/d' {} \;
 1694  CFG=~/kafka-security-demo/config/server-acl.properties
 1695  cp "$CFG"{,.bak}
 1696  sed -i -E '/INTERNAL/d;/PLAINTEXT/d;/^security\.inter\.broker\.protocol=/d;/^inter\.broker\.listener\.name=/d' "$CFG"
 1697  cat > "$CFG" <<'EOF'
 1698  zookeeper.connect=localhost:2181
 1699  listeners=SASL_SSL://0.0.0.0:9093
 1700  advertised.listeners=SASL_SSL://localhost:9093
 1701  listener.security.protocol.map=SASL_SSL:SASL_SSL
 1702  inter.broker.listener.name=SASL_SSL
 1703  sasl.enabled.mechanisms=PLAIN
 1704  sasl.mechanism.inter.broker.protocol=PLAIN
 1705  ssl.client.auth=required
 1706  ssl.enabled.protocols=TLSv1.2,TLSv1.3
 1707  ssl.protocol=TLSv1.3
 1708  ssl.keystore.location=/home/suhasss/kafka-security-demo/secrets/broker.keystore.jks
 1709  ssl.keystore.password=changeit
 1710  ssl.key.password=changeit
 1711  ssl.truststore.location=/home/suhasss/kafka-security-demo/secrets/broker.truststore.jks
 1712  ssl.truststore.password=changeit
 1713  ssl.endpoint.identification.algorithm=https
 1714  authorizer.class.name=kafka.security.authorizer.AclAuthorizer
 1715  EOF
 1716  export KAFKA_OPTS="-Djava.security.auth.login.config=$HOME/kafka-security-demo/config/kafka_server_jaas.conf"
 1717  cd ~/confluent-platform-7.6.0-full
 1718  bin/kafka-server-start "$CFG" > /tmp/broker.out 2>&1 &
 1719  sleep 6
 1720  sed -n '/KafkaConfig values:/,/kafka.server.KafkaConfig/p' logs/server.log |   grep -E 'inter\.broker\.listener\.name|listeners|advertised\.listeners|listener\.security\.protocol\.map|sasl\.mechanism\.inter\.broker\.protocol'
 1721  tail -n 200 logs/server.log | grep -i 'Successfully elected as controller'
 1722  echo "$CFG"
 1723  ls -l "$CFG" || echo "CFG not set or file missing"
 1724  # Check if any Kafka env vars are still set
 1725  printenv | egrep -i 'KAFKA_|CONFLUENT_' || echo "No Kafka/Confluent env overrides"
 1726  # Search all configs for INTERNAL or PLAINTEXT
 1727  grep -RInE 'INTERNAL|PLAINTEXT|inter\.broker\.listener\.name|security\.inter\.broker\.protocol' ~/confluent-platform-7.6.0-full/etc/kafka ~/kafka-security-demo/config
 1728  # Stop broker
 1729  pkill -f kafka.Kafka || true
 1730  # Quarantine folder
 1731  mkdir -p ~/kafka-security-demo/config/_quarantine
 1732  # Move any file with active INTERNAL/PLAINTEXT definitions
 1733  mv ~/kafka-security-demo/config/server-rbac.properties    ~/kafka-security-demo/config/_quarantine/
 1734  mv ~/kafka-security-demo/config/server-sasl-plain-ssl-external.properties    ~/kafka-security-demo/config/_quarantine/
 1735  mv ~/kafka-security-demo/config/server-1-tls.properties    ~/kafka-security-demo/config/_quarantine/
 1736  mv ~/kafka-security-demo/config/server-sasl-plain-ssl-external-mtls-interbroker.properties    ~/kafka-security-demo/config/_quarantine/
 1737  mv ~/kafka-security-demo/config/server-1-mtls.properties    ~/kafka-security-demo/config/_quarantine/
 1738  # Example/plaintext templates are fine if they’re only comments,
 1739  # but move them if you want zero chance of accidental use
 1740  mv ~/kafka-security-demo/config/server-0-plaintext.properties    ~/kafka-security-demo/config/_quarantine/ || true
 1741  cat > /tmp/kafka-clean.properties <<'EOF'
 1742  zookeeper.connect=localhost:2181
 1743  listeners=SASL_SSL://0.0.0.0:9093
 1744  advertised.listeners=SASL_SSL://localhost:9093
 1745  listener.security.protocol.map=SASL_SSL:SASL_SSL
 1746  inter.broker.listener.name=SASL_SSL
 1747  sasl.enabled.mechanisms=PLAIN
 1748  sasl.mechanism.inter.broker.protocol=PLAIN
 1749  ssl.client.auth=required
 1750  ssl.enabled.protocols=TLSv1.2,TLSv1.3
 1751  ssl.protocol=TLSv1.3
 1752  ssl.keystore.location=/home/suhasss/kafka-security-demo/secrets/broker.keystore.jks
 1753  ssl.keystore.password=changeit
 1754  ssl.key.password=changeit
 1755  ssl.truststore.location=/home/suhasss/kafka-security-demo/secrets/broker.truststore.jks
 1756  ssl.truststore.password=changeit
 1757  ssl.endpoint.identification.algorithm=https
 1758  authorizer.class.name=kafka.security.authorizer.AclAuthorizer
 1759  EOF
 1760  rm -rf /tmp/kafka-logs
 1761  env -i PATH="$PATH" HOME="$HOME"   KAFKA_OPTS="-Djava.security.auth.login.config=$HOME/kafka-security-demo/config/kafka_server_jaas.conf"   ~/confluent-platform-7.6.0-full/bin/kafka-server-start /tmp/kafka-clean.properties > /tmp/broker.out 2>&1 &
 1762  sleep 6
 1763  sed -n '/KafkaConfig values:/,/kafka.server.KafkaConfig/p' ~/confluent-platform-7.6.0-full/logs/server.log |   grep -E 'inter\.broker\.listener\.name|listeners|advertised\.listeners|listener\.security\.protocol\.map|sasl\.mechanism\.inter\.broker\.protocol'
 1764  tail -n 200 ~/confluent-platform-7.6.0-full/logs/server.log | grep -i 'Successfully elected as controller' || true
 1765  PID=$(pgrep -f 'kafka\.Kafka') || echo "No PID found"
 1766  lsof -p "$PID" 2>/dev/null | grep -E '\.properties|jaas|server\.log' || true
 1767  pkill -f 'kafka.Kafka|ce-kafka-http-server|ksql|kafka-rest|schema-registry' || true
 1768  ps -ef | egrep 'kafka\.Kafka|ce-kafka-http-server|ksql|kafka-rest|schema-registry' | grep -v egrep || echo "No Confluent Java processes"
 1769  cd ~/confluent-platform-7.6.0-full
 1770  bin/zookeeper-server-start etc/kafka/zookeeper.properties > /tmp/zk.out 2>&1 &
 1771  tail -n 50 /tmp/zk.out
 1772  cat /tmp/kafka-clean.properties
 1773  rm -rf /tmp/kafka-logs /tmp/broker.out /tmp/broker-logs/*
 1774  mkdir -p /tmp/broker-logs
 1775  env -i PATH="$PATH" HOME="$HOME"   KAFKA_OPTS="-Djava.security.auth.login.config=$HOME/kafka-security-demo/config/kafka_server_jaas.conf"   KAFKA_LOG4J_OPTS="-Dkafka.logs.dir=/tmp/broker-logs"   ~/confluent-platform-7.6.0-full/bin/kafka-server-start /tmp/kafka-clean.properties > /tmp/broker.out 2>&1 &
 1776  sleep 6
 1777  pgrep -f 'kafka\.Kafka' || echo "Broker PID missing"
 1778  sed -n '/KafkaConfig values:/,/kafka.server.KafkaConfig/p' /tmp/broker-logs/server.log |   grep -E 'inter\.broker\.listener\.name|listeners|advertised\.listeners|listener\.security\.protocol\.map|sasl\.mechanism\.inter\.broker\.protocol'
 1779  tail -n 200 /tmp/broker-logs/server.log | grep -i 'Successfully elected as controller' || true
 1780  head -n 80 /tmp/broker.out
 1781  tail -n 120 /tmp/broker.out | egrep -i 'ERROR|FATAL|exception'
 1782  ls -l /home/suhasss/kafka-security-demo/secrets/broker.keystore.jks
 1783  ls -l /home/suhasss/kafka-security-demo/secrets/broker.truststore.jks
 1784  set -e
 1785  SECRETS=/home/suhasss/kafka-security-demo/secrets
 1786  CN=127.0.0.1
 1787  STOREPASS=changeit
 1788  KEYPASS=changeit
 1789  rm -f $SECRETS/broker.keystore.jks $SECRETS/broker.truststore.jks broker.cer
 1790  # Keystore with RSA key and self-signed cert
 1791  keytool -genkeypair -alias broker   -dname "CN=$CN, OU=Dev, O=Demo, L=Bengaluru, S=KA, C=IN"   -keyalg RSA -keysize 2048 -sigalg SHA256withRSA   -keystore $SECRETS/broker.keystore.jks   -storepass "$STOREPASS" -keypass "$KEYPASS" -validity 365
 1792  # Export cert and import into truststore
 1793  keytool -export -alias broker -keystore $SECRETS/broker.keystore.jks   -storepass "$STOREPASS" -file broker.cer
 1794  keytool -import -noprompt -alias broker -file broker.cer   -keystore $SECRETS/broker.truststore.jks -storepass "$STOREPASS"
 1795  # Verify
 1796  keytool -list -keystore $SECRETS/broker.keystore.jks -storepass "$STOREPASS"
 1797  keytool -list -keystore $SECRETS/broker.truststore.jks -storepass "$STOREPASS"
 1798  cat ~/kafka-security-demo/config/kafka_server_jaas.conf
 1799  pkill -f kafka.Kafka || true
 1800  rm -rf /tmp/kafka-logs /tmp/broker-logs/*
 1801  mkdir -p /tmp/broker-logs
 1802  env -i PATH="$PATH" HOME="$HOME"   KAFKA_OPTS="-Djava.security.auth.login.config=$HOME/kafka-security-demo/config/kafka_server_jaas.conf"   KAFKA_LOG4J_OPTS="-Dkafka.logs.dir=/tmp/broker-logs"   ~/confluent-platform-7.6.0-full/bin/kafka-server-start ~/confluent-platform-7.6.0-full/etc/kafka/server.properties   --override zookeeper.connect=localhost:2181   --override listeners=SASL_SSL://0.0.0.0:9093   --override advertised.listeners=SASL_SSL://127.0.0.1:9093   --override listener.security.protocol.map=SASL_SSL:SASL_SSL   --override inter.broker.listener.name=SASL_SSL   --override sasl.enabled.mechanisms=PLAIN   --override sasl.mechanism.inter.broker.protocol=PLAIN   --override ssl.client.auth=required   --override ssl.keystore.location=/home/suhasss/kafka-security-demo/secrets/broker.keystore.jks   --override ssl.keystore.password=changeit   --override ssl.key.password=changeit   --override ssl.truststore.location=/home/suhasss/kafka-security-demo/secrets/broker.truststore.jks   --override ssl.truststore.password=changeit   > /tmp/broker.out 2>&1 &
 1803  sleep 6
 1804  tail -n 120 /tmp/broker.out | egrep -i 'ERROR|FATAL|exception' || echo "No fatal errors"
 1805  ss -ltnp | grep 9093 || echo "Port 9093 not listening"
 1806  openssl s_client -connect 127.0.0.1:9093 -tls1_2 -servername 127.0.0.1 </dev/null | head -n 20
 1807  pkill -f kafka.Kafka || true
 1808  rm -rf /tmp/kafka-logs /tmp/broker-logs/*
 1809  mkdir -p /tmp/broker-logs
 1810  env -i PATH="$PATH" HOME="$HOME"   KAFKA_OPTS="-Djava.security.auth.login.config=$HOME/kafka-security-demo/config/kafka_server_jaas.conf"   KAFKA_LOG4J_OPTS="-Dkafka.logs.dir=/tmp/broker-logs"   ~/confluent-platform-7.6.0-full/bin/kafka-server-start ~/confluent-platform-7.6.0-full/etc/kafka/server.properties   --override zookeeper.connect=localhost:2181   --override listeners=SASL_SSL://0.0.0.0:9093   --override advertised.listeners=SASL_SSL://127.0.0.1:9093   --override listener.security.protocol.map=SASL_SSL:SASL_SSL   --override inter.broker.listener.name=SASL_SSL   --override sasl.enabled.mechanisms=PLAIN   --override sasl.mechanism.inter.broker.protocol=PLAIN   --override ssl.client.auth=required   --override ssl.keystore.location=/home/suhasss/kafka-security-demo/secrets/broker.keystore.jks   --override ssl.keystore.password=changeit   --override ssl.key.password=changeit   --override ssl.truststore.location=/home/suhasss/kafka-security-demo/secrets/broker.truststore.jks   --override ssl.truststore.password=changeit   > /tmp/broker.out 2>&1 &
 1811  sleep 6
 1812  ss -ltnp | grep 9093 || echo "Port 9093 not listening"
 1813  tail -n 180 /tmp/broker.out | egrep -i 'ERROR|FATAL|exception' || echo "No fatal errors"
 1814  set -e
 1815  SECRETS=/home/suhasss/kafka-security-demo/secrets
 1816  STOREPASS=changeit
 1817  KEYPASS=changeit
 1818  rm -f $SECRETS/broker.keystore.jks $SECRETS/broker.truststore.jks broker.cer
 1819  # Generate keypair with SANs (IP and DNS)
 1820  keytool -genkeypair -alias broker   -dname "CN=127.0.0.1, OU=Dev, O=Demo, L=Bengaluru, S=KA, C=IN"   -keyalg RSA -keysize 2048 -sigalg SHA256withRSA   -keystore $SECRETS/broker.keystore.jks   -storepass "$STOREPASS" -keypass "$KEYPASS" -validity 365   -ext "SAN=IP:127.0.0.1,DNS:localhost,DNS:Suhas.localdomain"
 1821  # Export cert and import into truststore
 1822  keytool -export -alias broker -keystore $SECRETS/broker.keystore.jks   -storepass "$STOREPASS" -file broker.cer
 1823  keytool -import -noprompt -alias broker -file broker.cer   -keystore $SECRETS/broker.truststore.jks -storepass "$STOREPASS"
 1824  # Verify entries
 1825  keytool -list -v -keystore $SECRETS/broker.keystore.jks -storepass "$STOREPASS" | egrep -i 'Owner|SubjectAlternativeName'
 1826  keytool -list -v -keystore $SECRETS/broker.truststore.jks -storepass "$STOREPASS"
 1827  pkill -f kafka.Kafka || true
 1828  rm -rf /tmp/kafka-logs /tmp/broker-logs/*
 1829  mkdir -p /tmp/broker-logs
 1830  env -i PATH="$PATH" HOME="$HOME"   KAFKA_OPTS="-Djava.security.auth.login.config=$HOME/kafka-security-demo/config/kafka_server_jaas.conf"   KAFKA_LOG4J_OPTS="-Dkafka.logs.dir=/tmp/broker-logs"   ~/confluent-platform-7.6.0-full/bin/kafka-server-start ~/confluent-platform-7.6.0-full/etc/kafka/server.properties   --override zookeeper.connect=localhost:2181   --override listeners=SASL_SSL://0.0.0.0:9093   --override advertised.listeners=SASL_SSL://127.0.0.1:9093   --override listener.security.protocol.map=SASL_SSL:SASL_SSL   --override inter.broker.listener.name=SASL_SSL   --override sasl.enabled.mechanisms=PLAIN   --override sasl.mechanism.inter.broker.protocol=PLAIN   --override ssl.client.auth=required   --override ssl.keystore.location=/home/suhasss/kafka-security-demo/secrets/broker.keystore.jks   --override ssl.keystore.password=changeit   --override ssl.key.password=changeit   --override ssl.truststore.location=/home/suhasss/kafka-security-demo/secrets/broker.truststore.jks   --override ssl.truststore.password=changeit   > /tmp/broker.out 2>&1 &
 1831  sleep 6
 1832  ss -ltnp | grep 9093 || echo "Port 9093 not listening"
 1833  tail -n 200 /tmp/broker.out | egrep -i 'ERROR|FATAL|exception' || echo "No fatal errors"
 1834  openssl s_client -connect 127.0.0.1:9093 -tls1_2 -servername 127.0.0.1 </dev/null | egrep -i 'Protocol|subject|issuer|Verify return code'
 1835  sed -n '/KafkaConfig values:/,/kafka.server.KafkaConfig/p' /tmp/broker-logs/server.log |   grep -E 'inter\.broker\.listener\.name|listeners|advertised\.listeners|listener\.security\.protocol\.map|sasl\.mechanism\.inter\.broker\.protocol'
 1836  ~/confluent-7.6.0/bin/kafka-console-consumer   --bootstrap-server 127.0.0.1:9093   --consumer.config ~/kafka-security-demo/config/client-sasl-plain-ssl.properties   --topic demo --from-beginning --timeout-ms 4000
 1837  ~/confluent-7.6.0/bin/kafka-console-consumer   --bootstrap-server 127.0.0.1:9093   --consumer.config ~/kafka-security-demo/config/client-sasl-plain-ssl.properties   --topic demo --group test-group --from-beginning --timeout-ms 4000
 1838  tail -n 150 /tmp/broker-logs/server.log | egrep -i 'Auth|denied|ERROR|offset'
 1839  ~/confluent-7.6.0/bin/kafka-console-consumer   --bootstrap-server 127.0.0.1:9093   --consumer.config ~/kafka-security-demo/config/client-sasl-plain-ssl.properties   --topic demo --group test-group --from-beginning --timeout-ms 4000
 1840  ~/confluent-7.6.0/bin/kafka-console-consumer   --bootstrap-server 127.0.0.1:9093   --consumer.config ~/kafka-security-demo/config/client-sasl-plain-ssl.properties   --topic demo --group test-group --from-beginning --timeout-ms 4000
 1841  mkdir -p ~/kafka-security-demo/snapshots
 1842  cp /tmp/server-merged.properties ~/kafka-security-demo/snapshots/server-merged.$(date +%F_%H%M).properties
 1843  cp ~/kafka-security-demo/config/broker_only_jaas.conf ~/kafka-security-demo/snapshots/broker_only_jaas.$(date +%F_%H%M).conf
 1844  cp ~/kafka-security-demo/config/client-sasl-plain-ssl.properties ~/kafka-security-demo/snapshots/client.$(date +%F_%H%M).properties
 1845  cp ~/kafka-security-demo/config/admin-sasl-plain-ssl.properties ~/kafka-security-demo/snapshots/admin.$(date +%F_%H%M).properties
 1846  history > ~/kafka-security-demo/snapshots/terminal-24-history.sh
