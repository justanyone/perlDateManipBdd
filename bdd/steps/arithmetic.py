"""Steps for date and interval arithmetic.

A scenario records an ordered action list. The list runs in one adapter process
when a Then step first asks for a result. Expected values come from features.
"""
import pytest
from pytest_bdd import given, parsers, step, then, when

from support import adapter

FAMILY = "arithmetic"


class State:
    def __init__(self, family):
        self.family = family
        self.config = {}
        self.holidays = []
        self.actions = []
        self.named = {}
        self.cache = None
        self.current = None

    def act(self, action, name=None):
        self.actions.append(action)
        self.cache = None
        index = len(self.actions) - 1
        self.current = index
        if name is not None:
            self.named[name] = index
        return index

    def results(self):
        if self.cache is None:
            reply, = adapter.run(self.family, [{
                "op": self.family + ".session", "config": self.config,
                "holidays": self.holidays, "actions": self.actions}])
            assert reply["completed"], reply
            self.cache = reply["value"]
        return self.cache

    def of(self, name=None):
        """The latest result for a named value, or for the latest action."""
        index = self.current if name is None else self.named[name]
        return self.results()[index]

    def done(self, name=None):
        result = self.of(name)
        assert not result.get("failed"), result
        return result


@pytest.fixture
def state():
    return State(FAMILY)


def unquote(text):
    """Cells that need outer spaces are written between double quotes."""
    if len(text) >= 2 and text[0] == text[-1] == '"':
        return text[1:-1]
    return text


def rows(datatable):
    return [[unquote(cell) for cell in row] for row in datatable[1:]]


def scalar(token):
    return int(token) if token.lstrip("-").isdigit() else token


def options(text):
    """'business,1' is positional; 'type=estimated,nonorm=1' is one record."""
    if text in ("", "omitted"):
        return []
    tokens = text.split(",")
    if "=" in tokens[0]:
        return [{k: scalar(v) for k, v in (t.split("=") for t in tokens)}]
    return [None if t == "null" else "" if t == "empty" else scalar(t)
            for t in tokens]


def tail(text):
    words = {"subtract": 1, "add": 0, "inverse": 2}
    return [words.get(t, t) for t in options(text)]


# --- configuration

@given("the configuration:")
def configuration(state, datatable):
    state.config.update({k: v for k, v in datatable[1:]})


@step(parsers.parse('the setting "{key}" is "{value}"'))
def setting(state, key, value):
    state.config[key] = value


@step(parsers.parse('the holiday "{date}" is named "{name}"'))
def holiday(state, date, name):
    state.holidays.append([date, name])


# --- values

@step(parsers.re(r'date "(?P<name>\w+)" is parsed from "(?P<text>[^"]*)"'))
def parse_date(state, name, text):
    state.act({"do": "date", "name": name, "text": text}, name)


@step(parsers.re(r'interval "(?P<name>\w+)" is parsed from "(?P<text>[^"]*)"'))
def parse_interval(state, name, text):
    state.act({"do": "interval", "name": name, "text": text}, name)


@step(parsers.re(r'interval "(?P<name>\w+)" is parsed from "(?P<text>[^"]*)"'
                 r' with options "(?P<opts>[^"]*)"'))
def parse_interval_options(state, name, text, opts):
    state.act({"do": "interval", "name": name, "text": text,
               "args": options(opts)}, name)


@step(parsers.re(r'interval "(?P<name>\w+)" is created empty'))
def create_interval(state, name):
    state.act({"do": "interval", "name": name}, name)


@step(parsers.re(r'"(?P<name>\w+)" is (?P<outcome>accepted|rejected)'))
def accepted(state, name, outcome):
    assert state.done(name)["ok"] is (outcome == "accepted"), state.of(name)


@step(parsers.re(r'the status of "(?P<name>\w+)" is (?P<status>\d+)'))
def status_is(state, name, status):
    assert state.done(name)["status"] == int(status)


@then(parsers.re(r'the fields of "(?P<name>\w+)" are "(?P<fields>[^"]*)"'))
def fields_are(state, name, fields):
    assert state.done(name)["fields"] == fields


@then(parsers.re(r'the text of "(?P<name>\w+)" is "(?P<text>[^"]*)"'))
def text_is(state, name, text):
    assert state.done(name)["value"] == text


@then(parsers.re(r'"(?P<name>\w+)" has no value'))
def no_value(state, name):
    result = state.done(name)
    assert result["value"] == ""
    assert result.get("fields", "") == ""


@then(parsers.re(r'"(?P<name>\w+)" has type "(?P<kind>\w+)" and mode "(?P<mode>\w+)"'))
def type_and_mode(state, name, kind, mode):
    result = state.done(name)
    assert (result["type"], result["mode"]) == (kind, mode)


@then(parsers.re(r'"(?P<name>\w+)" has type "(?P<kind>\w+)"'))
def has_type(state, name, kind):
    assert state.done(name)["type"] == kind


@then(parsers.re(r'"(?P<name>\w+)" answers the type queries:'))
def type_queries(state, name, datatable):
    seen = state.done(name)["is"]
    assert {k: "yes" if seen[k] else "no" for k, _ in datatable[1:]} == \
        dict(datatable[1:])


@then(parsers.re(r'"(?P<name>\w+)" retains the input "(?P<text>[^"]*)"'))
def retains(state, name, text):
    assert state.done(name)["input"] == text


@when(parsers.re(r'"(?P<name>\w+)" is read back'))
def read_back(state, name):
    state.act({"do": "read_value", "name": name}, name)


@then(parsers.re(r'the field record of "(?P<name>\w+)" has (?P<count>\d+) entries'))
def record_size(state, name, count):
    assert state.done(name)["count"] == int(count)


@step(parsers.re(r'interval "(?P<name>\w+)" is constructed from "(?P<text>[^"]*)"'))
def construct(state, name, text):
    state.act({"do": "construct", "name": name, "args": [text]}, name)


@step(parsers.re(r'interval "(?P<name>\w+)" is constructed from "(?P<text>[^"]*)"'
                 r' with options "(?P<opts>[^"]*)"'))
def construct_with(state, name, text, opts):
    state.act({"do": "construct", "name": name,
               "args": [text] + options(opts)}, name)


@step(parsers.re(r'the setting "(?P<key>[^"]*)" of "(?P<name>\w+)" is changed to '
                 r'"(?P<value>[^"]*)"'))
def reconfigure(state, key, name, value):
    state.act({"do": "reconfigure", "name": name, "args": [key, value]}, name)


# --- change, convert, compare

def change(state, name, args):
    state.act({"do": "set", "name": name, "args": args}, name)


def field_value(text):
    if ":" in text:
        return [scalar(t) for t in text.split(":")]
    try:
        return scalar(text) if "." not in text else float(text)
    except ValueError:
        return text


@when(parsers.re(r'"(?P<name>\w+)" is changed by the record:'))
def change_record(state, name, datatable):
    record = {}
    for key, value in datatable[1:]:
        if value.startswith("list "):
            record[key] = [scalar(value[5:])]
        else:
            record[key] = field_value(value)
    change(state, name, [record])


@when(parsers.re(r'"(?P<name>\w+)" is changed by setting "(?P<field>\w+)" to '
                 r'"(?P<value>[^"]*)"'))
def change_one(state, name, field, value):
    change(state, name, [field, field_value(value)])


@when(parsers.re(r'"(?P<name>\w+)" is changed by setting "(?P<field>\w+)" to '
                 r'"(?P<value>[^"]*)" (?P<norm>with|without) normalization'))
def change_one_normalized(state, name, field, value, norm):
    change(state, name, [field, field_value(value), int(norm == "without")])


@when(parsers.re(r'"(?P<name>\w+)" is converted to type "(?P<kind>\w+)"'))
def convert(state, name, kind):
    state.act({"do": "convert", "name": name, "to": kind}, name)


@step(parsers.re(r'"(?P<left>\w+)" is compared with "(?P<right>\w+)"'))
def compare(state, left, right):
    state.act({"do": "compare", "left": left, "right": right})


@when(parsers.re(r'"(?P<left>\w+)" is compared with the plain text "(?P<right>[^"]*)"'))
def compare_text(state, left, right):
    state.act({"do": "compare", "left": left, "right": right, "raw_right": True})


@then(parsers.re(r"the comparison result is (?P<result>-?\d+)"))
def comparison(state, result):
    assert state.done()["result"] == int(result)


@then("there is no comparison result")
def no_comparison(state):
    assert state.done()["result"] is None


# --- rendering

def render(state, name, patterns):
    state.act({"do": "render", "name": name, "patterns": patterns})
    return state.done()


@then(parsers.re(r'"(?P<name>\w+)" renders as:'))
def renders_table(state, name, datatable):
    table = rows(datatable)
    result = render(state, name, [p for p, _ in table])
    assert result["list"] == [v for _, v in table]


@then(parsers.re(r'"(?P<name>\w+)" renders "(?P<pattern>[^"]*)" as "(?P<text>.*)"'))
def renders_one(state, name, pattern, text):
    assert render(state, name, [pattern])["list"] == [unquote(text)]


@then(parsers.re(r'"(?P<name>\w+)" renders nothing for "(?P<pattern>[^"]*)"'))
def renders_nothing(state, name, pattern):
    assert render(state, name, [pattern])["list"] == [None]


# --- calculation

@when(parsers.re(r'"(?P<out>\w+)" is calculated from "(?P<left>\w+)" and "(?P<right>\w+)"'))
def calculate(state, out, left, right):
    state.act({"do": "calculate", "left": left, "right": right, "name": out}, out)


@when(parsers.re(r'"(?P<out>\w+)" is calculated from "(?P<left>\w+)" and '
                 r'"(?P<right>\w+)" using "(?P<args>[^"]*)"'))
def calculate_using(state, out, left, right, args):
    state.act({"do": "calculate", "left": left, "right": right, "name": out,
               "args": tail(args)}, out)


@when(parsers.re(r'"(?P<out>\w+)" is calculated from "(?P<left>\w+)" and the plain '
                 r'text "(?P<right>[^"]*)"'))
def calculate_text(state, out, left, right):
    state.act({"do": "calculate", "left": left, "right": right, "name": out,
               "raw_right": True}, out)


@then(parsers.re(r'"(?P<name>\w+)" is (?:a|an) (?P<kind>date|interval)'))
def kind_is(state, name, kind):
    assert state.done(name)["kind"] == kind


@then(parsers.re(r'there is no result "(?P<name>\w+)"'))
def no_result(state, name):
    assert state.done(name)["kind"] == "none"


@then(parsers.re(r'the calculation of "(?P<name>\w+)" does not complete'))
def not_completed(state, name):
    assert state.of(name).get("failed"), state.of(name)


# --- civil field operations

@when(parsers.re(r'civil "(?P<function>[a-z ]+)" is applied to "(?P<a>[^"]*)" and '
                 r'"(?P<b>[^"]*)"'))
def civil(state, function, a, b):
    state.act({"do": "civil", "function": function, "operands": [a, b]})


@when(parsers.re(r'civil "(?P<function>[a-z ]+)" is applied to "(?P<a>[^"]*)" and '
                 r'"(?P<b>[^"]*)" with subtraction "(?P<subtract>yes|no)"'))
def civil_subtract(state, function, a, b, subtract):
    state.act({"do": "civil", "function": function, "operands": [a, b],
               "subtract": subtract})


@then(parsers.re(r'the civil result is "(?P<value>[^"]*)"'))
def civil_result(state, value):
    assert state.done()["value"] == value


# --- business days

@when(parsers.re(r'"(?P<name>\w+)" is asked whether it is a business day '
                 r'(?P<how>checking|ignoring) the time'))
def business_check(state, name, how):
    state.act({"do": "business_check", "name": name,
               "check_time": how == "checking"})


@then(parsers.re(r"the answer is (?P<answer>yes|no|absent)"))
def answer(state, answer):
    assert state.done()["answer"] == (None if answer == "absent" else answer)


def move(state, name, way, args):
    state.act({"do": "business_move", "name": name, "way": way, "args": args},
              name)


@when(parsers.re(r'"(?P<name>\w+)" moves to the (?P<way>next|previous) business day '
                 r'by (?P<count>\d+) (?P<how>checking|ignoring) the time'))
def move_by(state, name, way, count, how):
    move(state, name, way, [int(count), int(how == "checking")])


@when(parsers.re(r'"(?P<name>\w+)" moves to the nearest business day'))
def move_nearest(state, name):
    move(state, name, "nearest", [])


@when(parsers.re(r'"(?P<name>\w+)" moves to the nearest business day preferring '
                 r'(?P<side>earlier|later)'))
def move_nearest_side(state, name, side):
    move(state, name, "nearest", [int(side == "later")])


@then("the operation returns no value")
def returns_nothing(state):
    assert state.done()["returned"] == 0


# --- compatibility routes

def function(state, profile, name, args, **more):
    state.act(dict({"do": "function", "profile": profile, "function": name,
                    "args": args}, **more))


@when(parsers.re(r'the (?P<profile>current|legacy) profile calculates "(?P<a>[^"]*)" '
                 r'and "(?P<b>[^"]*)"'))
def compat_calculate(state, profile, a, b):
    function(state, profile, "calculate", [a, b])


@when(parsers.re(r'the (?P<profile>current|legacy) profile calculates "(?P<a>[^"]*)" '
                 r'and "(?P<b>[^"]*)" using "(?P<args>[^"]*)"'))
def compat_calculate_using(state, profile, a, b, args):
    function(state, profile, "calculate", [a, b] + options(args))


@when(parsers.re(r'the (?P<profile>current|legacy) profile calculates "(?P<a>[^"]*)" '
                 r'and "(?P<b>[^"]*)" using "(?P<args>[^"]*)" and reports a status'))
def compat_calculate_status(state, profile, a, b, args):
    function(state, profile, "calculate", [a, b] + options(args),
             want_status=True)


@then(parsers.re(r'the function value is "(?P<value>[^"]*)"'))
def function_value(state, value):
    assert (state.done()["value"] or "") == value


@then(parsers.re(r'the reported status is "(?P<status>[^"]*)"'))
def reported_status(state, status):
    assert state.done()["status"] == status


@when(parsers.re(r'the (?P<profile>current|legacy) profile reads interval text '
                 r'"(?P<text>[^"]*)"'))
def compat_parse(state, profile, text):
    function(state, profile, "parse interval", [text])


@when(parsers.re(r'the (?P<profile>current|legacy) profile reads interval text '
                 r'"(?P<text>[^"]*)" converted to "(?P<kind>\w*)"'))
def compat_parse_to(state, profile, text, kind):
    function(state, profile, "parse interval", [text, kind])


@when(parsers.re(r'the (?P<profile>current|legacy) profile reads interval text '
                 r'"(?P<text>[^"]*)" given as a (?P<carrier>word list|text reference)'))
def compat_parse_carrier(state, profile, text, carrier):
    function(state, profile, "parse interval", [text], carrier=carrier)


@then(parsers.re(r'the unused words are "(?P<words>[^"]*)"'))
def unused_words(state, words):
    assert state.done()["rest"] == words


@when(parsers.re(r'the (?P<profile>current|legacy) profile formats interval '
                 r'"(?P<text>[^"]*)" using "(?P<args>[^"]*)" with patterns:'))
def compat_format(state, profile, text, args, datatable):
    function(state, profile, "format interval",
             [text] + options(args) + [r[0] for r in rows(datatable)])


@then("the rendered texts are:")
def rendered_texts(state, datatable):
    assert state.done()["list"] == [r[0] for r in rows(datatable)]


@then("there are no rendered texts")
def no_rendered_texts(state):
    assert state.done()["list"] == []


@then(parsers.re(r'the joined text is "(?P<text>[^"]*)"'))
def joined_text(state, text):
    assert state.done()["scalar"] == unquote(text)
