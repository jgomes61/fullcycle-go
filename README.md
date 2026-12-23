# Full Cycle Rocks!! em Go

[Imagem pública no Docker Hub](https://hub.docker.com/r/jailtongcoop/fullcycle) · `jailtongcoop/fullcycle:latest` · Linux/amd64

## Executar

Com o Docker em execução, use o comando abaixo. Ele baixa a imagem se ela ainda não estiver no computador.

```sh
docker run jailtongcoop/fullcycle
```

A aplicação escreve uma única linha na saída padrão e termina com código zero.

```text
Full Cycle Rocks!!
```

Para atualizar a cópia local e remover o contêiner ao terminar, use os dois comandos abaixo.

```sh
docker pull jailtongcoop/fullcycle:latest
docker run --rm jailtongcoop/fullcycle:latest
```

## Conferir o tamanho

```sh
docker image inspect jailtongcoop/fullcycle:latest --format '{{.Size}}'
```

O valor em bytes deve ficar abaixo de **2.000.000**. O Docker Hub também pode mostrar o tamanho comprimido usado na transferência.

## Construir a partir do código

Na pasta que contém o Dockerfile, use os comandos abaixo.

```sh
docker build -t fullcycle-go:local .
docker run --rm fullcycle-go:local
docker image inspect fullcycle-go:local --format '{{.Size}}'
```

O Dockerfile usa duas etapas. A primeira compila o programa com `CGO_ENABLED=0` para gerar um executável estático. As opções `-s -w` retiram a tabela de símbolos e as informações de depuração. A compilação falha se o executável atingir 2.000.000 de bytes.

A segunda etapa começa com `FROM scratch` e copia apenas o executável para `/fullcycle`. O programa roda como usuário sem privilégios, sem shell, compilador ou gerenciador de pacotes na imagem final.
