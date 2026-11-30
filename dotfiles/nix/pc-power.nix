{ pkgs, ... }:

let
  # Empaqueta los scripts del repo en un solo derivation para que los wrappers
  # encuentren pc-mode a su lado y la regla sudo apunte al binario correcto.
  pcPower = pkgs.runCommandLocal "pc-power" { } ''
    mkdir -p $out/bin
    cp ${../bin/pc-mode} $out/bin/pc-mode
    cp ${../bin/pc-frio} $out/bin/pc-frio
    cp ${../bin/pc-balance} $out/bin/pc-balance
    cp ${../bin/pc-turbo} $out/bin/pc-turbo
    chmod 755 $out/bin/pc-mode $out/bin/pc-frio $out/bin/pc-balance $out/bin/pc-turbo
  '';
in
{
  environment.systemPackages = [ pcPower ];

  # Permite cambiar de perfil desde los atajos de Hyprland (y al iniciar sesion)
  # sin pedir contrasena. Solo se autoriza el helper pc-mode.
  security.sudo.extraRules = [
    {
      users = [ "saintdev" ];
      commands = [
        {
          command = "${pcPower}/bin/pc-mode";
          options = [ "NOPASSWD" ];
        }
      ];
    }
  ];
}
