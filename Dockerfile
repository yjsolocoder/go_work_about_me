# escape=`
FROM --platform=windows/amd64 golang:1.26.5-windowsservercore-ltsc2022
SHELL ["powershell", "-NoLogo", "-NoProfile", "-Command", "$ErrorActionPreference = 'Stop'; $ProgressPreference = 'SilentlyContinue';"]
ENV CGO_ENABLED=0
ENV GOTOOLCHAIN=local
ENV GOPROXY=https://goproxy.cn|https://proxy.golang.org|direct
ENV GOSUMDB=sum.golang.google.cn

WORKDIR C:\workspace
COPY . .
RUN if (Test-Path -LiteralPath go.mod) { go mod download }
WORKDIR C:\workspace\multicluster\controllers\multicluster\commonarea
RUN if (Test-Path -LiteralPath go.mod) { go mod download }

CMD ["go","test","-json","-vet=off",".","-run","^TestResourceImportReconciler_handleDeleteEvent$","-count=3"]
