# MISP-Modules (AI) - Deploy

## 1. Requirements
- docker
- curl

## 2. Security 
- Ensure that you deploy with appropriate firewall settings as container security is not documented in this session

## 3. Deploy 
In all cases it is recommend that you deploy in a fully security environment

To deploy a working version of MISP complete the following steps 
- Clone this repo
```
git clone --recursive git@github.com:UCD-CCI/hackathon.lu-2026.git
```
- Copy `template.env` to `.env`
- Make the necessary security changes to `.env` as indicated in [documentation](https://github.com/MISP/misp-docker/blob/master/README.md) 
- These are the min changes on a fully locked down system running on your localhost with firewall on. 
  ```
  ADMIN_EMAIL=
  ADMIN_ORG=
  ADMIN_PASSWORD=
  BASE_URL=
  ```
- Deploy with the following command suited to your needs
  - MISP
  - MISP with misp-modules dev tools 

### 3.1. MISP
This is a layered configuration deployment 
1. standard MISP deployment offered by an unedited fork [misp-docker](https://github.com/MISP/misp-docker/blob/master/docker-compose.yml)
2. compose.yaml - this offers shorter naming of the containers and builds `misp-core` `misp-guard` and `misp-modules` based on a submodule of a fork of `misp-modules`
```
docker compose up -d
```
warning - this will build a lot of components from source.

### 3.2. MISP with misp-modules dev tools

This is a layered configuration deployment involving the above configuration layers plus
- Additional containers specified in the container stack below.

#### 3.2.1. MISP-forms config 

See https://github.com/UCD-CCI/MISP-Forms for details 

- Copy `template.env.misp-forms` to `.env.misp-forms`
- Update this to the following values 
```
MISP_URL=https://misp-core
MISP_API_KEY=misp-key
MISP_VERIFY_SSL="false"
FLASK_SECRET_KEY=
LOOKYLOO_URL=
FLASK_ENV=production
FLASK_DEBUG=0
MAX_CONTENT_LENGTH_MB=5
LOG_LEVEL=INFO
```
- Create a file called `misp_keys.json` in the root containing the following json:
```json
{
    "organistion_name": "misp-apikey"
}
```
- start the stack using the `make` commands below then return this section to complete misp-forms setup

Final steps of misp-forms set up
- In MISP  create a user and a api-key for access for misp-forms to MISP
- update the `misp-apikey` in `misp_keys.json`
- restart the misp-forms container

#### 3.2.2. Slow - install everything from source
Install everything from source
```
docker compose --project-name misp --project-directory . -f ./misp-docker/docker-compose.yml -f compose.yaml -f compose.dev.yaml up -d --build
```
#### 3.2.3. Faster- install using a 3 phase Makefile

Install using Makefile with 3 phases (pull, build, up). This ensures that `misp-core` and `misp-guard` are **not** build from source
```
make dev
``` 
To take down 
```
make down
```

## 4. Container Stack 

| container name       | URL                    | Repo (original)                                        | Comment                                                                                                            |
| -------------------- | ---------------------- | ------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------ |
| misp-modules         | http://localhost:6666/ | https://github.com/MISP/misp-modules/tree/main         | No access from web browser due to historical use of `6666` for IRC chat. Use proxy port `6660`                     |
| misp-modules-website | http://localhost:7008/ | https://github.com/MISP/misp-modules/tree/main/website | Runs in a separate container showing [command history](http://localhost:7008/history_session)                      |
| nginx                | http://localhost:6660/ | https://hub.docker.com/_/nginx                         | Reverse proxy to allow browser access on port `6660` to services provided by misp-modules container on port `6666` |
| misp-modules-cli     | n/a                    | https://github.com/MISP/misp-modules-cli               | CLI tool to interact with MISP-modules                                                                             |
| swagger-docs         | http://localhost:90/   | https://hub.docker.com/r/swaggerapi/swagger-editor     | Web interface to `misp-modules` via nginx proxy via port `6660`                                                    |
| misp-forms           | http://localhost:5000/ | https://github.com/UCD-CCI/MISP-Forms                  | Simple from interface to `misp-core` to allow easy event creation                                                  |

See [README_TEST.md](README_TEST.md) to confirm that these services are operational.

## 5. Post Deployment Config
---
- swagger-docs container on http://localhost:90/ 
  - paste the output of http://localhost:6666/openapi.json into the editor window of http://localhost:90/  
  - Ensure that `servers` key in openapi spec is updated as follows to avoid CORS error. `6666` is the location of the `misp-modules` container but `6660` is the access route through nginx to add necessary headers to avoid CORS error when contacting from browser 

    ```
      "servers": [
        {
          "url": "http://localhost:6660"
        }
      ],
    ```

## 6. Tool to monitor docker container stack
Consider using portainer to view development stack:
- portainer 
  - consider [deploying portainer](https://docs.portainer.io/start/install/server/docker/linux#deployment) on as a separate docker to allow you to monitor your stack health
  - Docker deployment `misp-modules` [portainer stack view](https://localhost:9443/)

## 7. API key configuration

- This is controlled by MISP (@TODO)

## 8. Verify submodules are present 

Ensure that the expected response is achieved.
```
>cat .gitmodules
[submodule "misp-modules"]
        path = misp-modules
        url = https://github.com/UCD-CCI/misp-modules.git
[submodule "misp-docker"]
        path = misp-docker
        url = https://github.com/UCD-CCI/misp-docker.git
```
