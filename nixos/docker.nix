{ pkgs, ... }:

{
  # Habilita o daemon do Docker
  virtualisation.docker = {
    enable = true;

    # Opcional: inicia o daemon apenas quando algum comando docker for rodado
    # enableOnBoot = false;

    # Opcional: limpeza automática periódica de imagens/containers parados
    autoPrune = {
      enable = true;
      dates = "weekly";
    };
  };

  # Adiciona o seu usuário ao grupo docker (evita usar sudo)
  users.users.leon.extraGroups = [ "docker" ];

  # Opcional: se algum projeto antigo ainda chamar `docker-compose` (v1 com hífen)
  # environment.systemPackages = with pkgs; [
  #   docker-compose
  # ];
}
