# Homelab

```
|---------------- Welcome to -------------------|
|      Aperture Science Home Laboratories       |
|-----------------------------------------------|
|                 .,-:;//;:=,                   |
|             . :H@@@MM@M#H/.,+%;,              |
|           ,/X+ +M@@M@MM%=,-%HMMM@X/,          |
|         -+@MM; $M@@MH+-,;XMMMM@MMMM@+-        |
|       ;@M@@M- XM@X;. -+XXXXXHHH@M@M#@/.       |
|     ,%MM@@MH ,@%=            .---=-=:=,.      |
|     =@#@@@MX .,              -%HX$$%%%+;      |
|     =-./@M@M$                  .;@MMMM@MM:    |
|     X@/ -$MM/                    .+MM@@@M$    |
|   ,@M@H: :@:                    . =X#@@@@-    |
|   ,@@@MMX, .                    /H- ;@M@M=    |
|   .H@@@@M@+,                    %MM+..%#$.    |
|     /MMMM@MMH/.                  XM@MH; =;    |
|     /%+%$XHH@$=              , .H@@@@MX,      |
|       .=--------.           -%H.,@@@@@MX,     |
|       .%MM@@@HHHXX$$$%+= .:$MMX =M@@MM%.      |
|         =XMMM@MM@MM#H;,-+HMM@M+ /MMMX=        |
|           =%@M@M#@$-.=$@MM@@@M; %M%=          |
|             ,:+$+-,/H#MMMMMMM@= =,            |
|                   =++%%%%+/:-.                |
|-----------------------------------------------|
```

## Thematics

The setup is themed around the portal universe created by Valve Software where nodes are named after [characters from said universe](https://web.archive.org/web/20250815063639/https://theportalwiki.com/wiki/Characters)

## Technical overview

Nodes in the setup consist of Virtual Private Server *(VPS)* instances, stationary computers and portable devices.

The following technical diagram illustrates the top level structure and can be edited with [draw.io](https://app.diagrams.net/)

![Technical diagram](./homelab.drawio.png)

## Requirements

- [just](https://github.com/casey/just)
- [Ansible](https://docs.ansible.com/projects/ansible/latest/index.html)
- [Ansible-lint](https://docs.ansible.com/projects/lint/)
- [tailscale](https://tailscale.com/)

## Ansible

First write the vault key file locally

```bash
nano ./ansible/.ansible_vault_key
```

Scripts are provided using the [just utility](https://github.com/casey/just) for performing tasks. Run `just --list` or `just --choose` to see available options.

First of all you need to setup the project with it's required dependencies by running the following script:

```bash
just setup
```

## Enable exit nodes in tailnet

The headscale cli can be used to enable a node with the given `<NODE-ID>` to act as an exit node in the tailnet. This allows other nodes to optionally route all their traffic through the exit node.

```bash
sudo headscale nodes approve-routes -i <NODE-ID> -r 0.0.0.0/0
```

This then needs to be enabled on the node itself using the tailscale cli

```bash
sudo tailscale set --advertise-exit-node
```
