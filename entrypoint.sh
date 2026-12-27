#!/usr/bin/env bash
# Starts Spring PetClinic REST in RESTgym: see /infrastructure/api/restgym-api.sh

source /infrastructure/api/restgym-api.sh

restgym_run_api 8080 \
    java -javaagent:/infrastructure/jacoco/org.jacoco.agent-0.8.12-runtime.jar=includes=org.springframework.samples.petclinic.*,output=tcpserver,port=12345,address=127.0.0.1 \
        -Dfile.encoding=UTF-8 \
        -Dserver.port=8080 \
        -Dspring.profiles.active=h2,spring-data-jpa \
        -jar /api/pet-clinic-api.jar
