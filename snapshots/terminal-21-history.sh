    1  cd ~
    2  source ~/kafka-env/bin/activate
    3  python python/tls_consumer.py
    4  source ~/kafka-env/bin/activate
    5  python python/tls_consumer.py
    6  source ~/kafka-env/bin/activate
    7  python python/tls_consumer.py
    8  cd ~/kafka-security-demo
    9  source ~/kafka-env/bin/activate
   10  python python/tls_consumer.py
   11  cd ~/kafka-security-demo
   12  source ~/kafka-env/bin/activate
   13  python python/tls_consumer.py
   14  cd ~/kafka-security-demo
   15  source ~/kafka-env/bin/activate
   16  python python/tls_consumer.py
   17  kafka-console-consumer   --bootstrap-server localhost:9093   --consumer.config config/client-tls.properties   --topic tls-test   --from-beginning
   18  cd ~/kafka-security-demo
   19  source ~/kafka-env/bin/activate
   20  python python/tls_consumer.py
   21  cat << 'EOF' > python/tls_consumer.py
   22  from confluent_kafka import Consumer
   23  CONF = {
   24      "bootstrap.servers": "localhost:9093",
   25      "security.protocol": "SSL",
   26      "ssl.ca.location": "/home/suhasss/kafka-security-demo/certs/ca.crt",
   27      "group.id": "tls-python-group",
   28      "auto.offset.reset": "earliest",
   29  }
   30  if __name__ == "__main__":
   31      consumer = Consumer(CONF)
   32      consumer.subscribe(["tls-test"])
   33      print("Starting TLS consumer...")
   34      try:
   35          while True:
   36              msg = consumer.poll(1.0)
   37              if msg is None:
   38                  continue
   39              if msg.error():
   40                  print("Error:", msg.error())
   41                  continue
   42              # <-- This line prints the REAL message
   43              print("Received:", msg.value().decode())
   44      except KeyboardInterrupt:
   45          print("Stopping consumer...")
   46      finally:
   47          consumer.close()
   48  EOF
   49  cat << 'EOF' > python/tls_consumer.py
   50  from confluent_kafka import Consumer
   51  CONF = {
   52      "bootstrap.servers": "localhost:9093",
   53      "security.protocol": "SSL",
   54      "ssl.ca.location": "/home/suhasss/kafka-security-demo/certs/ca.crt",
   55      "group.id": "tls-python-group",
   56      "auto.offset.reset": "earliest",
   57  }
   58  if __name__ == "__main__":
   59      consumer = Consumer(CONF)
   60      consumer.subscribe(["tls-test"])
   61      print("Starting TLS consumer...")
   62      try:
   63          while True:
   64              msg = consumer.poll(1.0)
   65              if msg is None:
   66                  continue
   67              if msg.error():
   68                  print("Error:", msg.error())
   69                  continue
   70              # ✅ THIS LINE ACTUALLY PRINTS THE MESSAGE
   71              print("Received:", msg.value().decode())
   72      except KeyboardInterrupt:
   73          print("Stopping consumer...")
   74      finally:
   75          consumer.close()
   76  EOF
   77  cat << 'EOF' > python/tls_consumer.py
   78  from confluent_kafka import Consumer, KafkaException
   79  CONF = {
   80      "bootstrap.servers": "localhost:9093",
   81      "security.protocol": "SSL",
   82      "ssl.ca.location": "/home/suhasss/kafka-security-demo/certs/ca.crt",
   83      "group.id": "tls-python-group",
   84      "auto.offset.reset": "earliest",
   85      # Uncomment this if we need ultra-verbose logs later:
   86      # "debug": "all",
   87  }
   88  def main():
   89      print("Creating consumer with config:")
   90      for k, v in CONF.items():
   91          print(f"  {k} = {v}")
   92      consumer = Consumer(CONF)
   93      consumer.subscribe(["tls-test"])
   94      print("Subscribed to tls-test, starting poll loop...")
   95      try:
   96          while True:
   97              print("Polling...")
   98              msg = consumer.poll(1.0)
   99              if msg is None:
  100                  print("  -> No message (None)")
  101                  continue
  102              if msg.error():
  103                  print("  -> Error from broker:", msg.error())
  104                  continue
  105              print(f"  -> GOT MESSAGE: topic={msg.topic()}, "
  106                    f"partition={msg.partition()}, offset={msg.offset()}, "
  107                    f"value={msg.value().decode()}")
  108      except KeyboardInterrupt:
  109          print("Stopping consumer (KeyboardInterrupt)...")
  110      except KafkaException as e:
  111          print("KafkaException:", e)
  112      finally:
  113          consumer.close()
  114          print("Consumer closed.")
  115  if __name__ == "__main__":
  116      main()
  117  EOF
  118  cd ~/kafka-security-demo
  119  cat << 'EOF' > python/tls_consumer.py
  120  from confluent_kafka import Consumer, KafkaException
  121  CONF = {
  122      "bootstrap.servers": "localhost:9093",
  123      "security.protocol": "SSL",
  124      "ssl.ca.location": "/home/suhasss/kafka-security-demo/certs/ca.crt",
  125      "group.id": "tls-python-group-NEW",   # 👈 NEW GROUP
  126      "auto.offset.reset": "earliest",
  127  }
  128  def main():
  129      print("Creating consumer with config:")
  130      for k, v in CONF.items():
  131          print(f"  {k} = {v}")
  132      consumer = Consumer(CONF)
  133      consumer.subscribe(["tls-test"])
  134      print("Subscribed to tls-test, starting poll loop...")
  135      try:
  136          while True:
  137              print("Polling...")
  138              msg = consumer.poll(1.0)
  139              if msg is None:
  140                  print("  -> No message (None)")
  141                  continue
  142              if msg.error():
  143                  print("  -> Error from broker:", msg.error())
  144                  continue
  145              print(f"  -> GOT MESSAGE: topic={msg.topic()}, "
  146                    f"partition={msg.partition()}, offset={msg.offset()}, "
  147                    f"value={msg.value().decode()}")
  148      except KeyboardInterrupt:
  149          print("Stopping consumer (KeyboardInterrupt)...")
  150      except KafkaException as e:
  151          print("KafkaException:", e)
  152      finally:
  153          consumer.close()
  154          print("Consumer closed.")
  155  if __name__ == "__main__":
  156      main()
  157  EOF
  158  source ~/kafka-env/bin/activate
  159  python python/tls_producer.py
  160  cd ~/kafka-security-demo
  161  source ~/kafka-env/bin/activate
  162  python python/tls_producer.py
  163  cd ~/kafka-security-demo
  164  source ~/kafka-env/bin/activate
  165  python python/tls_producer.py
  166  cd ~/kafka-security-demo
  167  kafka-console-producer   --bootstrap-server localhost:9093   --producer.config config/client-tls.properties   --topic tls-test
  168  cd ~/kafka-security-demo
  169  kafka-console-consumer   --bootstrap-server localhost:9093   --consumer.config config/client-tls.properties   --topic tls-test   --from-beginning
  170  kafka-console-producer   --bootstrap-server localhost:9093   --topic mtls-test   --producer.config config/client-mtls.properties
  171  cd ~/kafka-security-demo
  172  kafka-console-consumer   --bootstrap-server localhost:9093   --topic mtls-test   --consumer.config config/client-mtls.properties   --from-beginning
  173  kafka-console-consumer   --bootstrap-server localhost:9093   --topic mtls-test   --consumer.config config/client-mtls.properties   --from-beginning   --timeout-ms 5000
  174  cd ~/kafka-security-demo
  175  kafka-console-producer   --bootstrap-server localhost:9093   --topic mtls-test   --producer.config config/client-mtls.properties
  176  cd ~/kafka-security-demo
  177  kafka-console-producer   --bootstrap-server localhost:9093   --topic mtls-test   --producer.config config/client-mtls.properties
  178  cd ~/kafka-security-demo
  179  kafka-console-consumer   --bootstrap-server localhost:9093   --topic mtls-test   --consumer.config config/client-mtls.properties   --from-beginning
  180  cd ~/kafka-security-demo
  181  kafka-console-producer   --bootstrap-server localhost:9093   --topic mtls-test-2   --producer.config config/client-mtls.properties
  182  cd ~/kafka-security-demo
  183  kafka-console-consumer   --bootstrap-server localhost:9093   --topic mtls-test-2   --consumer.config config/client-mtls.properties   --from-beginning
  184  cd ~/kafka-security-demo
  185  kafka-console-consumer   --bootstrap-server localhost:9092   --topic mtls-test-2   --from-beginning   --timeout-ms 5000
  186  cd ~/kafka-security-demo
  187  kafka-console-producer   --bootstrap-server localhost:9092   --topic mtls-test-2
  188  cd ~/kafka-security-demo
  189  kafka-console-consumer   --bootstrap-server localhost:9093   --topic mtls-test-2   --consumer.config config/client-mtls.properties   --partition 0   --offset 0   --max-messages 10
  190  kafka-console-consumer   --bootstrap-server localhost:9092   --topic mtls-test-2   --from-beginning   --timeout-ms 5000
  191  cd ~/kafka-security-demo
  192  kafka-topics   --bootstrap-server localhost:9092   --describe   --topic mtls-test-2
  193  kafka-run-class kafka.tools.GetOffsetShell   --broker-list localhost:9092   --topic mtls-test-2
  194  cd ~/kafka-security-demo
  195  kafka-console-consumer   --bootstrap-server localhost:9092   --topic mtls-test-2   --partition 0   --offset 0   --max-messages 10
  196  cd ~/kafka-security-demo
  197  kafka-console-producer   --bootstrap-server localhost:9092   --topic mtls-test-2
  198  cd ~/kafka-security-demo
  199  kafka-run-class kafka.tools.GetOffsetShell   --broker-list localhost:9092   --topic mtls-test-2
  200  cd ~/kafka-security-demo
  201  kafka-console-consumer   --bootstrap-server localhost:9093   --topic mtls-test-2   --consumer.config config/client-mtls.properties   --partition 0   --offset 0   --max-messages 10
  202  cd ~/kafka-security-demo
  203  kafka-console-producer   --bootstrap-server localhost:9093   --topic mtls-test-2   --producer.config config/client-mtls.properties
  204  cd ~/kafka-security-demo
  205  kafka-console-consumer   --bootstrap-server localhost:9093   --topic mtls-test-2   --consumer.config config/client-mtls.properties   --from-beginning
  206  cd ~/kafka-security-demo
  207  kafka-console-consumer   --bootstrap-server localhost:9093   --consumer.config config/client-tls.properties   --topic tls-test   --from-beginning   --timeout-ms 5000
  208  cd ~/kafka-security-demo
  209  kafka-topics   --describe   --topic tls-test   --bootstrap-server localhost:9093   --command-config config/client-tls.properties
  210  kafka-run-class kafka.tools.GetOffsetShell   --bootstrap-server localhost:9093   --command-config config/client-tls.properties   --topic tls-test
  211  cd ~/kafka-security-demo
  212  # Just to see current topics
  213  kafka-topics   --bootstrap-server localhost:9092   --list
  214  kafka-topics   --bootstrap-server localhost:9092   --describe   --topic mtls-test
  215  cd ~/kafka-security-demo
  216  kafka-topics   --bootstrap-server localhost:9092   --create   --topic mtls-test-2   --partitions 1   --replication-factor 1
  217  kafka-topics   --bootstrap-server localhost:9092   --describe   --topic mtls-test-2
  218  cp config/server-mtls-external.properties config/server-sasl-plain-ssl-external.properties
  219  cd ~/kafka-security-demo
  220  cp config/server-1-mtls.properties config/server-sasl-plain-ssl-external.properties
  221  cp config/client-mtls.properties config/client-sasl-plain-ssl.properties
  222  bin/zookeeper-server-start.sh config/zookeeper.properties
  223  bin/kafka-server-start.sh config/server-sasl-plain-ssl-external.properties
  224  find ~ -type f -name "kafka-server-start.sh" 2>/dev/null
  225  kafka-server-start.sh /home/suhasss/kafka-security-demo/config/server-sasl-plain-ssl-external.properties
  226  kafka-server-start /home/suhasss/kafka-security-demo/config/server-sasl-plain-ssl-external.properties
  227  ps -ef | grep kafka
  228  kill -9 22561
  229  kill -9 84892 114824 116302
  230  ps -ef | grep kafka
  231  rm -f /tmp/kafka-logs/.lock
  232  kafka-server-start /home/suhasss/kafka-security-demo/config/server-sasl-plain-ssl-external.properties
  233  nano /home/suhasss/kafka-security-demo/config/server-sasl-plain-ssl-external.properties
  234  kafka-server-start /home/suhasss/kafka-security-demo/config/server-sasl-plain-ssl-external.properties
  235  echo "$KAFKA_OPTS"
  236  cat << 'EOF' >> /home/suhasss/kafka-security-demo/config/server-sasl-plain-ssl-external.properties
  237  sasl.enabled.mechanisms=PLAIN
  238  listener.name.external_ssl.sasl.enabled.mechanisms=PLAIN
  239  listener.name.external_ssl.plain.sasl.jaas.config=org.apache.kafka.common.security.plain.PlainLoginModule required username="broker" password="broker-secret" user_alice="alice-secret" user_bob="bob-secret";
  240  EOF
  241  kafka-server-start /home/suhasss/kafka-security-demo/config/server-sasl-plain-ssl-external.properties
  242  kafka-console-consumer   --bootstrap-server localhost:9093   --consumer.config config/client-sasl-plain-ssl.properties   --topic sasl-ssl-test   --from-beginning
  243  kafka-console-consumer   --bootstrap-server localhost:9093   --consumer.config config/client-sasl-plain-ssl.properties   --topic sasl-ssl-test   --from-beginning   --group sasl-ssl-demo-group-2
  244  kafka-console-consumer   --bootstrap-server localhost:9093   --consumer.config config/client-sasl-plain-ssl.properties   --topic sasl-ssl-test   --from-beginning   --group sasl-ssl-demo-group-1
  245  cd ~/kafka-security-demo
  246  kafka-console-consumer   --bootstrap-server localhost:9093   --consumer.config config/client-sasl-plain-ssl.properties   --topic sasl-ssl-test   --from-beginning   --timeout-ms 15000
  247  cd ~/kafka-security-demo
  248  kafka-console-consumer   --bootstrap-server localhost:9092   --topic sasl-ssl-test   --from-beginning   --timeout-ms 15000
  249  kafka-console-consumer   --bootstrap-server localhost:9093   --topic sasl-ssl-test   --from-beginning   --group sasl-ssl-inline-test-group   --consumer-property security.protocol=SASL_SSL   --consumer-property sasl.mechanism=PLAIN   --consumer-property sasl.jaas.config='org.apache.kafka.common.security.plain.PlainLoginModule required username="alice" password="alice-secret";'   --consumer-property ssl.truststore.location=/home/suhasss/kafka-security-demo/certs/broker.truststore.jks   --consumer-property ssl.truststore.password=changeit
  250  cd ~/kafka-security-demo
  251  kafka-console-producer   --broker-list localhost:9093   --producer-property security.protocol=SASL_SSL   --producer-property sasl.mechanism=PLAIN   --producer-property sasl.jaas.config='org.apache.kafka.common.security.plain.PlainLoginModule required username="alice" password="alice-secret";'   --producer-property ssl.truststore.location=/home/suhasss/kafka-security-demo/certs/broker.truststore.jks   --producer-property ssl.truststore.password=changeit   --topic sasl-ssl-test
  252  cd ~/kafka-security-demo
  253  kafka-console-producer   --broker-list localhost:9093   --producer-property security.protocol=SASL_SSL   --producer-property sasl.mechanism=PLAIN   --producer-property sasl.jaas.config='org.apache.kafka.common.security.plain.PlainLoginModule required username="alice" password="alice-secret";'   --producer-property ssl.truststore.location=/home/suhasss/kafka-security-demo/certs/broker.truststore.jks   --producer-property ssl.truststore.password=changeit   --topic sasl-ssl-test
  254  kafka-console-consumer   --bootstrap-server localhost:9093   --topic sasl-ssl-test   --from-beginning   --consumer-property security.protocol=SASL_SSL   --consumer-property sasl.mechanism=PLAIN   --consumer-property sasl.jaas.config='org.apache.kafka.common.security.plain.PlainLoginModule required username="alice" password="alice-secret";'   --consumer-property ssl.truststore.location=/home/suhasss/kafka-security-demo/certs/broker.truststore.jks   --consumer-property ssl.truststore.password=changeit
  255  kafka-console-consumer   --bootstrap-server localhost:9093   --topic sasl-ssl-test   --from-beginning   --group sasl-ssl-inline-test-group-2   --consumer-property security.protocol=SASL_SSL   --consumer-property sasl.mechanism=PLAIN   --consumer-property sasl.jaas.config='org.apache.kafka.common.security.plain.PlainLoginModule required username="alice" password="alice-secret";'   --consumer-property ssl.truststore.location=/home/suhasss/kafka-security-demo/certs/broker.truststore.jks   --consumer-property ssl.truststore.password=changeit
  256  cd ~/kafka-security-demo
  257  kafka-run-class kafka.tools.GetOffsetShell   --broker-list localhost:9093   --command-config config/client-sasl-plain-ssl.properties   --topic sasl-ssl-test
  258  cd ~/kafka-security-demo
  259  kafka-consumer-groups   --bootstrap-server localhost:9093   --command-config config/client-sasl-plain-ssl.properties   --group sasl-ssl-inline-test-group-new   --describe
  260  cd ~/kafka-security-demo
  261  kafka-console-producer   --bootstrap-server localhost:9093   --producer.config config/client-sasl-plain-ssl.properties   --topic sasl-ssl-fresh
  262  kafka-run-class kafka.tools.GetOffsetShell   --broker-list localhost:9093   --command-config config/client-sasl-plain-ssl.properties   --topic sasl-ssl-test
  263  kafka-console-consumer   --bootstrap-server localhost:9093   --consumer.config config/client-sasl-plain-ssl.properties   --topic sasl-ssl-test   --from-beginning   --group sasl-ssl-inline-test-group-new
  264  cd ~/kafka-security-demo
  265  kafka-topics   --bootstrap-server localhost:9093   --command-config config/client-sasl-plain-ssl.properties   --create   --topic sasl-ssl-fresh   --partitions 1   --replication-factor 1
  266  kafka-topics   --bootstrap-server localhost:9093   --command-config config/client-sasl-plain-ssl.properties   --describe   --topic sasl-ssl-fresh
  267  cd ~/kafka-security-demo
  268  kafka-console-consumer   --bootstrap-server localhost:9093   --consumer.config config/client-sasl-plain-ssl.properties   --topic sasl-ssl-fresh   --from-beginning   --group sasl-ssl-inline-test-group-fresh
  269  kafka-run-class kafka.tools.GetOffsetShell   --broker-list localhost:9093   --command-config config/client-sasl-plain-ssl.properties   --topic sasl-ssl-test
  270  kafka-server-stop
  271  # wait a few seconds
  272  kafka-server-start /home/suhasss/kafka-security-demo/config/server-sasl-plain-ssl-external.properties
  273  cd ~/kafka-security-demo
  274  kafka-topics   --bootstrap-server localhost:9093   --command-config config/client-sasl-plain-ssl.properties   --list
  275  cd ~/kafka-security-demo
  276  kafka-console-consumer   --bootstrap-server localhost:9093   --consumer.config config/client-sasl-plain-ssl.properties   --topic sasl-ssl-demo2   --group sasl-ssl-demo2-group-v3   --from-beginning   --consumer-property auto.offset.reset=earliest
  277  cd ~/kafka-security-demo
  278  kafka-console-consumer   --bootstrap-server localhost:9093   --consumer.config config/client-sasl-plain-ssl.properties   --topic sasl-ssl-demo2   --from-beginning   --group sasl-ssl-demo2-group
  279  cd ~/kafka-security-demo
  280  kafka-server-stop
  281  ps -ef | grep kafka
  282  cd ~/kafka-security-demo
  283  kafka-server-start /home/suhasss/kafka-security-demo/config/server-sasl-plain-ssl-external.properties
  284  cd ~/kafka-security-demo
  285  kafka-topics   --bootstrap-server localhost:9093   --command-config config/client-sasl-plain-ssl.properties   --list
  286  kafka-topics   --bootstrap-server localhost:9093   --command-config config/client-sasl-plain-ssl.properties   --create   --topic sasl-ssl-test   --partitions 1   --replication-factor 1
  287  kafka-topics   --bootstrap-server localhost:9093   --command-config config/client-sasl-plain-ssl.properties   --list
  288  kafka-console-producer   --broker-list localhost:9093   --producer.config config/client-sasl-plain-ssl.properties   --topic sasl-ssl-test
  289  kafka-run-class kafka.tools.GetOffsetShell   --bootstrap-server localhost:9093   --command-config config/client-sasl-plain-ssl.properties   --topic sasl-ssl-test
  290  kafka-console-consumer   --bootstrap-server localhost:9093   --consumer.config config/client-sasl-plain-ssl.properties   --topic sasl-ssl-demo2   --partition 0   --offset 0   --max-messages 3   --timeout-ms 5000
  291  ps -ef | grep kafka
  292  kafka-server-start /home/suhasss/kafka-security-demo/config/server-sasl-plain-ssl-external.properties
  293  cd ~/kafka-security-demo
  294  kafka-console-consumer   --bootstrap-server localhost:9093   --topic mtls-test-2   --consumer.config config/client-mtls.properties   --from-beginning   --group fresh-group-1
  295  cd ~/kafka-security-demo
  296  kafka-server-start config/server-1-mtls.properties
  297  kafka-console-producer   --bootstrap-server localhost:9093   --topic mtls-test
  298  cd ~/kafka-security-demo
  299  mkdir -p scenarios
  300  cp config/server-tls-external.properties    scenarios/server-scenario1-tls-external.properties
  301  cp config/server-mtls-external.properties    scenarios/server-scenario2-mtls-external.properties
  302  cp config/server-sasl-ssl-external.properties    scenarios/server-scenario3-sasl-ssl-external.properties
  303  kafka-console-consumer   --bootstrap-server localhost:9093   --consumer.config config/client-sasl-plain-ssl-scenario4.properties   --topic sasl-ssl-mtls-test   --from-beginning
  304  cd ~/kafka-security-demo
  305  cp config/server-sasl-ssl-external.properties    config/server-sasl-ssl-external-mtls-interbroker.properties
  306  ls -l config
  307  cd ~/kafka-security-demo
  308  # Server config: scenario 3 → scenario 4
  309  cp config/server-sasl-plain-ssl-external.properties    config/server-sasl-plain-ssl-external-mtls-interbroker.properties
  310  # Client config: reuse SASL/PLAIN over SSL config
  311  cp config/client-sasl-plain-ssl.properties    config/client-sasl-plain-ssl-scenario4.properties
  312  nano config/server-sasl-plain-ssl-external-mtls-interbroker.properties
  313  kafka-server-stop
  314  sleep 3
  315  kafka-server-start config/server-sasl-plain-ssl-external-mtls-interbroker.properties
  316  kafka-server-start config/server-1-tls.properties
  317  cd ~/kafka-security-demo
  318  cp config/server-sasl-plain-ssl-external-mtls-interbroker.properties    config/server-sasl-plain-ssl-external-mtls-interbroker-acls.properties
  319  nano config/server-sasl-plain-ssl-external-mtls-interbroker-acls.properties
  320  kafka-server-stop
  321  sleep 3
  322  kafka-server-start config/server-sasl-plain-ssl-external-mtls-interbroker-acls.properties
  323  cat config/kafka_server_jaas.conf
  324  export KAFKA_OPTS='-Djava.security.auth.login.config=/home/suhasss/kafka-security-demo/config/kafka_server_jaas.conf'
  325  kafka-server-stop
  326  sleep 3
  327  kafka-server-start config/server-sasl-plain-ssl-external-mtls-interbroker-acls.properties
  328  cd ~/kafka-security-demo
  329  nano config/client-sasl-plain-ssl-admin.properties
  330  kafka-topics   --bootstrap-server localhost:9093   --command-config config/client-sasl-plain-ssl-admin.properties   --create   --topic sasl-ssl-mtls-acl-test   --partitions 1   --replication-factor 1
  331  cd ~/kafka-security-demo
  332  cp config/client-sasl-plain-ssl.properties config/client-sasl-plain-ssl-admin.properties
  333  kafka-topics   --bootstrap-server localhost:9093   --command-config config/client-sasl-plain-ssl-admin.properties   --create   --topic sasl-ssl-mtls-acl-test   --partitions 1   --replication-factor 1
  334  kafka-acls   --authorizer-properties zookeeper.connect=localhost:2181   --add   --allow-principal User:admin   --operation All   --cluster
  335  kafka-topics   --bootstrap-server localhost:9093   --command-config config/client-sasl-plain-ssl-admin.properties   --create   --topic sasl-ssl-mtls-acl-test   --partitions 1   --replication-factor 1
  336  kafka-acls   --authorizer-properties zookeeper.connect=localhost:2181   --add   --allow-principal User:admin   --operation All   --topic sasl-ssl-mtls-acl-test
  337  kafka-topics   --bootstrap-server localhost:9093   --command-config config/client-sasl-plain-ssl-admin.properties   --create   --topic sasl-ssl-mtls-acl-test   --partitions 1   --replication-factor 1
  338  nano config/client-sasl-plain-ssl-admin.properties
  339  kafka-topics   --bootstrap-server localhost:9093   --command-config config/client-sasl-plain-ssl-admin.properties   --create   --topic sasl-ssl-mtls-acl-test   --partitions 1   --replication-factor 1
  340  nano /home/suhasss/kafka-security-demo/config/kafka_server_jaas.conf
  341  cd ~/kafka-security-demo
  342  rm config/.kafka_server_jaas.conf.swp
  343  nano config/kafka_server_jaas.conf
  344  export KAFKA_OPTS='-Djava.security.auth.login.config=/home/suhasss/kafka-security-demo/config/kafka_server_jaas.conf'
  345  kafka-server-stop
  346  sleep 3
  347  kafka-server-start config/server-sasl-plain-ssl-external-mtls-interbroker-acls.properties
  348  nano config/server-sasl-plain-ssl-external-mtls-interbroker-acls.properties
  349  kafka-server-stop
  350  sleep 3
  351  kafka-server-start config/server-sasl-plain-ssl-external-mtls-interbroker-acls.properties
  352  ps -ef | grep kafka
  353  ls -l /tmp/kafka-logs/.lock
  354  suhasss@Suhas:~/kafka-security-demo$ ls -l /tmp/kafka-logs/.lock
  355  -rw-r--r-- 1 suhasss suhasss 0 Dec  4 07:55 /tmp/kafka-logs/.lock
  356  rm /tmp/kafka-logs/.lock
  357  cd ~/kafka-security-demo
  358  kafka-server-start config/server-sasl-plain-ssl-external-mtls-interbroker-acls.properties
  359  git init
  360  git add .
  361  git commit -m "Initial commit: Kafka security demo (TLS, mTLS, SASL/PLAIN, mTLS inter-broker)"
  362  sudo apt update && sudo apt upgrade -y
  363  sudo apt install -y openjdk-17-jdk python3 python3-pip openssl wget unzip
  364  pip3 install confluent-kafka
  365  cd ~
  366  python3 -m venv kafka-env
  367  source ~/kafka-env/bin/activate
  368  apt install python3.12-venv
  369  sudo apt install python3.12-venv
  370  rm -rf ~/kafka-env
  371  cd ~
  372  python3 -m venv kafka-env
  373  source ~/kafka-env/bin/activate
  374  pip install confluent-kafka
  375  cd ~
  376  wget https://packages.confluent.io/archive/7.6/confluent-community-7.6.0.tar.gz
  377  tar -xzf confluent-community-7.6.0.tar.gz
  378  echo 'export CONFLUENT_HOME=$HOME/confluent-7.6.0' >> ~/.bashrc
  379  echo 'export PATH=$CONFLUENT_HOME/bin:$PATH' >> ~/.bashrc
  380  source ~/.bashrc
  381  mkdir -p ~/kafka-security-demo/{certs,config,python,logs}
  382  cd ~/kafka-security-demo
  383  cp $CONFLUENT_HOME/etc/kafka/server.properties config/server-0-plaintext.properties
  384  touch config/server-1-tls.properties config/client-tls.properties
  385  touch python/tls_producer.py python/tls_consumer.py
  386  cd ~/kafka-security-demo/certs
  387  openssl genrsa -out ca.key 4096
  388  openssl req -new -x509 -key ca.key -out ca.crt -days 365   -subj "/CN=Demo-CA/OU=Kafka/O=Demo/L=BLR/C=IN"
  389  # Create broker keystore with a keypair
  390  keytool -genkeypair -alias broker   -keyalg RSA -keystore broker.keystore.jks   -storepass changeit -keypass changeit   -dname "CN=localhost,OU=Kafka,O=Demo,L=BLR,C=IN"
  391  # CSR for broker
  392  keytool -keystore broker.keystore.jks -alias broker   -certreq -file broker.csr -storepass changeit
  393  # Sign CSR with our CA
  394  openssl x509 -req -in broker.csr -CA ca.crt -CAkey ca.key   -CAcreateserial -out broker.crt -days 365 -sha256
  395  # Import CA + broker cert back into keystore
  396  keytool -keystore broker.keystore.jks -alias CARoot   -import -file ca.crt -storepass changeit -noprompt
  397  keytool -keystore broker.keystore.jks -alias broker   -import -file broker.crt -storepass changeit -noprompt
  398  keytool -keystore broker.truststore.jks -alias CARoot   -import -file ca.crt -storepass changeit -noprompt
  399  cd ~/kafka-security-demo
  400  cat << 'EOF' > config/server-1-tls.properties
  401  broker.id=1
  402  log.dirs=/tmp/kafka-logs
  403  zookeeper.connect=localhost:2181
  404  listeners=PLAINTEXT://:9092,EXTERNAL_SSL://:9093
  405  advertised.listeners=PLAINTEXT://localhost:9092,EXTERNAL_SSL://localhost:9093
  406  listener.security.protocol.map=PLAINTEXT:PLAINTEXT,EXTERNAL_SSL:SSL
  407  inter.broker.listener.name=PLAINTEXT
  408  ssl.keystore.location=/home/suhasss/kafka-security-demo/certs/broker.keystore.jks
  409  ssl.keystore.password=changeit
  410  ssl.key.password=changeit
  411  ssl.truststore.location=/home/suhasss/kafka-security-demo/certs/broker.truststore.jks
  412  ssl.truststore.password=changeit
  413  ssl.client.auth=none
  414  num.network.threads=3
  415  num.io.threads=8
  416  socket.send.buffer.bytes=102400
  417  socket.receive.buffer.bytes=102400
  418  socket.request.max.bytes=104857600
  419  EOF
  420  cat << 'EOF' > config/client-tls.properties
  421  security.protocol=SSL
  422  ssl.ca.location=/home/suhasss/kafka-security-demo/certs/ca.crt
  423  EOF
  424  CONF = {
  425  }
  426  def delivery_report(err, msg):
  427  if __name__ == "__main__":;     producer = Producer(CONF)
  428  EOF
  429  cat << 'EOF' > python/tls_producer.py
  430  from confluent_kafka import Producer
  431  CONF = {
  432      "bootstrap.servers": "localhost:9093",
  433      "security.protocol": "SSL",
  434      "ssl.ca.location": "/home/suhasss/kafka-security-demo/certs/ca.crt",
  435  }
  436  def delivery_report(err, msg):
  437      if err is not None:
  438          print(f"Delivery failed: {err}")
  439      else:
  440          print(f"Produced to {msg.topic()} [{msg.partition()}] @ offset {msg.offset()}")
  441  if __name__ == "__main__":
  442      producer = Producer(CONF)
  443      for i in range(5):
  444          producer.produce("tls-test", f"hello tls {i}".encode(), callback=delivery_report)
  445      producer.flush()
  446      print("All TLS messages sent.")
  447  EOF
  448  cat << 'EOF' > python/tls_consumer.py
  449  from confluent_kafka import Consumer
  450  CONF = {
  451      "bootstrap.servers": "localhost:9093",
  452      "security.protocol": "SSL",
  453      "ssl.ca.location": "/home/suhasss/kafka-security-demo/certs/ca.crt",
  454      "group.id": "tls-python-group",
  455      "auto.offset.reset": "earliest",
  456  }
  457  if __name__ == "__main__":
  458      consumer = Consumer(CONF)
  459      consumer.subscribe(["tls-test"])
  460      print("Starting TLS consumer...")
  461      try:
  462          while True:
  463              msg = consumer.poll(1.0)
  464              if msg is None:
  465                  continue
  466              if msg.error():
  467                  print("Error:", msg.error())
  468                  continue
  469              print("Received:", msg.value().decode())
  470      except KeyboardInterrupt:
  471          print("Stopping consumer.")
  472      finally:
  473          consumer.close()
  474  EOF
  475  ls config
  476  ls python
  477  code ~/kafka-security-demo
  478  cd ~/kafka-security-demo
  479  kafka-console-consumer   --bootstrap-server localhost:9093   --consumer.config config/client-tls.properties   --topic tls-test   --partition 0   --offset 0   --max-messages 10
  480  cd ~/kafka-security-demo
  481  source ~/kafka-env/bin/activate
  482  python python/tls_producer.py
  483  cd ~/kafka-security-demo
  484  source ~/kafka-env/bin/activate
  485  python python/tls_consumer.py
  486  cd ~/kafka-security-demo
  487  cp config/server-1-tls.properties config/server-1-mtls.properties
  488  cd ~/kafka-security-demo/certs
  489  pwd        # should show /home/suhasss/kafka-security-demo/certs
  490  ls         # you’ll see broker.keystore.jks, ca.crt, ca.key, ...
  491  keytool -genkeypair   -alias client1   -keyalg RSA   -keystore client1.keystore.jks   -storepass changeit   -keypass changeit   -dname "CN=client1,OU=kafka,O=demo,L=BLR,C=IN"
  492  ls
  493  keytool -certreq   -alias client1   -keystore client1.keystore.jks   -storepass changeit   -file client1.csr
  494  ls
  495  openssl x509 -req -in client1.csr   -CA ca.crt -CAkey ca.key -CAcreateserial   -out client1.crt -days 365 -sha256
  496  ls
  497  keytool -importcert   -alias CARoot   -file ca.crt   -keystore client1.keystore.jks   -storepass changeit -noprompt
  498  keytool -importcert   -alias client1   -file client1.crt   -keystore client1.keystore.jks   -storepass changeit -noprompt
  499  keytool -list -v -keystore client1.keystore.jks -storepass changeit
  500  keytool -importcert   -alias CARoot   -file ca.crt   -keystore client.truststore.jks   -storepass changeit -noprompt
  501  ls
  502  nano ~/kafka-security-demo/config/client-mtls.properties
  503  zookeeper-server-start $CONFLUENT_HOME/etc/kafka/zookeeper.properties
  504  kafka-topics   --create   --topic tls-test   --bootstrap-server localhost:9093   --command-config config/client-tls.properties   --replication-factor 1   --partitions 1
  505  cd ~/kafka-security-demo
  506  cat << 'EOF' > config/client-tls.properties
  507  security.protocol=SSL
  508  ssl.truststore.location=/home/suhasss/kafka-security-demo/certs/broker.truststore.jks
  509  ssl.truststore.password=changeit
  510  EOF
  511  kafka-topics   --create   --topic tls-test   --bootstrap-server localhost:9093   --command-config config/client-tls.properties   --replication-factor 1   --partitions 1
  512  kafka-topics   --list   --bootstrap-server localhost:9093   --command-config config/client-tls.properties
  513  cd ~/kafka-security-demo
  514  kafka-console-producer   --bootstrap-server localhost:9093   --topic mtls-test-2   --producer.config config/client-mtls.properties
  515  cd ~/kafka-security-demo
  516  kafka-topics   --bootstrap-server localhost:9092   --delete   --topic mtls-test-2
  517  kafka-topics   --bootstrap-server localhost:9092   --create   --topic mtls-test-2   --partitions 1   --replication-factor 1
  518  kafka-topics   --bootstrap-server localhost:9092   --describe   --topic mtls-test-2
  519  kafka-console-consumer   --bootstrap-server localhost:9093   --consumer.config config/client-sasl-plain-ssl-scenario4.properties   --topic sasl-ssl-mtls-test   --partition 0   --offset 0   --max-messages 10
  520  cd ~/kafka-security-demo
  521  kafka-topics   --bootstrap-server localhost:9093   --command-config config/client-sasl-plain-ssl-scenario4.properties   --list
  522  kafka-topics   --bootstrap-server localhost:9093   --command-config config/client-sasl-plain-ssl-scenario4.properties   --create   --topic sasl-ssl-mtls-test   --partitions 1   --replication-factor 1
  523  kafka-console-producer   --bootstrap-server localhost:9093   --producer.config config/client-sasl-plain-ssl-scenario4.properties   --topic sasl-ssl-mtls-test
  524  cd ~/kafka-security-demo
  525  kafka-run-class kafka.tools.GetOffsetShell   --broker-list localhost:9093   --command-config config/client-sasl-plain-ssl.properties   --topic sasl-ssl-demo2
  526  cd ~/kafka-security-demo
  527  kafka-console-consumer   --bootstrap-server localhost:9093   --consumer.config config/client-sasl-plain-ssl.properties   --topic sasl-ssl-demo2   --partition 0   --offset 0   --max-messages 10
  528  git init
  529  git add .
  530  git commit -m "Initial commit: Kafka security demo (TLS, mTLS, SASL/PLAIN, mTLS inter-broker)"
  531  git config --global user.name "Suhassszsz"
  532  git config --global user.email "yothisissuhasssssss@gmail.com"
  533  git config --global --list
  534  git add .
  535  git commit -m "Initial commit: Kafka security demo (TLS, mTLS, SASL/PLAIN, mTLS inter-broker)"
  536  git remote add origin https://github.com/Suhassszsz/kafka-security-demo.git
  537  git branch -M main
  538  git push -u origin main
  539  kafka-topics   --bootstrap-server localhost:9093   --command-config config/client-sasl-plain-ssl.properties   --create   --topic sasl-ssl-demo2   --partitions 1   --replication-factor 1
  540  kafka-topics   --bootstrap-server localhost:9093   --command-config config/client-sasl-plain-ssl.properties   --describe   --topic sasl-ssl-demo2
  541  cd ~/kafka-security-demo
  542  kafka-console-producer   --bootstrap-server localhost:9093   --producer.config config/client-sasl-plain-ssl.properties   --topic sasl-ssl-demo2
  543  kafka-run-class kafka.tools.GetOffsetShell   --broker-list localhost:9092   --topic mtls-test-2
  544  kafka-console-consumer   --bootstrap-server localhost:9093   --topic mtls-test-2   --consumer.config config/client-mtls.properties   --partition 0   --offset 0   --max-messages 10
  545  https://github.com/Suhassszsz/kafka-security-demo.git
  546  cd ~/kafka-security-demo
  547  git remote add origin https://github.com/Suhassszsz/kafka-security-demo.git
  548  git clone https://github.com/Suhassszsz/kafka-security-demo.git
  549  mv kafka-security-demo kafka-security-demo-old
  550  git clone https://github.com/Suhassszsz/kafka-security-demo.git
  551  kafka-console-consumer   --bootstrap-server localhost:9093   --consumer.config config/client-tls.properties   --topic tls-test   --partition 0   --offset 0   --max-messages 10
  552  cd ~/kafka-security-demo-old   # or ~/kafka-security-demo if configs are there
  553  kafka-console-consumer   --bootstrap-server localhost:9093   --consumer.config config/client-tls.properties   --topic tls-test   --partition 0   --offset 0   --max-messages 10
  554  kafka-console-consumer   --bootstrap-server localhost:9093   --consumer.config config/client-tls.properties   --topic tls-test   --from-beginning
  555  kafka-console-producer   --bootstrap-server localhost:9093   --producer.config config/client-tls.properties   --topic tls-test
  556  kafka-run-class kafka.tools.GetOffsetShell   --bootstrap-server localhost:9093   --topic tls-test
  557  cd ~/kafka-security-demo
  558  kafka-console-consumer   --bootstrap-server localhost:9093   --consumer.config config/client-tls.properties   --topic tls-test   --from-beginning
  559  kafka-console-producer   --bootstrap-server localhost:9093   --producer.config config/client-tls.properties   --topic tls-test
  560  kafka-server-stop
  561  sleep 3
  562  cd ~/kafka-security-demo
  563  kafka-server-start config/server-1-tls.properties
  564  zookeeper-server-start ~/confluent-7.6.0/etc/kafka/zookeeper.properties
  565  cd ~/kafka-security-demo
  566  kafka-server-start config/server-tls-external.properties
  567  kafka-console-producer   --bootstrap-server localhost:9093   --producer.config config/client-tls.properties   --topic tls-test
  568  cd ~/kafka-security-demo
  569  kafka-server-start config/server-tls-external.properties
  570  kafka-console-producer   --bootstrap-server localhost:9093   --producer.config config/client-tls.properties   --topic tls-test
  571  cd ~/kafka-security-demo-old
  572  kafka-server-start config/server-tls-external.properties
  573  kafka-console-producer   --bootstrap-server localhost:9093   --producer.config config/client-tls.properties   --topic tls-test
  574  cd ~/kafka-security-demo
  575  ls config/server*.properties
  576  cd ~/kafka-security-demo-old
  577  ls config/server*.properties
  578  cd ~/kafka-security-demo
  579  # stop any old broker if running (will just exit if none)
  580  kafka-server-stop
  581  sleep 3
  582  # Scenario 1: start TLS external listener
  583  kafka-server-start config/server-1-tls.properties
  584  cd ~/kafka-security-demo
  585  kafka-console-producer   --bootstrap-server localhost:9093   --producer.config config/client-tls.properties   --topic tls-test
  586  cd ~/kafka-security-demo
  587  kafka-topics   --create   --bootstrap-server localhost:9092   --topic tls-test   --partitions 1   --replication-factor 1
  588  cd ~/kafka-security-demo
  589  kafka-topics   --create   --bootstrap-server localhost:9092   --topic tls-test 1   --partitions 1   --replication-factor 1
  590  cd ~/kafka-security-demo
  591  kafka-topics   --create   --bootstrap-server localhost:9092   --topic tls-test   --partitions 1   --replication-factor 1
  592  kafka-console-producer   --bootstrap-server localhost:9093   --producer.config config/client-mtls.properties   --topic mtls-test
  593  cd ~/kafka-security-demo
  594  kafka-topics   --create   --bootstrap-server localhost:9093   --command-config config/client-mtls.properties   --topic mtls-test   --partitions 1   --replication-factor 1
  595  kafka-console-consumer   --bootstrap-server localhost:9093   --consumer.config config/client-mtls.properties   --topic mtls-test   --partition 0   --offset 0   --max-messages 10
  596  suhasss@Suhas:~/kafka-security-demo-old$ kafka-console-consumer   --bootstrap-server localhost:9093   --consumer.config config/client-mtls.properties   --topic mtls-test   --partition 0   --offset 0   --max-messages 10
  597  kafka-console-consumer   --bootstrap-server localhost:9093   --consumer.config config/client-mtls.properties   --topic mtls-test   --partition 0   --offset 0   --max-messages 10
  598  kafka-console-consumer   --bootstrap-server localhost:9093   --consumer.config config/client-mtls.properties   --topic mtls-test   --partition 0   --offset 3   --max-messages 5
  599  cd ~/kafka-security-demo
  600  kafka-server-stop
  601  sleep 3
  602  export KAFKA_OPTS='-Djava.security.auth.login.config=/home/suhasss/kafka-security-demo/config/kafka_server_jaas.conf'
  603  kafka-server-start config/server-sasl-plain-ssl-external.properties
  604  cd ~/kafka-security-demo
  605  mkdir -p config
  606  cp ~/kafka-security-demo-old/config/kafka_server_jaas.conf config/
  607  cd ~/kafka-security-demo
  608  # make sure config folder exists (it does, but safe)
  609  mkdir -p config
  610  # copy JAAS file from old project
  611  cp ~/kafka-security-demo-old/config/kafka_server_jaas.conf config/
  612  find ~ -maxdepth 5 -type f -iname '*jaas*.conf' 2>/dev/null
  613  unset KAFKA_OPTS
  614  kafka-console-producer   --bootstrap-server localhost:9093   --producer.config config/client-sasl-plain-ssl.properties   --topic sasl-ssl-demo
  615  cd ~/kafka-security-demo-old
  616  kafka-console-consumer   --bootstrap-server localhost:9093   --consumer.config config/client-sasl-plain-ssl.properties   --topic sasl-ssl-demo   --from-beginning
  617  kafka-console-producer   --bootstrap-server localhost:9093   --producer.config config/client-sasl-plain-ssl.properties   --topic sasl-ssl-demo
  618  kafka-console-consumer   --bootstrap-server localhost:9093   --consumer.config config/client-sasl-plain-ssl.properties   --topic sasl-ssl-demo
  619  kafka-topics   --describe   --bootstrap-server localhost:9093   --command-config config/client-sasl-plain-ssl.properties   --topic sasl-ssl-mtls-test
  620  cd ~/kafka-security-demo
  621  kafka-console-consumer   --bootstrap-server localhost:9093   --consumer.config config/client-sasl-plain-ssl.properties   --topic sasl-ssl-mtls-test   --partition 0   --offset 0   --max-messages 10
  622  cd ~/kafka-security-demo
  623  kafka-topics   --create   --bootstrap-server localhost:9093   --command-config config/client-sasl-plain-ssl.properties   --topic sasl-ssl-mtls-test   --partitions 1   --replication-factor 1
  624  kafka-topics   --describe   --bootstrap-server localhost:9093   --command-config config/client-sasl-plain-ssl.properties   --topic sasl-ssl-mtls-test
  625  cd ~/kafka-security-demo
  626  kafka-console-producer   --bootstrap-server localhost:9093   --producer.config config/client-sasl-plain-ssl.properties   --topic sasl-ssl-mtls-test
  627  cd ~/kafka-security-demo
  628  # Stop any old broker (safe even if none)
  629  kafka-server-stop
  630  sleep 3
  631  # Very important: remove the JAAS setting that was breaking ZK
  632  unset KAFKA_OPTS
  633  # Start Scenario 4 broker: SASL/PLAIN over SSL (external) + mTLS for inter-broker
  634  kafka-server-start config/server-sasl-plain-ssl-external-mtls-interbroker.properties
  635  kafka-console-consumer   --bootstrap-server localhost:9093   --consumer.config config/client-sasl-plain-ssl.properties   --topic sasl-ssl-demo   --partition 0   --offset 0   --max-messages 10
  636  kafka-topics   --describe   --bootstrap-server localhost:9093   --command-config config/client-sasl-plain-ssl.properties   --topic sasl-ssl-demo
  637  kafka-console-producer   --bootstrap-server localhost:9093   --producer.config config/client-sasl-plain-ssl.properties   --topic sasl-ssl-demo
  638  cd ~/kafka-security-demo
  639  nano config/server-sasl-plain-ssl-external.properties
  640  cd ~/kafka-security-demo
  641  kafka-server-stop
  642  sleep 3
  643  kafka-server-start config/server-sasl-plain-ssl-external.properties
  644  kafka-console-consumer   --bootstrap-server localhost:9093   --consumer.config config/client-mtls.properties   --topic mtls-test   --partition 0   --offset 0   --max-messages 10
  645  kafka-topics   --describe   --bootstrap-server localhost:9093   --command-config config/client-mtls.properties   --topic mtls-test
  646  kafka-console-producer   --bootstrap-server localhost:9093   --producer.config config/client-mtls.properties   --topic mtls-test
  647  kafka-console-consumer   --bootstrap-server localhost:9093   --consumer.config config/client-tls.properties   --topic tls-test   --partition 0   --offset 0   --max-messages 10
  648  kafka-topics   --describe   --bootstrap-server localhost:9093   --command-config config/client-tls.properties   --topic tls-test
  649  kafka-console-producer   --bootstrap-server localhost:9093   --producer.config config/client-tls.properties   --topic tls-test
  650  cd ~/kafka-security-demo
  651  kafka-server-stop    # just to be safe
  652  sleep 3
  653  kafka-server-start config/server-1-tls.properties
  654  cd ~/confluent-7.6.0
  655  zookeeper-server-start etc/kafka/zookeeper.properties
  656  cd ~/confluent-7.6.0
  657  zookeeper-server-start etc/kafka/zookeeper.properties
  658  kafka-topics   --describe   --bootstrap-server localhost:9093   --command-config config/client-tls.properties   --topic tls-test
  659  kafka-console-producer   --bootstrap-server localhost:9093   --producer.config config/client-tls.properties   --topic tls-test
  660  cd ~/kafka-security-demo
  661  kafka-server-stop
  662  sleep 3
  663  unset KAFKA_OPTS
  664  kafka-server-start config/server-sasl-plain-ssl-external-mtls-interbroker.properties
  665  cd ~/kafka-security-demo
  666  nano config/server-sasl-plain-ssl-external.properties
  667  cd ~/kafka-security-demo
  668  kafka-server-stop
  669  sleep 3
  670  kafka-server-start config/server-sasl-plain-ssl-external.properties
  671  kafka-topics   --describe   --bootstrap-server localhost:9093   --command-config config/client-sasl-plain-ssl.properties   --topic sasl-ssl-mtls-test
  672  cd ~/kafka-security-demo
  673  kafka-console-producer   --bootstrap-server localhost:9093   --producer.config config/client-sasl-plain-ssl.properties   --topic sasl-ssl-mtls-test
  674  cd ~/kafka-security-demo
  675  kafka-server-stop 
  676  sleep 3
  677  kafka-server-start config/server-1-tls.properties
  678  cd ~/kafka-security-demo
  679  kafka-console-consumer   --bootstrap-server localhost:9093   --consumer.config config/client-sasl-plain-ssl.properties   --topic sasl-ssl-mtls-test   --partition 0   --offset 0   --max-messages 10
  680  kafka-console-consumer   --bootstrap-server localhost:9093   --consumer.config config/client-sasl-plain-ssl.properties   --topic sasl-ssl-demo   --partition 0   --offset 0   --max-messages 10
  681  kafka-console-producer   --bootstrap-server localhost:9093   --producer.config config/client-sasl-plain-ssl.properties   --topic sasl-ssl-demo
  682  kafka-console-consumer   --bootstrap-server localhost:9093   --consumer.config config/client-mtls.properties   --topic mtls-test   --partition 0   --offset 0   --max-messages 10
  683  kafka-console-consumer   --bootstrap-server localhost:9093   --consumer.config config/client-tls.properties   --topic tls-test   --partition 0   --offset 0   --max-messages 10
  684  kafka-topics   --describe   --bootstrap-server localhost:9093   --command-config config/client-mtls.properties   --topic mtls-test
  685  cd ~/kafka-security-demo
  686  kafka-console-producer   --bootstrap-server localhost:9093   --producer.config config/client-mtls.properties   --topic mtls-test
  687  kafka-console-producer   --bootstrap-server localhost:9093   --producer.config config/client-tls.properties   --topic tls-test
  688  kafka-topics --describe --bootstrap-server localhost:9092 --topic tls-test
  689  kafka-topics   --describe   --bootstrap-server localhost:9093   --command-config config/client-tls.properties   --topic tls-test
  690  kafka-server-stop
  691  sleep 3
  692  kafka-server-start config/server-1-tls.properties
  693  cd ~/kafka-security-demo-old
  694  kafka-server-stop   # safe, even if nothing is running
  695  sleep 3
  696  kafka-server-start config/server-1-tls.properties
  697  kafka-topics   --describe   --bootstrap-server localhost:9093   --command-config config/client-tls.properties   --topic tls-test
  698  cd ~/confluent-7.6.0
  699  zookeeper-server-start etc/kafka/zookeeper.properties
  700  cd ~/kafka-security-demo
  701  kafka-console-consumer   --bootstrap-server localhost:9093   --consumer.config config/client-tls.properties   --topic tls-test   --from-beginning
  702  cd ~/kafka-security-demo
  703  # Stop any old broker (safe even if none)
  704  kafka-server-stop
  705  sleep 3
  706  unset KAFKA_OPTS
  707  kafka-server-start config/server-sasl-plain-ssl-external-mtls-interbroker.properties
  708  kafka-console-consumer   --bootstrap-server localhost:9093   --consumer.config config/client-tls.properties   --topic tls-test   --from-beginning   --max-messages 1
  709  kafka-console-consumer   --bootstrap-server localhost:9093   --consumer.config config/client-tls.properties   --topic tls-test   --from-beginning   --max-messages 1
  710  cp config/server-sasl-plain-ssl-external-mtls-interbroker.properties    config/server-sasl-plain-ssl-external-mtls-interbroker-backup.properties
  711  cp config/server-sasl-plain-ssl-external.properties    config/server-sasl-plain-ssl-external-mtls-interbroker.properties
  712  /home/suhasss/confluent-7.6.0/bin/zookeeper-server-start -daemon config/zookeeper.properties
  713  /home/suhasss/confluent-7.6.0/bin/kafka-server-start -daemon config/server-sasl-plain-ssl-external-mtls-interbroker.properties
  714  kafka-console-consumer   --bootstrap-server localhost:9093   --consumer.config config/client-sasl-plain-ssl.properties   --topic sasl-ssl-demo2   --from-beginning   --max-messages 1
  715  bin/kafka-topics   --create   --topic acl-demo   --partitions 1   --replication-factor 1   --bootstrap-server localhost:9093   --command-config /home/suhasss/kafka-security-demo/config/client-sasl-plain-ssl.properties
  716  bin/kafka-console-consumer   --topic acl-demo   --bootstrap-server localhost:9093   --consumer.config /home/suhasss/kafka-security-demo/config/client-sasl-plain-ssl.properties   --from-beginning --max-messages 10
  717  cd /home/suhasss/confluent-7.6.0
  718  bin/kafka-console-consumer   --topic acl-demo   --bootstrap-server localhost:9093   --consumer.config /home/suhasss/kafka-security-demo/config/client-sasl-plain-ssl.properties   --from-beginning --max-messages 10
  719  cd /home/suhasss/confluent-7.6.0
  720  bin/kafka-console-consumer   --topic acl-demo   --bootstrap-server localhost:9093   --consumer.config /home/suhasss/kafka-security-demo/config/client-sasl-plain-ssl.properties   --from-beginning --max-messages 10
  721  bin/kafka-run-class kafka.tools.GetOffsetShell --broker-list localhost:9093 --topic acl-demo --time -1
  722  # try 512MB heap
  723  KAFKA_HEAP_OPTS="-Xms128m -Xmx512m"   bin/kafka-run-class kafka.tools.GetOffsetShell --broker-list localhost:9093 --topic acl-demo --time -1
  724  suhasss@Suhas:~/confluent-7.6.0$ # try 512MB heap
  725  KAFKA_HEAP_OPTS="-Xms128m -Xmx512m"   bin/kafka-run-class kafka.tools.GetOffsetShell --broker-list localhost:9093 --topic acl-demo --time -1
  726  cd /home/suhasss/confluent-7.6.0
  727  bin/kafka-console-consumer   --topic acl-demo   --bootstrap-server localhost:9093   --consumer.config /home/suhasss/kafka-security-demo/config/client-sasl-plain-ssl.properties   --from-beginning --max-messages 10 --group quick-check-$(date +%s)
  728  tail -F /home/suhasss/confluent-7.6.0/logs/server.log | egrep --line-buffered -i "Produce|Fetch|JoinGroup|Sasl|SSL|NotAuthorized|AuthorizationException|SaslAuthenticationException|ERROR|WARN"
  729  cd /home/suhasss/confluent-7.6.0
  730  bin/kafka-topics   --create --topic __consumer_offsets   --partitions 50   --replication-factor 1   --bootstrap-server localhost:9093   --command-config /home/suhasss/kafka-security-demo/config/client-sasl-plain-ssl.properties
  731  bin/kafka-topics   --describe --topic __consumer_offsets   --bootstrap-server localhost:9093   --command-config /home/suhasss/kafka-security-demo/config/client-sasl-plain-ssl.properties
  732  bin/kafka-topics   --list   --bootstrap-server localhost:9093   --command-config /home/suhasss/kafka-security-demo/config/client-sasl-plain-ssl.properties
  733  nano /home/suhasss/confluent-7.6.0/etc/kafka/server.properties
  734  /home/suhasss/confluent-7.6.0/etc/kafka/server.properties
  735  nano /home/suhasss/confluent-7.6.0/etc/kafka/server.properties
  736  bin/kafka-server-stop
  737  sleep 5
  738  bin/kafka-server-start -daemon /home/suhasss/confluent-7.6.0/etc/kafka/server.properties
  739  bin/kafka-topics   --list   --bootstrap-server localhost:9093   --command-config /home/suhasss/kafka-security-demo/config/client-sasl-plain-ssl.properties
  740  ps -ef | grep kafka | grep -v grep
  741  tail -n 100 /home/suhasss/confluent-7.6.0/logs/server.log
  742  nano /home/suhasss/confluent-7.6.0/etc/kafka/server.properties
  743  bin/kafka-server-start -daemon /home/suhasss/confluent-7.6.0/etc/kafka/server.properties
  744  bin/kafka-topics --list   --bootstrap-server localhost:9093   --command-config /home/suhasss/kafka-security-demo/config/client-sasl-plain-ssl.properties
  745  tail -n 50 /home/suhasss/confluent-7.6.0/logs/server.log
  746  grep -i "listeners" /home/suhasss/confluent-7.6.0/etc/kafka/server.properties
  747  grep -i "advertised.listeners" /home/suhasss/confluent-7.6.0/etc/kafka/server.properties
  748  grep -i "listener.security.protocol.map" /home/suhasss/confluent-7.6.0/etc/kafka/server.properties
  749  grep -i "inter.broker.listener.name" /home/suhasss/confluent-7.6.0/etc/kafka/server.properties
  750  grep -i "Started" /home/suhasss/confluent-7.6.0/logs/server.log | grep -i listener
  751  grep -i "ERROR" /home/suhasss/confluent-7.6.0/logs/server.log | grep -i ssl
  752  nano /home/suhasss/confluent-7.6.0/etc/kafka/server.properties
  753  bin/kafka-server-stop
  754  sleep 5
  755  bin/kafka-server-start -daemon /home/suhasss/confluent-7.6.0/etc/kafka/server.properties
  756  ss -tulpen | grep 909
  757  tail -n 50 /home/suhasss/confluent-7.6.0/logs/server.log
  758  cat ~/kafka-security-demo/certs/password.txt
  759  rm -rf /home/suhasss/kafka-security-demo/certs
  760  mkdir -p /home/suhasss/kafka-security-demo/certs
  761  cd /home/suhasss/kafka-security-demo/certs
  762  openssl req -new -x509 -keyout ca.key -out ca.crt -days 365 -passout pass:password123 -subj "/CN=ca.demo"
  763  keytool -genkeypair   -alias broker   -keyalg RSA   -keystore broker.keystore.jks   -storepass password123   -keypass password123   -dname "CN=localhost,OU=Demo,O=Demo,L=BLR,S=KA,C=IN"
  764  keytool -certreq   -alias broker   -keystore broker.keystore.jks   -storepass password123   -file broker.csr
  765  openssl x509 -req   -in broker.csr   -CA ca.crt   -CAkey ca.key   -CAcreateserial   -out broker.crt   -days 365   -passin pass:password123
  766  keytool -import -noprompt   -alias CARoot   -file ca.crt   -keystore broker.keystore.jks   -storepass password123
  767  keytool -import -noprompt   -alias broker   -file broker.crt   -keystore broker.keystore.jks   -storepass password123
  768  keytool -import -noprompt   -alias CARoot   -file ca.crt   -keystore broker.truststore.jks   -storepass password123
  769  nano /home/suhasss/confluent-7.6.0/etc/kafka/server.properties
  770  bin/kafka-server-stop
  771  sleep 5
  772  bin/kafka-server-start -daemon /home/suhasss/confluent-7.6.0/etc/kafka/server.properties
  773  cd /home/suhasss/confluent-7.6.0
  774  bin/kafka-server-stop
  775  sleep 5
  776  bin/kafka-server-start -daemon /home/suhasss/confluent-7.6.0/etc/kafka/server.properties
  777  ss -tulpen | grep 9093
  778  bin/kafka-topics --list   --bootstrap-server localhost:9093   --command-config /home/suhasss/kafka-security-demo/config/client-sasl-plain-ssl.properties
  779  nano /home/suhasss/kafka-security-demo/config/client-ssl.properties
  780  bin/kafka-topics --list   --bootstrap-server localhost:9093   --command-config /home/suhasss/kafka-security-demo/config/client-ssl.properties
  781  bin/kafka-console-producer   --topic acl-demo   --bootstrap-server localhost:9093   --producer.config /home/suhasss/kafka-security-demo/config/client-ssl.properties
  782  history > ~/kafka-security-demo/snapshots/terminal-21-history.sh
