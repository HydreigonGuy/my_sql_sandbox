# PGADMIN Setup

Start by running everything with

> docker compose up

Then go to pgadmin http://127.0.0.1:8000

To get the IP address to use, run

> docker inspect 2a212a952004 | grep IPAddress
