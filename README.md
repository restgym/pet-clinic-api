# Spring PetClinic REST for RESTgym

The integration of Spring PetClinic REST in [RESTgym](https://github.com/restgym/restgym). It is a Git submodule of RESTgym (`apis/pet-clinic/`) and does not work on its own.

## The API

REST version of the Spring PetClinic sample application, which manages a veterinary clinic.

- **Version:** 3.4.3 (commit `e0c3456`)
- **Original repository:** https://github.com/spring-petclinic/spring-petclinic-rest
- **License:** Apache-2.0
- **Domain:** Healthcare
- **Technology:** Java 17, Spring Boot 3.5.7, H2 (in-memory)
- **Original specification:** OpenAPI 3.0, written by the developers of the API
- **Operations:** 35 (34 in the corrected specification)
- **Authentication:** None (optional in the API, and disabled by default)
- **External services:** None

## How RESTgym runs it

The API runs on port 8080 with its default profiles (`h2` and `spring-data-jpa`). The database is in memory and is created again at each start, so every run begins with the same sample data: 10 owners, 13 pets, 4 visits, 6 vets, 3 specialties and 6 pet types.

## Changes to the API

None. `pet-clinic-api.jar` is built from the original repository without changes.

## Specifications

| Folder in `specifications/` | Content | Operations |
|---|---|---|
| `original/` | As provided by the API, unchanged | 35 |
| `standardized/` | The original adapted to RESTgym, given to the tools by default | 35 |
| `corrected/` | The standardized one, fixed to match the implementation | 34 |

### Original

OpenAPI 3.0.1 in YAML, written by hand by the developers of the API. The code of the API is generated from it.

Source: [`src/main/resources/openapi.yml`](https://github.com/spring-petclinic/spring-petclinic-rest/blob/e0c3456a7772e25c9c594b21697e36817e8bc847/src/main/resources/openapi.yml) in the original repository.

### Standardized

Changes from the original:

- **Server:** `http://localhost:8080` instead of `http://localhost:9966/petclinic/api`, since RESTgym runs the API on port 8080.
- **Base path:** `/petclinic/api` is moved into the paths (e.g., `/petclinic/api/owners` instead of `/owners`), for the tools that do not handle base paths.

### Corrected

Changes from the standardized specification:

- **`GET /petclinic/api/oops` removed:** the specification describes it as an operation that always fails, but the API does not implement it. It answers 500 like any unknown path.
- **Telephone of the owners:** it has exactly 10 digits. Otherwise, the API answers 500.
- **Required fields:** the `date` of a visit, and the `password`, `enabled` and `roles` (at least one) of a user.
- **Creation of specialties and visits:** the request has no `id`, because the API answers 500 if it is sent.
- **Successful responses:** the 5 creations that declared 200 answer 201. The 6 updates that declared 200, and all the deletions, answer 204 without a body.
- **Response codes:** 304 is removed, since the API never answers it. 400 is removed from the operations without a body, where an invalid id gives a 500.
- **Empty lists:** the operations that list resources answer 404 when they find nothing.
- **Error responses:** the media type is `application/problem+json`. `ProblemDetail` has `instance`, and not `schemaValidationErrors`. The 404 responses of the `GET` operations have no body.

One difference remains: the 404 responses of the other operations can have no body.

## Known behavior

These behaviors come from the original API, and RESTgym keeps them:

- The API answers 500 to every unhandled exception. This includes unknown paths, invalid path parameters (e.g., `/petclinic/api/owners/abc`) and `GET /petclinic/api/oops`.
- The H2 web console is reachable at `/petclinic/h2-console/`. It is not in the specification, but a tool that finds it could run SQL on the database.

## Changes since RESTgym 2

The code of the API and the operations of the specification are the same: only the changes common to all the APIs apply.

The results of this API in RESTgym 3 are not comparable with those in RESTgym 2.

Other changes, common to all the APIs, are in [the list of the APIs of RESTgym](https://github.com/restgym/restgym/blob/main/apis/README.md#changes-since-restgym-2).
