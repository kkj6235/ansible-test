#!/bin/bash

openssl rand -hex 24 > new-vault-pass
ansible-vault decrypt --vault-password-file=vault-pass secret.yaml
ansible-vault encrypt --vault-password-file=new-vault-pass secret.yaml