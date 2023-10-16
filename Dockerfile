FROM jfrog.shared.aws.mmfsl.net/docker-virtual-repository/gradle:7.6-jdk19 AS build
COPY --chown=gradle:gradle . /home/app
WORKDIR /home/app
ARG ARTIFACTORY_USER
ARG ARTIFACTORY_PASSWORD
ARG GRADLE_PROFILE=jfrog
ENV GRADLE_USER_HOME=/home/app/.gradle

RUN gradle build -PartifactoryUser=$ARTIFACTORY_USER \
    -PartifactoryPassword=$ARTIFACTORY_PASSWORD -Pprofile=$GRADLE_PROFILE \
    -x test -x jacocoTestCoverageVerification -x integrationTest -x contractTest


FROM jfrog.shared.aws.mmfsl.net/docker-virtual-repository/eclipse-temurin:19-jre
EXPOSE 80
RUN mkdir /app
COPY --from=build /home/app/build/libs/*SNAPSHOT.jar /app/fos-coll-mobile.jar

COPY --from=build /home/app/mahindrafinance.in.public.pem /app/
RUN keytool -import -cacerts -alias mahindrafinance.in -noprompt -file /app/mahindrafinance.in.public.pem

ENTRYPOINT ["java","-jar","/app/fos-coll-mobile.jar"]
