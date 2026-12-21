.PHONY: bootstrap switch test update fmt

# First-time setup only (installs darwin-rebuild):
bootstrap:
	sudo nix run nix-darwin -- switch --flake .#MacBook-Pro-von-Nils

switch:
	sudo darwin-rebuild switch --flake .#MacBook-Pro-von-Nils

test:
	nix flake check
	nix build .#darwinConfigurations.MacBook-Pro-von-Nils.config.system.build.toplevel --no-link

update:
	nix flake update

fmt:
	nix fmt .