@echo off
title Huff N' Puff Cabinet
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0serve_local.ps1" -Root "%~dp0."
