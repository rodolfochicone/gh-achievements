# gh-achievements

[![Sponsors](https://img.shields.io/github/sponsors/rodolfochicone?label=Sponsors&color=ea4aaa&logo=githubsponsors&logoColor=white)](https://github.com/sponsors/rodolfochicone)

Descobre quais GitHub Achievements você já conquistou e o que falta para os próximos.

A API do GitHub não expõe os achievements de um perfil. O que ela expõe são os
números por trás deles — PRs mergeados, estrelas nos repos. Este script calcula o
que dá para calcular e, para o resto, imprime o critério exato de desbloqueio.

## Uso

Requer o [`gh`](https://cli.github.com) autenticado.

```sh
./gh-achievements            # usa a conta autenticada
./gh-achievements torvalds   # ou qualquer usuário
```

```
Achievements de rodolfochicone

Calculados pela API:
  Pull Shark           x1  faltam 2 para o x2
  Starstruck           nao conquistado  (0 de 16)

Confira manualmente em github.com/rodolfochicone?tab=achievements:
  YOLO                 mergear um pull request sem nenhum review
  Quickdraw            fechar uma issue ou PR em ate 5 minutos apos abrir
  Pair Extraordinaire  commit com Co-authored-by mergeado via PR
  Galaxy Brain         2 respostas aceitas em GitHub Discussions
  Public Sponsor       patrocinar alguem via GitHub Sponsors
```

## Tiers

| Achievement | Critério | Níveis |
|---|---|---|
| Pull Shark | pull requests mergeados | 2 / 16 / 128 / 1024 |
| Starstruck | estrelas no maior repo próprio | 16 / 128 / 512 / 4096 |

Forks não contam: nem para as estrelas, nem para as contribuições.

## Testes

```sh
./test.sh
```
