# Setup the project by installing required dependencies
setup:
	ansible-galaxy install -r ./ansible/requirements.yml

# Run linting on Ansible structure
lint:
	ansible-lint ./ansible

# Edit the Ansible vault containing encrypted variables
vault:
	ansible-vault edit ./ansible/group_vars/all/vault.yml \
		--vault-password-file ./ansible/.ansible_vault_key

# Run the Ansible host update playbook
upgrade:
	if ! tailscale status > /dev/null; then tailscale up && echo "Started Tailscale"; fi

	tailscale switch headscale.simsine.no

	cd ./ansible \
	&& ansible-playbook update_hosts.yml \
		--vault-password-file .ansible_vault_key \
		--verbose

default_target := "homelab_config.yml"
local_testing_target := "local_config.yml"
# Run the Ansible configuration playbook, add <test> to target local testing playbook if available
[arg('target', pattern="default|test")]
config target="default":
	if ! tailscale status > /dev/null; then tailscale up && echo "Started Tailscale"; fi

	tailscale switch headscale.simsine.no

	cd ./ansible \
	&& ansible-playbook {{ if target == "default" { default_target } else { local_testing_target } }} \
		--vault-password-file .ansible_vault_key \
		{{ if target == "test" { "--verbose" } else { "" } }}
