from confluent_kafka import Consumer, TopicPartition, KafkaException

CONF = {
    "bootstrap.servers": "localhost:9093",
    "security.protocol": "SSL",
    "ssl.ca.location": "/home/suhasss/kafka-security-demo/certs/ca.crt",
    "group.id": "tls-python-direct",   
    "enable.auto.commit": False,
    "auto.offset.reset": "earliest",
}


def main():
    print("Creating consumer with config:")
    for k, v in CONF.items():
        print(f"  {k} = {v}")

    consumer = Consumer(CONF)

    
    
    tp = TopicPartition("tls-test", 0, 0)
    print("Assigning partition explicitly:", tp)
    consumer.assign([tp])

    print("Starting poll loop from tls-test[0] @ offset 0 ...")

    try:
        while True:
            msg = consumer.poll(1.0)

            if msg is None:
                print("  -> No message (None)")
                continue

            if msg.error():
                print("  -> Error from broker:", msg.error())
                continue

            print(
                f"  -> GOT MESSAGE: topic={msg.topic()}, "
                f"partition={msg.partition()}, offset={msg.offset()}, "
                f"value={msg.value().decode()}"
            )

    except KeyboardInterrupt:
        print("Stopping consumer (KeyboardInterrupt)...")
    except KafkaException as e:
        print("KafkaException:", e)
    finally:
        consumer.close()
        print("Consumer closed.")


if __name__ == "__main__":
    main()
