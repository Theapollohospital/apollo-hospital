FROM tomcat:7-jre6
COPY . /usr/local/tomcat/webapps/openmrs/
EXPOSE 8080
CMD ["catalina.sh", "run"]
