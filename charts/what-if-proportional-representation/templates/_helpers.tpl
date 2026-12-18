{{/*
Expand the name of the chart.
*/}}
{{- define "what-if-proportional-representation.name" -}}
{{- default .Chart.Name .Values.nameOverride | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Create a default fully qualified app name.
We truncate at 63 chars because some Kubernetes name fields are limited to this (by the DNS naming spec).
If release name contains chart name it will be used as a full name.
*/}}
{{- define "what-if-proportional-representation.fullname" -}}
{{- if .Values.fullnameOverride }}
{{- .Values.fullnameOverride | trunc 63 | trimSuffix "-" }}
{{- else }}
{{- $name := default .Chart.Name .Values.nameOverride }}
{{- if contains $name .Release.Name }}
{{- .Release.Name | trunc 63 | trimSuffix "-" }}
{{- else }}
{{- printf "%s-%s" .Release.Name $name | trunc 63 | trimSuffix "-" }}
{{- end }}
{{- end }}
{{- end }}

{{/*
Create chart name and version as used by the chart label.
*/}}
{{- define "what-if-proportional-representation.chart" -}}
{{- printf "%s-%s" .Chart.Name .Chart.Version | replace "+" "_" | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Common labels
*/}}
{{- define "what-if-proportional-representation.labels" -}}
helm.sh/chart: {{ include "what-if-proportional-representation.chart" . }}
{{ include "what-if-proportional-representation.selectorLabels" . }}
{{ include "what-if-proportional-representation.partOfLabel" . }}
{{- if .Chart.AppVersion }}
app.kubernetes.io/version: {{ .Chart.AppVersion | quote }}
{{- end }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- end }}

{{/*
Selector labels
*/}}
{{- define "what-if-proportional-representation.selectorLabels" -}}
app.kubernetes.io/name: {{ include "what-if-proportional-representation.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end }}

{{/*
The app this belongs to, for coven's alerts (see docs/deploying-apps.md in omelette-gay/coven). Not a selector label, as
a Deployment's selector can't change
*/}}
{{- define "what-if-proportional-representation.partOf" -}}
what-if-proportional-representation
{{- end }}

{{- define "what-if-proportional-representation.partOfLabel" -}}
app.kubernetes.io/part-of: {{ include "what-if-proportional-representation.partOf" . }}
{{- end }}
