# Variáveis, funções, condicionais, regras padrão e variáveis automáticas.
THEME ?= Nightfall
SHELL := /bin/bash

SOURCES := $(wildcard *.ts *.py *.html)
NAMES := $(basename $(SOURCES))
FIRST := $(firstword $(NAMES))

ifneq ($(strip $(SOURCES)),)
$(info Encontradas $(words $(SOURCES)) amostras)
else
$(warning Nenhuma amostra foi encontrada)
endif

.PHONY: all preview list clean
.DEFAULT_GOAL := all

all: preview ## Alvo padrão

preview: ## Exibe as amostras encontradas
	@printf 'Tema: %s\n' '$(THEME)'
	@printf 'Primeira amostra: %s\n' '$(FIRST)'
	@printf '%s\n' $(SOURCES)

list: ## Lista os nomes sem extensão
	@$(foreach name,$(NAMES),echo '$(name)';)

%.stamp: %
	@printf 'Alvo: $@; pré-requisito: $<\n'
	@touch '$@'

clean:
	@echo "Nada para limpar neste exemplo"
