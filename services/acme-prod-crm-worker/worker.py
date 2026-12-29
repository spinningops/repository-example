import time


def main():
    print("acme-prod-crm-worker: waiting for the next job")
    while True:
        time.sleep(30)


if __name__ == "__main__":
    main()
