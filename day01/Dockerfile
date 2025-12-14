FROM eclipse-temurin:25

# Build the compiler
WORKDIR /work
RUN apt-get update && \
    apt-get install -y --no-install-recommends git && \
    git clone https://github.com/tkohout/OSTRAJava.git

WORKDIR /work/OSTRAJava
ARG MAVEN_VERSION=3.9.11
ADD https://dlcdn.apache.org/maven/maven-3/${MAVEN_VERSION}/binaries/apache-maven-${MAVEN_VERSION}-bin.tar.gz /tmp/
ENV MAVEN_HOME=/opt/mvn
RUN mkdir $MAVEN_HOME
RUN tar --strip-components=1 -C "${MAVEN_HOME}" -xzf /tmp/apache-maven-${MAVEN_VERSION}-bin.tar.gz
ENV PATH="${PATH}:${MAVEN_HOME}/bin"
RUN sed -i s/1\.7/8/ pom.xml && mvn package

COPY day01.cyp /work/OSTRAJava/day01.cyp

RUN java -jar target/OSTRAJava-1.0-SNAPSHOT.jar compile day01.cyp

ENTRYPOINT ["java", "-jar", "target/OSTRAJava-1.0-SNAPSHOT.jar", "run", "."]
