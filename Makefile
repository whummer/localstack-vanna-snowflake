VENV_BIN = python3 -m venv
VENV_DIR ?= .venv
VENV_ACTIVATE = $(VENV_DIR)/bin/activate
VENV_RUN = . $(VENV_ACTIVATE)

venv: $(VENV_ACTIVATE)

$(VENV_ACTIVATE):
	test -d $(VENV_DIR) || $(VENV_BIN) $(VENV_DIR)
	$(VENV_RUN); pip install --upgrade pip setuptools wheel plux setuptools_scm
	touch $(VENV_DIR)/bin/activate

install: venv
	$(VENV_RUN); pip install 'vanna[chromadb,ollama,snowflake]'

run: venv
	$(VENV_RUN); python demo/main.py

.PHONY: clean venv install run
