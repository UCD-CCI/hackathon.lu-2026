# 1. Topic - MISP-modules (AI)
Add MISP modules to provide containerized analysis of data types including but not limited to Video, 
Images, Audio. Modules should leverage the OpenAPI interface (see reference links below). Modules 
should extend functionality to MISP/AIL. AI services should be local or on a trusted network.

# 2. Hosts 
- Alex Cronin
- David Curran

# 3. Technical Skill Requirements
- git (github)
- docker
- python

# 4. Process

## 4.1. Note
If contributing to this topic please work with forks maintained by CCI so we can help with code review during the hackathon and stay aligned. 

MISP is a CIRCL project so merge requests submitted directly to their repos are welcome but CCI are note maintainers. 

## 4.2. Steps
1. Fork https://github.com/UCD-CCI/misp-modules
2. [Branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/creating-and-deleting-branches-within-your-repository) with name like `/hackathon.lu2026/module/name_of_your_module`
3. Deploy MISP modules by following [README_DEPLOY.md](deploy/README_DEPLOY.md)
   1. Deploy MISP-Modules with MISP
   2. Deploy MISP-modules without MISP but with debug tools
4. Develop your module by following https://misp.github.io/misp-modules/contribute/ 
   1. Temporary custom misp-modules can be placed in the [volumes mounted to the misp-modules container](https://github.com/UCD-CCI/misp-docker/blob/master/docker-compose.yml#L354) and will become available when `misp-modules` is restarted.   
5. Test your module using a range of clients by following 
   1. Deploy MISP-Modules with MISP - **Guide to be added**
   2. Deploy MISP-modules without MISP but with debug tools [README_TEST_MODULES.md](test/README_TEST_MODULES.md)
6. Create a [Pull Request](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/creating-a-pull-request) the CCI forks so we can assist with review.

# 5. Related Repos
- MISP modules repo - focused area of work
  - https://github.com/UCD-CCI/misp-modules
    - fork of https://github.com/MISP/misp-modules
- Build Environment - limited work required
  - https://github.com/UCD-CCI/misp-docker
    - fork of https://github.com/MISP/misp-docker

# 6. Training Materials and Tutorials 
- **Documentation**
  - MISP: https://www.circl.lu/services/misp-training-materials/
  - MISP Modules: https://misp.github.io/misp-modules/
  - How to add your own MISP Module: https://misp.github.io/misp-modules/contribute/
  - Quick Start Guide: https://www.circl.lu/doc/misp/quick-start/ 
- **Presentation**
  - Extending MISP with Python modules: https://www.misp-project.org/misp-training/3.1-misp-modules.pdf
- **Video**
  - MISP Training - Threat Intelligence Introduction for Analysts and Security Professionals - https://www.youtube.com/watch?v=boaCrgLZMCU

# Import Menu Sequences and Button Presses on your MISP Instance 
- Administration -> Server Settings & Maintenance -> Plugins -> Enrichment
  - Plugin.Enrichment_services_enable
  - Searching for your new module 
- Event Actions -> Add Event
- Event Actions -> List Events -> Select Event -> Add Attribute 
- Event Actions -> List Events -> Select Event -> Select Attribute -> Enrich Event > Select modules -> Enrich