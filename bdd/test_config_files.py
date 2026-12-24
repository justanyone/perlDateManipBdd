from pytest_bdd import scenarios

from steps.config_files import *  # noqa: F401,F403

scenarios("config-files/loading.feature", "config-files/functional-loading.feature")
