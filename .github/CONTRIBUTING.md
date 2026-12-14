# CONTRIBUTING #

### Bugs?

* Submit an issue on the [Issues page](https://github.com/ropensci/charlatan/issues)

### Choose a task
Look in the [Contributing to charlatan](https://github.com/ropensci/charlatan/blob/master/vignettes/contributing.Rmd) vignette for details if you're adding a new provider or locale.
Find one of the open issues labelled with #helpwanted or any other if you want.

### Code contributions

charlatan uses two branches:

* `devel` is where development happens. **Open all pull requests against `devel`.**
* `master` holds the latest CRAN release. `devel` is merged into `master` for each CRAN release, so please don't open pull requests against `master`.

Check out the [Contributing to charlatan](https://github.com/ropensci/charlatan/blob/master/vignettes/contributing.Rmd) vignette for details if you're adding a new provider or locale.

* please first open an issue if you want to add something, we can discuss the way forward from there.
* Fork this repo to your Github account
* Clone your version on your account down to your machine from your account, e.g,. `git clone https://github.com/<yourgithubusername>/charlatan.git`
* Make sure to track progress upstream (i.e., on our version of `charlatan` at `ropensci/charlatan`) by doing `git remote add upstream https://github.com/ropensci/charlatan.git`. Before making changes make sure to pull changes in from upstream by doing either `git fetch upstream` then merge later or `git pull upstream` to fetch and merge in one step
* Create a new branch from `devel` for your change, e.g. `git checkout -b fix/short_topic upstream/devel`
* Make your changes, with tests, and add a bullet to NEWS.md
* Push up to your account
* Submit a pull request to the `devel` branch of `ropensci/charlatan`

### Community

Also, check out our [discussion forum](https://discuss.ropensci.org)
