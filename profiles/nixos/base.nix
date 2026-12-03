{ pkgs, ... }:
{
  users.users.wsdlly02 = {
    isNormalUser = true;
    uid = 1000;
    linger = true;
    extraGroups = [ "wheel" ];
    openssh.authorizedKeys.keys = [
      "ssh-mldsa44-ed25519 AAAAE3NzaC1tbGRzYTQ0LWVkMjU1MTkAAAVAjN83tpDyhTvmxF2JFX5A0t0/9bjW/YrPCK8YCfxQ92/hmQ4eOJyYbZ1gMcfXGCh2c8BjlaPCkFPm7hgrvQPI+GK7994ja5u3FTcD1PNPAv3hojh7RW+ml93CIZHivJjfxoeWDXT9zi8j3uP8es2b0+i/aC+RVFc05SdrVCpZamOXgwYbjp4a7yNJTotCzrgsPA4cz1xlSFawkZm5Tvfvhlnf+JNC34lICITlcAQAN4/B5vgzfHBlIYEY70S2hVwtyyyfYXPBuvuPlfhD709vz1v+f4DabsguLJME0Y6+nwoswkfYTrUg6jFyTCbmZXfsEU+t+nQ8VF643ZQVy/w4NsOMoo9fyFMrW6B2aK/fMN+z2y7rmbzMVpOfXE8sDhQ8DXK0qlCd0Ihf0R782gsMn0o7m2AxYmFOFrTxYomOwMLVmc6qqbgG0FSUIQaaaB+HspwZ61c7x/uhZkiPSl7dn9vmi0ZkfR2pmA2RT4f2+sxCoRisxMCzKaj91JT4cLWc+JD1/DmpAfzO+qX/Hv3hhZ+1wmO+udw2JLF3kArePj3fcKjymsEp14sIg6Ur3VomEgSpo8lE9KNaixBxp/qGH42mpBOV6P24Le1T5kWtdvRr8T0YJIVocm4cBU3SY7VWGG+7SRdpYkU9Rb5/WGlm3KUx/pdFmpzgE4fxe0cfW8uPfXfnpt0qcRWIE9fQfX2bE5hmyyLTyDq9kyqE3uQIzfU4P7xMrUpx4Qy622WRx/29Z6hrSyXiIgejfMowKWEHEt6TcUkMQS0f8NJ4V76rOB8m3asWL5Zch/GG5FRj8MjRPV2avwGCQyXKmpOlN1pG7sMLrweWe6eYeg9HMw3yU6j4IMXaPKaYdniIWTXz/zA33bAbztnsIU7iko/+xB0VoxNMzEZqRy1E9xrfWc1GDI/1w6kSgXKSJPsMSO77jjJ6PbpcaTwoLlVenL/wTbJV471J/vwbAsMYHI13pwd6oA2AUVYONUEIWx7dyidMnYxCYL1hJ34JXjbeYkZTjZp+AYSXgs0l6KoILVmhVKyQ11kqJP5rbVIOBPZFBf0d0TR1M49XuAMRKDkT7IRIj3MbUWSNep49fVl7l3uqNj1/I4ednNU41bHII8RAqyVPt+Thl+bC1/e+aAtoB0Otsk1lCJvZZ0VaSXPiGO3mXQqOExSrb57yFlS9TxgB0+zlIjaVmEALqk4PBw5TEtGRs0l4rrEWI17EA7GNvUSVTf8fQJklghWvYO38BOCTXhf9IfZtk5YEU91vVvuoGuTMJBi7Lc8vp6vESP+bxq5ORlBbiaKzmFAtF5Oh3GyBRyAINzhXt/s4abAunvkh0XZc/ykr+09ySjD1texYgCDM3darjraGHUJzDZjqB8CTQKOgzKjjP6VN2YEBrs4ZrOBwAzj1G3VL/hTkq7RMd635/nlpJ6zkh/k+UkvWzGp68sqSHjVDHU93146B7wQ+TPUMX7GhhZGyk5cP1/f7ZF1I/YCAtcE/HPNgIIzyjkhZCUs5+RmrV8yHlmyQZb/M+jQgQDkYbaqLt4T87Immg5Mj3K5ZwARD9JAVw8RQ+jylX70Pdhc7nl/+4+5LBWfj7E7o0/5QOiU603Q3Dqim5Yt6KbacR0lZ/1ZRcxeKolf/e1wx4wlOcxRW6tt2BaHcIxUzKxPmOpGf+bPT6URYIlM4mmyASwhhWK0OkWqLsai2b26bBP/fvSe1o8Yv8COyRexiTdQJft5ZBff+fcPQLfCFgQ4pMrdlW73GvqaoTNiFe+44vK0VvRZFWTnhZt3163ktvqSG wsdlly02@WSdlly02-PC"
    ];
  };

  environment = {
    homeBinInPath = true;
    localBinInPath = true;
  };

  security.sudo = {
    execWheelOnly = true;
    wheelNeedsPassword = false;
    extraConfig = "Defaults env_keep += \"http_proxy https_proxy all_proxy\"";
  };

  i18n.defaultLocale = "en_US.UTF-8";
  programs.fish.enable = true;
  programs.git.enable = true;
  programs.git.lfs.enable = true;
  programs.htop.enable = true;
  programs.lazygit.enable = true;

  programs.neovim = {
    enable = true;
    defaultEditor = true;
    vimAlias = true;
    viAlias = true;
    configure.customRC = ''
      set nu
      set showmatch
      set encoding=utf-8
      set fenc=utf-8
      set mouse=a
      set tabstop=2
      filetype plugin indent on
      syntax on
    '';
  };

  environment.systemPackages = with pkgs; [
    age
    agenix
    aria2
    btop
    dnsutils
    fastfetch
    fzf
    iperf
    iptables
    jq
    lsof
    ncdu
    net-tools
    nmap
    python3Env
    rclone
    ripgrep
    rsync
    tree
    wget
    zellij
  ];

  nix = {
    channel.enable = false;
    settings = {
      auto-optimise-store = true;
      experimental-features = [
        "flakes"
        "nix-command"
      ];
      trusted-users = [ "wsdlly02" ];
    };
    package = pkgs.lix;
  };
}
