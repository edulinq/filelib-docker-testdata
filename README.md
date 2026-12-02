# FileLib Docker Testdata

This is a Docker image containing test data for EduLinq FileLib components.
This image is for testing only and should never be used in a non-testing environment.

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
