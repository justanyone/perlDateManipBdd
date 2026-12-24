from pytest_bdd import scenarios

from steps.configuration import *  # noqa: F401,F403

scenarios("config-files/sections.feature")
