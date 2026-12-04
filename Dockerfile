FROM golang:1.18

WORKDIR /usr/src

RUN git clone https://github.com/magefile/mage && \
    cd mage && \
    go run bootstrap.go

RUN mage -version

# MON-1173 (DS-0002) : non-root par defaut. Usage manuel/CI pour builder avec
# mage ; le binaire est deja installe dans $GOPATH/bin, aucun privilege root
# requis a l'execution.
RUN useradd -m -u 1000 mage
USER mage

CMD ["/bin/bash"]
