FROM tomcat:8.5-jre8
COPY . /usr/local/tomcat/webapps/ROOT/
EXPOSE 8080
CMD ["catalina.sh", "run"]