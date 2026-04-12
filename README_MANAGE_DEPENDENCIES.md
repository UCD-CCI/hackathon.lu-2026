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
This repo allows you to make changes to local submodules of `misp-modules` and `misp-docker` to simplify your deployment process. 

- [misp-modules](./misp-modules)
  - update [project.toml](./misp-modules/pyproject.toml) to include your new desired dependencies   
- [Dockerfile.misp-modules](Dockerfile.misp-modules) is designed to dynamically build [misp-modules](./misp-modules/) submodule when you make changes  
  - See [README_DEPLOY.md](README_DEPLOY.md) for deploy options.
  - N.B. ensure that you have correctly configured your .env which is generated from [template.env](template.env)
