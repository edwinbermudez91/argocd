# 🔒 Política de Seguridad

Este repositorio contiene **material educativo y laboratorios locales** para practicar con Kind y el ecosistema Argo (`CAPA`).

## Uso seguro en laboratorio

- Usa únicamente clústeres desechables (`argocd-lab`) y datos ficticios.
- No subas archivos `.kubeconfig*`, tokens, contraseñas ni claves privadas (están protegidos por `.gitignore`).
- No expongas la interfaz de Argo CD ni webhooks de prueba a Internet sin autenticación y TLS.

## Cómo reportar una vulnerabilidad

Si detectas una vulnerabilidad, un secreto expuesto o un riesgo de seguridad en los scripts o manifiestos de este repositorio, por favor:

1. **No abras un Issue público** con los detalles sensibles.
2. Repórtalo mediante [GitHub Security Advisories](https://github.com/edwinbermudez91/argocd/security/advisories/new) (o contacto privado con el mantenedor `@edwinbermudez91`).
