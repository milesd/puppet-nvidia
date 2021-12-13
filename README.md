# NVIDIA

## Description

Installs the proprietary NVIDIA drivers using the default-graphics PPA.  Also can install CUDA if requested.

## Cuda Additional Setup

If CUDA was installed, users of CUDA will need to setup their .bashrc file.  The following needs to be added to the user's .bashrc file assuming CUDA 11-1 was installed.

```bash
# set PATH for cuda 11.1 installation
if [ -d "/usr/local/cuda-11.1/bin/" ]; then
    export PATH=/usr/local/cuda-11.1/bin${PATH:+:${PATH}}
    export LD_LIBRARY_PATH=/usr/local/cuda-11.1/lib64${LD_LIBRARY_PATH:+:${LD_LIBRARY_PATH}}
fi
```

I recommend using the [puppetlabs-account](https://forge.puppet.com/modules/puppetlabs/accounts) module for managing this.  Your puppet code can
manage /etc/bashrc.puppet with the above (using variables for the cuda-version).

Test the cuda setup with the following command:

```bash
nvcc  --version
```

## API

See References.md
