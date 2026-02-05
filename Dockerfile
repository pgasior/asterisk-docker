FROM ubuntu:24.04

RUN apt-get update && \
    apt-get install -y asterisk msmtp msmtp-mta nano && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

ADD runner.sh /runner.sh

CMD ["/runner.sh"]