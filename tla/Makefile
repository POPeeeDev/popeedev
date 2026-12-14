# TLC runs.  TLA_TOOLS points at tla2tools.jar; override it if yours is elsewhere.
TLA_TOOLS ?= $(firstword $(wildcard $(HOME)/tla2tools.jar /usr/local/lib/tla2tools.jar /opt/homebrew/opt/tla+/libexec/tla2tools.jar ./tla2tools.jar))
TLC = java -XX:+UseParallelGC -cp "$(TLA_TOOLS)" tlc2.TLC -nowarning

.PHONY: check witness exfalso all
all: check witness exfalso

# The specification: every invariant and property must hold.
check:
	$(TLC) -config Deixis.cfg Deixis.tla

# A live contradiction is reachable: this run must END IN A VIOLATION of
# NoClash, and its trace is the witness.
witness:
	-$(TLC) -config Clash.cfg Deixis.tla

# With ex falso switched on, Grounded fails: this run must also END IN A
# VIOLATION, which is the point.
exfalso:
	-$(TLC) -config ExFalso.cfg Deixis.tla
