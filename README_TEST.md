# MISP-Modules (AI) - Test

How you test your modules depends on your deployment strategy 

1. Secure - [misp-docker](https://github.com/MISP/misp-docker)
- can be tested from `docker exec -it -u root misp-core /bin/bash` as it contains `curl` and other helpful services
2. Insecure [misp-docker with misp-modules dynamically built + clients](deploy/docker-compose.yaml)
- can be tested from `docker exec -it -u root misp-core /bin/bash` as it contains `curl` and other helpful services
- from web browser and other clients described below
- see table below for details. 

 ## 1. Clients

| Service                  | Status                                     | Repo / Binary                                          | Deployment Location                                                                               |
| :----------------------- | :----------------------------------------- | ------------------------------------------------------ | :------------------------------------------------------------------------------------------------ |
| **Web Browser**          | Operational                                |                                                        | n/a - use as installed application                                                                |
| **MISP**                 | Not connected, optional API key management | https://github.com/MISP/MISP                           | http://localhost:80                                                                               |
| **curl**                 | Operational                                | https://github.com/curl/curl                           | n/a - use as system tool                                                                          |
| **Bruno**                | Operational                                | https://www.useBruno.com/                              | n/a - use as AppImage                                                                             |
| **Swagger Docs**         | Operational                                | https://github.com/swagger-api/swagger-editor          | http://localhost:90/                                                                              |
| **misp-modules-website** | Operational                                | https://github.com/MISP/misp-modules/tree/main/website | http://localhost:7008/                                                                            |
| **misp-modules-cli**     | Operational                                | https://github.com/MISP/misp-modules-cli               | n/a - use as `docker exec -it misp-modules-cli misp-modules-cli ...`                              |
| **Restish**              | Not yet tested                             | https://rest.sh                                        | n/a - use [release](https://github.com/rest-sh/restish/releases/tag/v0.21.2), build, or dockerize |

### 1.1. Web Browser
N.B. `misp-modules` runs on port `6666` by default. This port is not accessible by the browser due to security reasons. Nginx is used to make services accessible via the browser on port `6660` see below.

* openapi spec: [http://localhost:6660/openapi.json](http://localhost:6660/openapi.json)
* modules endpoint: [http://localhost:6660/modules](http://localhost:6660/modules)
* healthcheck: [http://localhost:6660/healthcheck](http://localhost:6660/healthcheck)
* version: [http://localhost:6660/version](http://localhost:6660/versi#on)
* query: [http://localhost:6660/query](http://localhost:6660/query) does not support URL click, it requires `POST` therefore this is available via `curl` see below.

### 1.2. MISP
- https://www.misp-project.org/misp-training/3.1-misp-modules.pdf - Slide 7 & 8 

#### Import Menu Sequences and Button Presses on your MISP Instance GUI
- Administration -> Server Settings & Maintenance -> Plugins -> Enrichment
  - Plugin.Enrichment_services_enable
  - Searching for your new module 
- Event Actions -> Add Event
- Event Actions -> List Events -> Select Event -> Add Attribute 
- Event Actions -> List Events -> Select Event -> Select Attribute -> Enrich Event > Select modules -> Enrich

### 1.3. curl
- List available modules
    ```bash
    curl -s http://localhost:6666/modules | jq .
    ```

- List available modules and filter for the `virustotal` module
    ```bash
    curl -s http://localhost:6666/modules | jq '.[] | select(.name == "virustotal")'
    ```
- List available modules and filter for the `video_analysis_objects` module
    ```    
    curl -s http://misp-modules:6666/modules | jq '.[] | select(.name == "video_analysis_objects")'
    ```
`
- Call the `dns` module defined by https://github.com/MISP/misp-modules/blob/main/misp_modules/modules/expansion/dns.py
    ```bash
    curl -X 'POST' \
    'http://localhost:6666/query' \
    -H 'accept: application/json' \
    -H 'Content-Type: application/json' \
    -d '{
    "module": "dns",
    "timeout": 1,
    "domain": "www.circl.lu",
    "config": {}
    }'
    ```

- Call the `virustotal_public` module defined by https://github.com/MISP/misp-modules/blob/main/misp_modules/modules/expansion/virustotal_public.py
    ```bash
    curl -s 'http://localhost:6666/query' \
    -H "Content-Type: application/json" \
    --data '{
    "module": "virustotal_public",
    "attribute": {
        "type": "domain",
        "value": "circl.lu",
        "uuid": "YOUR_UUID_HERE"
    },
    "config": {
        "apikey": "YOUR_API_KEY"
    }
    }' | jq .
    ```    

### 1.4. Bruno (similar to Postman)

- Save the OpenAPI spec to a file 
    ```
    curl -s http://localhost:6666/openapi.json > openapi.json
    ```
- Import this file as a collection to `Bruno` https://docs.useBruno.com/get-started/import-export-data/import-collections
- Update the `baseURL` variable to the URL of your misp-modules e.g. http://localhost:6666/ 

### 1.5. Swagger Docs

- Visit http://localhost:90/ 
- Ensure that you have completed the [Post Deployment Config](../deploy/README_DEPLOY.md#post-deployment-config) steps to update the server url "http://localhost:6660" to avoid security / CORS error

### 1.6. misp-modules-website
- https://www.misp-project.org/misp-training/3.1-misp-modules.pdf - slide 19 to 23

### 1.7. misp-modules-cli 

- `misp-modules-cli` docker contains a misp-modules-cli command to call functionality on `misp-modules` container 
    - Run misp-modules-cli command from command line of host of docker stack
      - run the value `circl.lu` against all the modules 
      ```
      docker exec -it misp-modules-cli misp-modules-cli --url http://misp-modules:6666 --value "www.circl.lu"
      ```
      - run the value `circl.lu` against the `dns` module 
      ```
      docker exec -it misp-modules-cli misp-modules-cli --url http://misp-modules:6666 --value circl.lu --module dns
      ```

    - Run misp-modules-cli command from inside the docker container
      ```
      misp-modules-cli --url http://misp-modules:6666 --value "www.circl.lu"
      ```

### 1.8. Restish
- https://rest.sh/#/configuration

