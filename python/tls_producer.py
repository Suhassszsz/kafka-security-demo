from confluent_kafka import Producer

CONF = {
    "bootstrap.servers": "localhost:9093",
    "security.protocol": "SSL",
    "ssl.ca.location": "/home/suhasss/kafka-security-demo/certs/ca.crt",
}

def delivery_report(err, msg):
    if err is not None:
        print(f"Delivery failed: {err}")
    else:
        print(f"Produced to {msg.topic()} [{msg.partition()}] @ offset {msg.offset()}")

if __name__ == "__main__":
    producer = Producer(CONF)
    for i in range(5):
        producer.produce("tls-test", f"hello tls {i}".encode(), callback=delivery_report)
    producer.flush()
    print("All TLS messages sent.")
