#!/bin/sh
# Create wrapper scripts for MariaDB tools that add --skip-ssl automatically
# Create in /tmp since we have write permission there

mkdir -p /tmp/bin

# Create mysql wrapper
cat > /tmp/bin/mysql <<'EOF'
#!/bin/sh
exec /usr/bin/mariadb --skip-ssl "$@"
EOF
chmod +x /tmp/bin/mysql

# Create mariadb wrapper  
cat > /tmp/bin/mariadb <<'EOF'
#!/bin/sh
exec /usr/bin/mariadb --skip-ssl "$@"
EOF
chmod +x /tmp/bin/mariadb

# Create mariadb-check wrapper
cat > /tmp/bin/mariadb-check <<'EOF'
#!/bin/sh
# Filter out --no-defaults as mariadb-check doesn't support it
args=""
for arg in "$@"; do
    if [ "$arg" != "--no-defaults" ]; then
        args="$args $arg"
    fi
done
exec /usr/bin/mariadb-check --skip-ssl $args
EOF
chmod +x /tmp/bin/mariadb-check

# Create mysqldump wrapper
cat > /tmp/bin/mysqldump <<'EOF'
#!/bin/sh
exec /usr/bin/mariadb-dump --skip-ssl "$@"
EOF
chmod +x /tmp/bin/mysqldump

echo "MariaDB wrappers created in /tmp/bin"
echo "PATH=/tmp/bin:\$PATH" > /tmp/.profile

