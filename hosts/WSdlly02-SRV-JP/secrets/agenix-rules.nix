let
  keys = import ../../../profiles/secrets/recipients.nix;
  recipients = [
    keys.admin
    keys.srv-jp
  ];
in
{
  "hysteria.yaml.age".publicKeys = recipients;
  "xray.json.age".publicKeys = recipients;
  "cloudflared-token.age".publicKeys = recipients;
}
