from pytest_bdd import scenarios

from steps.fixed_offsets import *  # noqa: F401,F403  (registers the steps)

scenarios("fixed-offsets")
