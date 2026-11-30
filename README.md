# Negocios Chile: skill y agente para crecer negocios y capital

Un asistente estratégico de negocios con foco en Chile y proyección internacional.

## Contenido

- **Skill `asistente-supervivencia-negocios`**: asesoría general de negocio. Cubre mercados, validación de productos, finanzas y capital, marketing digital, expansión y supervivencia económica. Se activa con frases como "ayúdame con mi negocio", "quiero emprender" o "plan de negocio".
- **Agente `experto-negocios-digitales`**: subagente para análisis y planes largos. Diseña modelos digitales, estrategias de crecimiento por canal, embudos, métricas (CAC, LTV) y financiamiento. Entrega un informe final con formato fijo.

## Instalación

### Con un comando (recomendado)

Desde la carpeta del repo, instala en el proyecto que indiques:

```bash
./scripts/install.sh /ruta/a/tu/proyecto
```

Para todos tus proyectos, usa `--global` (instala en `~/.claude`). Si ya existen archivos, no los reemplaza salvo que agregues `--force`.

### Para un proyecto específico (manual)

Copia la carpeta `.claude/` dentro de la raíz del proyecto donde usas Claude Code:

```bash
cp -r negocios-chile-skill/.claude /ruta/a/tu/proyecto/
```

### Para todos tus proyectos

```bash
mkdir -p ~/.claude/skills ~/.claude/agents
cp -r .claude/skills/asistente-supervivencia-negocios ~/.claude/skills/
cp .claude/agents/experto-negocios-digitales.md ~/.claude/agents/
```

## Uso

- **Skill:** habla de tu negocio normalmente. Claude la carga cuando el tema coincide.
- **Agente:** pídelo explícitamente, por ejemplo: "usa el experto en negocios digitales para armar un plan de crecimiento de mi tienda online".

## Limitaciones

- No es asesoría legal, tributaria ni de inversión. Para esos temas, valida con un contador o abogado en Chile.
- Las cifras de mercado, tasas e impuestos deben verificarse en fuentes oficiales (INE, Banco Central, SII, CORFO, ProChile), porque cambian con el tiempo.

## Licencia

MIT. Ver [LICENSE](LICENSE).
