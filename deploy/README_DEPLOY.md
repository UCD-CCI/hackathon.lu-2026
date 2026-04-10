# MISP-Modules (AI) - Deploy

# 1. Requirements
- docker
- curl

# 2. Security 
- Ensure that you deploy with appropriate firewall settings as container security is not documented in this session

# 3. Deploy 
In all cases it is recommend that you deploy in a fully security environment

## 3.1. MISP-Modules with MISP

To deploy a working version of MISP complete the following steps 
- Clone https://github.com/UCD-CCI/misp-docker
- Copy template.env to .env
- Make the necessary security changes as indicated in documentation
- Deploy with the following command
```
docker compose up -d
```

## 3.2. MISP-modules without MISP but with debug tools
N.B. This is **NOT** a secure deployment with many debug tools mapping to your local host to assist with testing

To deploy a focused set of tools to assist in the development of MISP modules complete the following steps 

- Clone this repo
- cd to the `deploy` dir 
- Deploy using the following command
```
docker compose up -d
```

- Deploy using the following command dynamically building 
```
docker compose up --build -d
```

# 4. Container Stack 

| container name       | URL                    | Repo (original)                                         | Comment                                                                                                            |
| -------------------- | ---------------------- | ------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------ |
| misp-modules         | http://localhost:6666/ | https://github.com/MISP/misp-modules/tree/main          | No access from webbrowser due to historical use of `6666` for IRC chat. Use proxy port `6660`                      |
| misp-modules-website | http://localhost:7008/ | https://github.com/MISP/misp-modules/tree/main/website) | runs in a separate container showing [command history](http://localhost:7008/history_session)                      |
| nginx                | http://localhost:6660/ | https://hub.docker.com/_/nginx                          | Reverse proxy to allow browser access on port `6660` to services provided by misp-modules container on port `6666` |
| misp-modules-cli     | n/a                    | https://github.com/MISP/misp-modules-cli                | CLI tool to interact with MISP-modules                                                                             |
| swagger-docs         | http://localhost:90/   | https://hub.docker.com/r/swaggerapi/swagger-editor      | Web interface to `misp-modules` via nginx proxy via port `6660`                                                    |

# 5. Post Deployment Config
---
- swagger-docs container
  - Ensure that `servers` key in openapi spec is updated as follows to avoid CORS error. `6666` is the location of the misp-modules container but `6660` is the access route through nginx to add necessary headers to avoid CORS error when contacting from browser 

    ```
      "servers": [
        {
          "url": "http://localhost:6660"
        }
      ],
    ```

# 6. Tool to monitor docker container stack
Consider using portainer to view development stack:
- portainer 
  - consider [deploying portainer](https://docs.portainer.io/start/install/server/docker/linux#deployment) on as a separate docker to allow you to monitor your stack health
  - Docker deployment `misp-modules` [portainer stack view](https://localhost:9443/#!/2/docker/stacks/misp-modules?type=2&external=true)

---

- misp-modules container
  - [http://localhost:6666/](http://localhost:6666/) - [misp-modules](https://github.com/MISP/misp-modules/tree/main) deployment, no access from webbrowser due to historical use of `6666` for IRC chat.
- misp-modules-website container
  - [http://localhost:7008/](http://localhost:7008/) - [MISP-modules website](https://github.com/MISP/misp-modules/tree/main/website) runs in a separate container showing [command history](http://localhost:7008/history_session)
- nginx container
  - [http://localhost:6660/](http://localhost:6660/) - [nginx](https://hub.docker.com/_/nginx) reverse proxy to allow browser access on port `6660` to services provided by misp-modules container on port `6666`
  - list of services available on `6666` (does not allow browser access) and `6660` (allows browser access)
    * openapi spec: [http://localhost:6660/openapi.json](http://localhost:6660/openapi.json)
    * modules endpoint: [http://localhost:6660/modules](http://localhost:6660/modules)
    * healthcheck: [http://localhost:6660/healthcheck](http://localhost:6660/healthcheck)
    * version: [http://localhost:6660/version](http://localhost:6660/version)
    * query: [http://localhost:6660/query](http://localhost:6660/query) does not support URL click, it requires POST e.g.

          ```bash
          curl -X 'POST' \
            'http://localhost:6660/query' \
            -H 'accept: application/json' \
            -H 'Content-Type: application/json' \
            -d '{
            "module": "dns",
            "timeout": 1,
            "domain": "www.circl.lu",
            "config": {}
          }'
          ```

- swagger-docs container
  - [http://localhost:90/](http://localhost:90/) - [swagger editor](https://hub.docker.com/r/swaggerapi/swagger-editor) to misp modules via nginx proxy 
  - N.B. ensure that `servers` key in openapi spec is updated as follows to avoid CORS error. `6666` is the location of the misp-modules container but `6660`
  is the access route through nginx to add necessary headers to avoid CORS error when contacting from prowser 

    ```
      "servers": [
        {
          "url": "http://localhost:6660"
        }
      ],
    ```

- [misp-modules-cli](https://github.com/MISP/misp-modules-cli) container (no exposed ports)

# 7. API key configuration

- this is controlled by MISP (@TODO)

