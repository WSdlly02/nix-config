let
  keys = import ./recipients.nix;
  recipients = [
    keys.admin
    keys.pc
    keys.rpi5
  ];
in
{
  "easytier-secret.age".publicKeys = recipients;
}
