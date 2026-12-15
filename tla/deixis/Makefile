# TLC runs.  Override JAVA or TLA_TOOLS if java is not on PATH or the jar is
# somewhere else.  The JDK fallback is there because a non-login shell, or a
# sandboxed one, can get macOS's /usr/bin/java stub, which answers "Unable to
# locate a Java Runtime" even where the user's own terminal finds a JDK.
JAVA ?= $(firstword $(shell command -v java) $(wildcard /Library/Java/JavaVirtualMachines/*/Contents/Home/bin/java) java)
TLA_TOOLS ?= $(firstword $(wildcard $(HOME)/tla2tools.jar /usr/local/lib/tla2tools.jar /opt/homebrew/opt/tla+/libexec/tla2tools.jar ./tla2tools.jar))
TLC = "$(JAVA)" -XX:+UseParallelGC -cp "$(TLA_TOOLS)" tlc2.TLC -nowarning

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
