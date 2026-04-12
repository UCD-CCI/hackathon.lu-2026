# MISP-modules (AI) - TOPIC

Add MISP modules to provide containerized analysis of data types including but not limited to Video, 
Images, Audio. Modules should leverage the OpenAPI interface (see reference links below). Modules 
should extend functionality to MISP/AIL. AI services should be local or on a trusted network.

## 1. Hosts 
- Alex Cronin
- David Curran

## 2. Objectives
1. Deploy [MISP](https://www.misp-project.org/documentation/) using [docker-misp](https://github.com/MISP/misp-docker) with a stack defined in [docker-compose.yml](https://github.com/MISP/misp-docker/blob/master/docker-compose.yml) (mail, redis, mariabd, misp-core, misp-modules, misp-guard) 
   - RESOURCES
     - [README_DEPLOY.md](deploy/README_DEPLOY.md) 
2. Manage dependencies for new `misp-modules` in 
   - `misp-modules` container using `pip install` (temporary)
   - [misp-modules](https://github.com/MISP/misp-modules/) fork by editing [pyproject.toml](https://github.com/MISP/misp-modules/blob/main/pyproject.toml)
   - RESOURCES
     - [README_MANAGE_DEPENDENCIES.md](develop/README_MANAGE_DEPENDENCIES.md)
3. Create new `misp-modules` AI and non-AI
   - on `misp-modules` host and attach them with bind-mounts to the docker container
   - on [misp-modules](https://github.com/MISP/misp-modules/) repo
     - RESOURCES
       - How to add your own MISP Module: https://misp.github.io/misp-modules/contribute/ 
       - [README_TEST.md](develop/README_TEST.md)
4. Update documentation on new `misp-module` on [MISP Modules Documentation](https://misp.github.io/misp-modules/) by editing [misp-modules](https://github.com/MISP/misp-modules/tree/main/documentation) 

## 3. Requirements
### 3.1. Technical Skills
- git (github, fork)
- docker (build, compose, exec, config)
- python (dependency management, alter a template module )

### 3.2. Infrastructure 
- local deployment of docker services

### 3.3. Theoretical AI Knowledge
- Basic   

## 4. Security Note
- All actions in this topic are recommended to take place on a host which is secured inside a VPN or on your local machine with appropriate firewall settings. No warranty is provided on the actions described here or deployemnt configurations.

## 5. Related Repos
- MISP modules repo - focused area of work
  - https://github.com/UCD-CCI/misp-modules
    - fork of https://github.com/MISP/misp-modules
- Build Environment - limited work required
  - https://github.com/UCD-CCI/misp-docker
    - fork of https://github.com/MISP/misp-docker

## 6. Training Materials and Tutorials 
- **Documentation**
  - MISP Modules: https://misp.github.io/misp-modules/
    - How to add your own MISP Module: https://misp.github.io/misp-modules/contribute/
  - MISP: https://www.circl.lu/services/misp-training-materials/
  - Quick Start Guide: https://www.circl.lu/doc/misp/quick-start/ 
- **Presentation**
  - Extending MISP with Python modules: https://www.misp-project.org/misp-training/3.1-misp-modules.pdf
- **Video**
  - MISP Training - Threat Intelligence Introduction for Analysts and Security Professionals - https://www.youtube.com/watch?v=boaCrgLZMCU

