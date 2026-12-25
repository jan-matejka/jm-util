Input Validation And Transport Errors
#####################################

gytr-clone rejects a URL that isn't http(s):// or host:path.git shaped::

  $ gytr-clone not-a-valid-url
  gytr-clone: fatal: Invalid url=not-a-valid-url
  [1]

gytr-clone requires the URL path to be exactly org/repo, rejecting a path
with too few::

  $ gytr-clone https://example.com/onlyonesegment
  gytr-clone: fatal: Invalid path=onlyonesegment
  [1]

or too many segments::

  $ gytr-clone https://example.com/a/b/c
  gytr-clone: fatal: Invalid path=a/b/c
  [1]

gytr-clone warns about plain http:// before attempting the clone::

  $ mkdir insecure-dest
  $ gytr-clone http://127.0.0.1:1/myorg/myrepo.git "$PWD/insecure-dest"
  gytr-clone: warning: unsecure transport
  fatal: unable to access 'http://127.0.0.1:1/myorg/myrepo.git/': Failed to connect to 127.0.0.1 port 1 after * ms: Could not connect to server (glob)
  [128]
