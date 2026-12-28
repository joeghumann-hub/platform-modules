on:
  pull_request:            # when to run
permissions:
  contents: read           # least privilege: it can't change the repo
jobs:
  terraform-format:
    runs-on: ubuntu-latest # a fresh VM, deleted afterwards
    steps:
      - run: terraform fmt -check -recursive -diff
