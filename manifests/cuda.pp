# @summary Installs nvidia's CUDA driver
#
# @param version
#   The version of CUDA to install.
#
# @param basrc_file_path
#   The path to the basrch file to update (uses concat).
#   If this parameter is set, will update the bashrc file with cuda environment variables.
#
class nvidia::cuda (
  String           $version          = '1.0.0',
  Optional[String] $bashrc_file_path = undef,
){

#deb http://developer.download.nvidia.com/compute/cuda/repos/ubuntu2004/x86_64 /
#https://askubuntu.com/questions/1292120/is-there-a-ppa-for-having-nvidia-cuda-toolkit-with-the-latest-cuda-11-1-for-ub
#deb http://developer.download.nvidia.com/compute/cuda/repos/ubuntu2004/x86_64 /
#Set .bashrc

#export DISTRO=ubuntu2004
#export ARCHITECTURE=x86_64
#sudo apt update
#sudo add-apt-repository ppa:graphics-drivers
#sudo apt-key adv --fetch-keys https://developer.download.nvidia.com/compute/cuda/repos/${DISTRO}/${ARCHITECTURE}/7fa2af80.pub 
#sudo bash -c "echo deb\ http://developer.download.nvidia.com/compute/cuda/repos/${DISTRO}/${ARCHITECTURE}/\ / > /etc/apt/sources.list.d/cuda.list"  
#sudo bash -c "echo deb\ http://developer.download.nvidia.com/compute/machine-learning/repos/${DISTRO}/${ARCHITECTURE}\ / > /etc/apt/sources.list.d/cuda_learn.list"  
  case $::os['release']['full'] {
    '20.04', '21.04' : {
      $repo_version = 'ubuntu2004'
    }
    default : {
      fail("${::os::distro::release::full} unsupported")
    }
  }

  # gpg keys can be found here:
  # https://developer.download.nvidia.com/compute/cuda/repos/${DISTRO}/${ARCHITECTURE}/7fa2af80.pub 
  # download keys and run the following command to get the fingerprint
  # gpg --show-keys

  include apt

  apt::source{'cuda':
    comment  => 'A repository for nvidia cuda',
    key      => {
      id     => 'AE09FE4BBD223A84B2CCFCE3F60F4B3D7FA2AF80',
      server => "https://developer.download.nvidia.com/compute/cuda/repos/${repo_version}/x86_64/7fa2af80.pub",
    },
    location => "http://developer.download.nvidia.com/compute/cuda/repos/${repo_version}/x86_64/",
    repos    => '/',
    release  => '',
    include  => {
      src => false,
      deb => true,
    }
  }

  package{"cuda-toolkit-${version}":
    ensure  => latest,
    require => Apt::Source['cuda'],
  }

  package{'libcudnn8':
    ensure  => latest,
    require => Package["cuda-toolkit-${version}"],
  }

  if $bashrc_file_path {
    $version_major = split($version,'-')
    concat::fragment{'cuda_bashrc':
      target  => $bashrc_file_path,
      content => epp('nvidia/cuda_bashrc.epp',{
        version => $version_major[0],
      }),
      require => Package['libcudnn8'],
    }
  }
}
