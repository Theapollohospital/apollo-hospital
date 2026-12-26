FROM azul/zulu-openjdk-debian:6-latest
ENV CATALINA_HOME /usr/local/tomcat
ENV PATH $CATALINA_HOME/bin:$PATH
RUN apt-get update && apt-get install -y wget && rm -rf /var/lib/apt/lists/*
RUN mkdir -p $CATALINA_HOME && wget -q https://archive.apache.org/dist/tomcat/tomcat-7/v7.0.109/bin/apache-tomcat-7.0.109.tar.gz -O /tmp/tomcat.tar.gz && tar -xzf /tmp/tomcat.tar.gz -C $CATALINA_HOME --strip-components=1 && rm /tmp/tomcat.tar.gz
COPY . /usr/local/tomcat/webapps/openmrs/
RUN sed -i 's/port="8080"/port="8080" scheme="https" secure="true"/' /usr/local/tomcat/conf/server.xml
EXPOSE 8080
CMD ["catalina.sh", "run"]
