#!/bin/bash

vault write auth/userpass/users/admin \
  password="admin!" \
  policies="admin" \
  ttl="168h"

vault write auth/userpass/users/developer \
  password="developer!" \
  policies="developer" \
  ttl="168h"