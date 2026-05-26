#!/bin/bash
# Script de comprovacio dels serveis de Docker


echo "=== Comprovació de serveis ==="
echo "Data: $(date)"
echo ""

# Comprovar API
echo -n "API (http://localhost:5000/vehicles): "
if curl -s --max-time 5 http://localhost:5000/vehicles > /dev/null; then
    echo "Ok"
else
    echo "Error"
fi

# Comprovar web
echo -n "Web (http://localhost:8080): "
if curl -s --max-time 5 http://localhost:8080 > /dev/null; then
    echo "Ok"
else
    echo "Error"
fi

# Comprovar base de dades
echo -n "Base de dades (MariaDB): "
if docker exec db mysqladmin ping -uroot -pexample --silent 2>/dev/null; then
    echo "Ok"
else
    echo "Error"
fi

# Estat dels contenidors
echo ""
echo "=== Estat dels contenidors ==="
docker ps --format "table {{.Names}}\t{{.Status}}\t{{.Ports}}"
