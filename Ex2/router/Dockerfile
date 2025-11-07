FROM alpine:3.16

RUN apk add --no-cache iptables iproute2

CMD sh -c "echo 1 > /proc/sys/net/ipv4/ip_forward && \
           iptables -t nat -A POSTROUTING -o eth0 -j MASQUERADE && \
           sleep infinity"
