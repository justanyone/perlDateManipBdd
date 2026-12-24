from pytest_bdd import scenarios

from steps.date_comparison import *  # noqa: F401,F403  (registers the steps)

scenarios("date-comparison")
