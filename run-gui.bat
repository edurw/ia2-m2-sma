@echo off
 
:: Se mvn ou java nao forem encontrados no PATH, defina os caminhos abaixo:
set JAVA_HOME=
set MAVEN_HOME=
 
if defined JAVA_HOME  set PATH=%JAVA_HOME%\bin;%PATH%
if defined MAVEN_HOME set PATH=%MAVEN_HOME%\bin;%PATH%
 
where java >nul 2>&1 || (
    echo [ERRO] Java nao encontrado.
    echo Defina JAVA_HOME neste .bat, ex: set JAVA_HOME=C:\Program Files\Java\jdk-21
    goto :END
)
 
where mvn >nul 2>&1 || (
    echo [ERRO] Maven nao encontrado.
    echo Defina MAVEN_HOME neste .bat, ex: set MAVEN_HOME=C:\tools\maven\apache-maven-3.9
    goto :END
)
 
cd /d "%~dp0"
 
echo Compilando...
call mvn -f pom.xml compile || goto :END
 
echo Iniciando SMA Generator Rental GUI...
call mvn -f pom.xml exec:java -Dexec.mainClass=br.univali.cc.ia2.m2.sma.gui.TrafficControlApp
 
:END
pause
 
