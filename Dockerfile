FROM debian:wheezy
ENV CATALINA_HOME /usr/local/tomcat
ENV PATH $CATALINA_HOME/bin:$PATH
ENV JAVA_HOME /usr/lib/jvm/java-6-openjdk-amd64
RUN echo "deb http://archive.debian.org/debian wheezy main contrib non-free" > /etc/apt/sources.list && echo "deb http://archive.debian.org/debian-security wheezy/updates main contrib non-free" >> /etc/apt/sources.list && apt-get update -o Acquire::Check-Valid-Until=false -o Acquire::AllowInsecureRepositories=true && apt-get install -y --force-yes openjdk-6-jre-headless wget && rm -rf /var/lib/apt/lists/*
RUN mkdir -p $CATALINA_HOME && wget -q https://archive.apache.org/dist/tomcat/tomcat-7/v7.0.109/bin/apache-tomcat-7.0.109.tar.gz -O /tmp/tomcat.tar.gz && tar -xzf /tmp/tomcat.tar.gz -C $CATALINA_HOME --strip-components=1 && rm /tmp/tomcat.tar.gz
COPY . /usr/local/tomcat/webapps/openmrs/
RUN sed -i 's/port="8080"/port="8080" scheme="https" secure="true"/' /usr/local/tomcat/conf/server.xml
EXPOSE 8080
CMD ["catalina.sh", "run"]
