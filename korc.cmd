@echo off
rem KOR compiler launcher (run from the project folder).
rem Usage: korc build file.kor
rem        korc compile file.kor
rem        korc run file.kor
"%~dp0target\release\korc.exe" %*
