# Toplane-Guide

# Toplane Guide – Rico#0332

## O projektu
Databáze pro League of Legends zaměřená na pozici Top Lane.
Projekt je inspirován hráčem Rico#0332 na serveru EUNE.

Databáze obsahuje šampiony, jejich herní buildy a předměty.

## Tabulky
1. champions – seznam šampionů.
2. items – seznam herních předmětů.
3. builds – buildy pro jednotlivé šampiony.
4. build_items – spojovací tabulka buildů a předmětů.

## Vztahy

- champions 1:N builds
- builds M:N items přes spojovací tabulku build_items.

## Primární a cizí klíče

- champions.champion_id – PK
- items.item_id – PK
- builds.build_id – PK
- builds.champion_id – FK
- build_items.build_id – PK, FK
- build_items.item_id – PK, FK

## Použité technologie
- SQLite
- SQL
- Git

## Autor
Ročníkový projekt – 2. ročník RIT
Téma: Toplane Guide – Rico#0332
