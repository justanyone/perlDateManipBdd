from pytest_bdd import scenarios

from steps.edge_recurrence import *  # noqa: F401,F403  (registers the steps)

scenarios("edge-recurrence")
