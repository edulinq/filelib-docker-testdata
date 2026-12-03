# FileLib Docker Testdata

This is a Docker image containing test data for EduLinq FileLib components.
This image is for testing only and should never be used in a non-testing environment.

Image Credentials:
 - Username: `root`
 - Password: `password123`

This image exposes access to files via:
 - HTTP (port 80)
 - SSH (port 22)

## Usage

The docker image is fairly standard, and does not require special care when building:

For example, you can build an image with the tag `filelib-docker-testdata` using:
```sh
docker build -t filelib-docker-testdata .
```

Once built, the container can be run using standard options.
The docker exposes standard ports for its different services (e.g., 80 fot http, 22 for ssh).
You should consider mapping these ports for testing.

```sh
# Using the previously built image.
docker run -it --rm -p 8080:80 -p 2222:22 --name filelib-docker filelib-docker-testdata

# Using the pre-built image.
docker run -it --rm -p 8080:80 -p 2222:22 --name filelib-docker ghcr.io/edulinq/filelib-docker-testdata
```

## HTTP

HTTP files are made available using a standard [lighttpd](https://www.lighttpd.net) webserver with simple settings.
The settings are located at [config/lighttpd-http.conf](config/lighttpd-http.conf).

The [testdata/http](testdata/http) directory is served.

Assuming port 8080 is published, a valid URL would be:
```
http://127.0.0.1:8080/abc.txt
```

### Authentication

Authenticated HTTP is available using the `/auth/` prefix.

| Username | Password      |
|----------|---------------|
| `root`   | `password123` |

Assuming port 8080 is published, a valid URL would be:
```
http://127.0.0.1:8080/auth/abc.txt
```

## SSH

SSH keys for root are located in the [config](config) directory.

## Git

Data for the repos are located in [testdata/git](testdata/git).
The first level of directories is the name of the repo,
and the contents of the directory is the contents of the repo.
Each repo will have a `main` default branch, get one commit, and have that commit tagged with `v1.0.0`.

Available via HTTP:
 - SSH
   - The `/work/git` directory houses all the repos.
   - Example (assuming ssh on port 2222): `ssh://root@127.0.0.1:2222/work/git/repo-readme.git`
 - HTTP
   - `/git-noauth` -- No user authentication.
     - Example (assuming http on port 8080): `http://127.0.0.1:8080/git-noauth/repo-readme.git`
   - `/git-auth` -- User authentication. User: `root`, Passowrd: `password123`.
     - Example (assuming http on port 8080): `http://127.0.0.1:8080/git-auth/repo-readme.git`
