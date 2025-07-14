# LDAP Server Setup for sunjoo.org

This setup provides an LDAP server using osixia/openldap:1.5.0 with hierarchical organizational structure.

## Structure

- **Domain**: sunjoo.org
- **Base DN**: dc=sunjoo,dc=org
- **Admin Account**: uid=admin,ou=people,dc=sunjoo,dc=org

### Organizational Units

1. **People** (`ou=people`) - posixAccount-based user accounts
2. **Teams** (`ou=teams`) - Hierarchical department structure
3. **Tasks** (`ou=tasks`) - Project tasks that can be assigned to multiple people
4. **Groups** (`ou=groups`) - For additional grouping needs

### Hierarchical Team Structure

```
teams/
├── engineering/
│   ├── frontend/
│   ├── backend/
│   └── devops/
├── operations/
│   ├── support/
│   └── it/
├── sales/
└── marketing/
```

## Usage

### Start the LDAP Server

```bash
docker-compose up -d
```

### Access phpLDAPadmin

- URL: http://localhost:8080
- Login DN: cn=admin,dc=sunjoo,dc=org
- Password: admin123

### Default Credentials

- **LDAP Admin**: cn=admin,dc=sunjoo,dc=org / admin123
- **User Admin**: uid=admin,ou=people,dc=sunjoo,dc=org / admin123

### LDAP Ports

- **LDAP**: 389
- **LDAPS**: 636

## LDIF Files

The following LDIF files are automatically loaded:

1. `01-base-structure.ldif` - Base organizational structure
2. `02-admin-user.ldif` - Admin user account
3. `03-hierarchical-teams.ldif` - Team/department hierarchy
4. `04-sample-tasks.ldif` - Sample tasks
5. `05-sample-people.ldif` - Sample users
6. `06-task-assignments.ldif` - Task-people assignments

## Adding New Departments

To add new departments, create LDIF files in the `ldif/` directory following the hierarchical pattern:

```ldif
dn: ou=newdept,ou=teams,dc=sunjoo,dc=org
objectClass: organizationalUnit
ou: newdept
description: New Department

dn: ou=subteam,ou=newdept,ou=teams,dc=sunjoo,dc=org
objectClass: organizationalUnit
ou: subteam
description: Sub Team under New Department
```

## Task Management

Tasks are implemented as `groupOfNames` objects where:
- Task DN: `cn=task-name,ou=tasks,dc=sunjoo,dc=org`
- People are assigned via `member` attribute
- Multiple people can be assigned to the same task
- People can be assigned to multiple tasks