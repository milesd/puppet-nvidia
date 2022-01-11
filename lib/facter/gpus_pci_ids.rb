Facter.add(:gpus_pci_ids) do
  setcode do
    output = Facter::Util::Resolution.exec("lspci | grep NVIDIA | grep VGA | cut -f1 -d ' ' | cut -f1 -d '.'")
    # For Testing purposes
    # output = Facter::Util::Resolution.exec("lspci | grep 'VGA compatible' | cut -f1 -d ' ' | cut -f1 -d '.'")
    output.split('\n')
  end
end
