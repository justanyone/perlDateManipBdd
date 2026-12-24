"""Shared plumbing for the parsing families: a replayed action session.

Every run sends the whole ordered action list to one fresh process, so a step
can look at any earlier result and no state leaks between batches.
"""
import json

from support import adapter


class Session:
    def __init__(self, family, **config):
        self.family = family
        self.config = dict(config)
        self.actions = []
        self.names = []
        self._records = []

    def add(self, do, name=None, **arguments):
        """Queue an action; ``name`` is its public description for sequences."""
        self.actions.append(dict(arguments, do=do))
        self.names.append(name)
        return len(self.actions) - 1

    def record(self, index):
        if index >= len(self._records):
            (result,) = adapter.run(self.family, [{
                "op": "session", "config": self.config, "actions": self.actions}])
            assert result["completed"], result
            self._records = result["value"]
        return self._records[index]

    def run(self, do, name=None, **arguments):
        record = self.record(self.add(do, name, **arguments))
        assert "exception" not in record, record["exception"]
        return record

    def records(self):
        if self.actions:
            self.record(len(self.actions) - 1)
        return self._records

    def sequence(self):
        return "; ".join(name for name in self.names if name)


def words(text):
    """Comma separated option words; ``none`` means no option."""
    return [] if text == "none" else [w.strip() for w in text.split(",")]


def literal(text):
    """Table cell to text: ``[empty text]`` and ``{TAB}``/``{LF}`` markers."""
    if text == "[empty text]":
        return ""
    return text.replace("{TAB}", "\t").replace("{LF}", "\n")


def quoted(text):
    return json.loads(text)
