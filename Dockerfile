FROM tomcat:7.0.109-jdk6
COPY . /usr/local/tomcat/webapps/openmrs/
RUN sed -i 's/<Connector port="8080" protocol="HTTP\/1.1"/<Connector port="8080" protocol="HTTP\/1.1" scheme="https" secure="true" proxyPort="443"/' /usr/local/tomcat/conf/server.xml
EXPOSE 8080
CMD ["catalina.sh", "run"]
