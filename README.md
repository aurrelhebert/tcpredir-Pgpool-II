# PgPool2 Proxy Application

A TCP proxy application that redirects database connections to PgPool2 for connection pooling and load balancing.

## Overview

This application provides a transparent proxy layer that redirects TCP connections to a PostgreSQL database through PgPool2, enabling connection pooling, load balancing, and failover capabilities.

## Configuration

Set the following environment variables:

```sh
CC_ENABLE_PGPOOL="true"
REDIR_TCP_PORT="4040"
```

- `CC_ENABLE_PGPOOL`: Enables PgPool2 functionality. See the [PgPool guide](https://www.clever.cloud/developers/guides/pgpool/) for more details
- `REDIR_TCP_PORT`: Set to 4040 (internal VM port) to redirect incoming VM TCP redirection to local Pgpool-II. See [TCP redirections documentation](https://www.clever.cloud/developers/doc/administrate/tcp-redirections/) for more details

## Usage

1. Configure the required environment variables on a new Javascript application on clever cloud
2. Link a PostgreSQL add-on to it
3. Connect your database client using the application domain name and the public specified redirection port

The proxy will forward connections from the redirect port to the running local Pgpool-II. 

Using the credentials information of the PostgreSQL add-on, simply change the host and the port. 

```
psql -h <APP_DOMAIN_NAME> -p <TCP_REDIR_PUBLIC_PORT> -U <POSTGRESQL_ADDON_USER> -d <POSTGRESQL_ADDON_DB>
```

## Benefits

- **Scalable**: Scales automatically with your Clever Cloud instances
- **Minimalist**: Only requires a simple TCP redirection setup
- **Authenticated**: Uses the existing PostgreSQL add-on authentication (no additional configuration needed)

## Considerations

- A Python HTTP server runs on port 8080 to keep the application active
- Consider using a custom domain instead of the default cleverapps.io domain
