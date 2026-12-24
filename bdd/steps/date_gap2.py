"""Steps for the date-gap2 action scripts (same phrases as gaps-current)."""
import pytest

from steps.gaps_current import *  # noqa: F401,F403  (registers the phrases)
from steps.gaps_current import Script
from support import adapter


class DateGapScript(Script):
    def result(self):
        if len(self.replies) != len(self.actions):
            message = {"op": "script.run", "zone": self.zone, "actions": self.actions}
            (result,) = adapter.run("date-gap2", [message])
            assert result["completed"], result
            self.replies = result["value"]
        return self.replies[-1]


@pytest.fixture
def script():
    return DateGapScript()
