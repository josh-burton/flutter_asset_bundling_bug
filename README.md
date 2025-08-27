This repository demonstrates a bug with Flutter 3.35 bundling assets from a package that is overridden.

App displays an image from 2 packages:

* included_package: declared as a standard pub dependency
* overridden_package: declared as a dependency override

Both packages are able to be resolved, but only the image from included_package is able to be displayed.
