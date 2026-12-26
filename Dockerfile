FROM tomcat:9-jre17
COPY . /usr/local/tomcat/webapps/openmrs/
EXPOSE 8080
CMD ["catalina.sh", "run"]
