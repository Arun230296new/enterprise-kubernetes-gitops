{{- define "mysql.fullname" -}}
{{- printf "%s" (default .Chart.Name .Values.fullnameOverride) | trunc 63 | trimSuffix "-" -}}
{{- end -}}
