FROM teddysun/xray:26.10.31
COPY start.sh /start.sh
RUN chmod +x /start.sh
CMD ["/start.sh"]
