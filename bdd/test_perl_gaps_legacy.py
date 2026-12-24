"""Perl carriers: traces, zone discovery and platform defaults of the legacy engine."""
from pytest_bdd import scenarios

from steps.perl_gaps_legacy import *  # noqa: F401,F403

scenarios("../perl_features/gaps-legacy")
