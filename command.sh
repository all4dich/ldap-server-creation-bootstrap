#!/bin/bash
ldapadd -x -H ldap://localhost:389 -D "cn=admin,dc=sunjoo,dc=org" -w admin123 -f ./ldif/01-base-structure.ldif
ldapadd -x -H ldap://localhost:389 -D "cn=admin,dc=sunjoo,dc=org" -w admin123 -f ./ldif/02-admin-user.ldif
ldapadd -x -H ldap://localhost:389 -D "cn=admin,dc=sunjoo,dc=org" -w admin123 -f ./ldif/03-hierarchical-teams.ldif
ldapadd -x -H ldap://localhost:389 -D "cn=admin,dc=sunjoo,dc=org" -w admin123 -f ./ldif/04-sample-tasks.ldif
ldapadd -x -H ldap://localhost:389 -D "cn=admin,dc=sunjoo,dc=org" -w admin123 -f ./ldif/05-sample-people.ldif
ldapadd -x -H ldap://localhost:389 -D "cn=admin,dc=sunjoo,dc=org" -w admin123 -f ./ldif/06-task-assignments.ldif
