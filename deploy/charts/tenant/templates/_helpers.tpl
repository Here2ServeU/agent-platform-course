{{- define "tenant.namespace" -}}
{{- required "tenant.name is required" .Values.tenant.name | printf "tenant-%s" -}}
{{- end -}}

{{- define "tenant.labels" -}}
app.kubernetes.io/managed-by: {{ .Release.Service }}
app.kubernetes.io/part-of: agent-platform
platform.course/tenant: {{ .Values.tenant.name }}
platform.course/tier: {{ .Values.tenant.tier }}
{{- end -}}
