# MISP-modules (AI) - MANAGE DEPENDENCIES

## 1. modules-modules python dependency management

N.B.[misp-docker](https://github.com/MISP/misp-docker/blob/master/modules/Dockerfile) is used to build the `misp-modules` container. This container does not have virtual environment.

To update the dependencies you can 

1. Manage dependencies in the `misp-modules` container 
2. Manage dependencies in [misp-modules](https://github.com/MISP/misp-modules)

### 1.1. Manage dependencies in the misp-modules container 
**N.B.** Changes are destroyed on restart. 

List installed python libraries
```bash
docker exec -it -u root misp-modules pip list
```

Install a new dependency 
```bash
docker exec -it -u root misp-modules pip install dependency_name
```

Install a new dependencies from a requirements.txt file stored locally 
```bash
docker exec -it misp-modules pip install -r < /dev/stdin requirements.txt
```

### 1.2. Manage dependencies in misp-modules fork
**N.B** Required management of docker build in related repos 

- Fork [misp-modules](https://github.com/MISP/misp-modules)
  - update [project.toml](https://github.com/MISP/misp-modules/blob/main/pyproject.toml) to include your new desired dependencies   
- Fork [misp-docker](https://github.com/MISP/misp-docker)  
  - Update `misp-module` service in [docker-compose](https://github.com/MISP/misp-docker/blob/master/docker-compose.yml#L338) to dynamically build misp-modules from your new fork
  -  Deploy with `docker-compose up --build -d`
  - N.B. ensure that you have correctly configured your .env (based on [template.env](https://github.com/MISP/misp-docker/blob/master/template.env))file correctly based on correctly

## misp-modules - writing a new module 