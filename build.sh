#!/bin/bash

# Build script for quanttrade project
echo "Building quanttrade project..."

# Build American options module
echo "Building American options module..."
cd pricing/american
make clean
make
if [ $? -eq 0 ]; then
    echo "✓ American options module built successfully"
else
    echo "✗ Failed to build American options module"
    exit 1
fi

# Build European options module
echo "Building European options module..."
cd ../european/fdm
make
if [ $? -eq 0 ]; then
    echo "✓ European options module built successfully"
else
    echo "✗ Failed to build European options module"
    exit 1
fi

echo "Build completed successfully!"
echo ""
echo "Executables created:"
echo "  - American options: pricing/american/american_option_fdm"
echo "  - European options: pricing/european/fdm/main"
echo ""
echo "To run:"
echo "  cd pricing/american && ./american_option_fdm"
echo "  cd pricing/european/fdm && ./main"
