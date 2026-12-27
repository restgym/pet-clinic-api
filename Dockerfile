# Spring PetClinic REST
# Base image: Ubuntu 22.04, Java 17 (headless JRE), mitmproxy and the RESTgym infrastructure (see infrastructure/api/Dockerfile)
FROM restgym/api-base:java17

# The API: its executable, its specifications and scripts
COPY ./apis/pet-clinic/ /api/

# The classes of the API, extracted from its executable to compute the code coverage
RUN python3 /infrastructure/api/extract-classes.py org.springframework.samples.petclinic

# Startup script (in /api): starts the API, the collection of code coverage and the proxy (see infrastructure/api/restgym-api.sh)
ENTRYPOINT ["bash", "/api/entrypoint.sh"]
