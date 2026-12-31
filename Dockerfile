#==============================================================================
# Copyright (c) 2016-present Allan CORNET (Nelson)
#==============================================================================
# LICENCE_BLOCK_BEGIN
# This program is free software: you can redistribute it and/or modify
# it under the terms of the GNU General Public License as published by
# the Free Software Foundation, either version 2 of the License, or
# (at your option) any later version.
#
# This program is distributed in the hope that it will be useful,
# but WITHOUT ANY WARRANTY; without even the implied warranty of
# MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
# GNU General Public License for more details.
#
# You should have received a copy of the GNU General Public License
# along with this program.  If not, see <http://www.gnu.org/licenses/>.
# LICENCE_BLOCK_END
#==============================================================================

FROM ubuntu:26.04
LABEL maintainer="Allan CORNET nelson.numerical.computation@gmail.com"

ARG NELSON_VERSION=2.0.0
ARG NELSON_VERSION_TAG=6409

# Runtime libraries are declared by the Nelson package and resolved by apt.
# Below: only the extra tools (compiler, Python, ...) it does not depend on.
RUN apt-get update && \
    apt-get upgrade -y && \
    apt-get install -y \
        build-essential \
        ca-certificates \
        cmake \
        hdf5-tools \
        liblapacke \
        libpython3.14 \
        python3 \
        python3-numpy \
        wget && \
    apt-get install -y --no-install-recommends xvfb xauth && \
    NELSON_DEB=nelson-Ubuntu-26.04-x86_64-v${NELSON_VERSION}.${NELSON_VERSION_TAG}.deb && \
    wget https://github.com/nelson-lang/nelson/releases/download/v${NELSON_VERSION}/${NELSON_DEB} && \
    apt-get install -y ./${NELSON_DEB} && \
    rm ${NELSON_DEB} && \
    rm -rf /var/lib/apt/lists/*

RUN useradd -m nelsonuser

USER nelsonuser
WORKDIR /home/nelsonuser

# Register the system Python so that py.* works out of the box.
RUN nelson-cli -e "pyenv('Version', '/usr/bin/python3')"

ENV AUDIODEV=null
ENTRYPOINT ["nelson-cli"]
