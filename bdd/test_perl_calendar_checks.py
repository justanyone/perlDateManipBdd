from pytest_bdd import scenarios

from steps.perl_calendar_checks import *  # noqa: F401,F403

scenarios("../perl_features/calendar-checks")
