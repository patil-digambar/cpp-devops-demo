# =========================
# Builder stage
# =========================
FROM ubuntu:22.04 AS builder

# Prevent interactive prompts during package installs
ENV DEBIAN_FRONTEND=noninteractive

# Install all necessary build tools
# - build-essential: gcc/g++ compiler and basic build tools
# - cmake: build system generator
# - git: to fetch dependencies if needed
# - ca-certificates: for HTTPS support
RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential cmake git ca-certificates \
    && rm -rf /var/lib/apt/lists/*  # Clean package cache to reduce image size

# Set working directory inside container for build process
WORKDIR /build

# Copy the entire project source code into the container
COPY . /build
CMD ["bash", "-c", "./app; sleep infinity"]


# ------------------------
# Build and install C++ project
# ------------------------
# Steps:
# 1. Remove any previous build directory to avoid stale cache issues
# 2. Run CMake to configure the project:
#    -S /build : source directory containing CMakeLists.txt
#    -B /build/build : build directory (separate from source)
#    -DCMAKE_BUILD_TYPE=Release : optimize build for release
# 3. Build the project using all CPU cores (-j$(nproc))
# 4. Install the build outputs to /tmp/out (temporary install dir in container)
RUN rm -rf /build/build \
    && cmake -S /build -B /build/build -DCMAKE_BUILD_TYPE=Release \
    && cmake --build /build/build -- -j$(nproc) \
    && cmake --install /build/build --prefix /tmp/out

# ------------------------
# Build and run Google Tests
# ------------------------
# This assumes your CMakeLists.txt includes test targets
# e.g. enable_testing() and add_test() calls for GTest
RUN cd /build/build && ctest --output-on-failure

# =========================
# Runtime stage
# =========================
# Multi-stage build: create a small final image containing only runtime essentials
FROM ubuntu:22.04

# Copy the compiled app from the builder stage to /usr/local/bin in runtime image
COPY --from=builder /tmp/out/bin/app /usr/local/bin/app

# Set the default command when container runs
ENTRYPOINT ["/usr/local/bin/app"]
