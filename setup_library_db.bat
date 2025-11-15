@echo off
echo Setting up Library Management System Database...
echo.

echo Creating database schema...
sqlcmd -S localhost -E -i "schema.sql"
if %errorlevel% neq 0 (
    echo Error creating schema!
    pause
    exit /b %errorlevel%
)

echo.
echo Populating database with sample data...
sqlcmd -S localhost -E -i "data.sql"
if %errorlevel% neq 0 (
    echo Error populating data!
    pause
    exit /b %errorlevel%
)

echo.
echo Creating stored procedures...
sqlcmd -S localhost -E -i "procedures.sql"
if %errorlevel% neq 0 (
    echo Error creating stored procedures!
    pause
    exit /b %errorlevel%
)

echo.
echo Library Management System Database setup complete!
echo.
echo You can now run queries from queries.sql
echo.
pause