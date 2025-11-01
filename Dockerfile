# ---- build ----
FROM mcr.microsoft.com/dotnet/sdk:8.0 AS build
WORKDIR /src
COPY ./src/Hello.Api ./Hello.Api
WORKDIR /src/Hello.Api
RUN dotnet publish -c Release -o /out

# ---- run ----
FROM mcr.microsoft.com/dotnet/aspnet:8.0
WORKDIR /app
COPY --from=build /out ./
# Render injecte PORT. On écoute dessus (HTTP interne, TLS géré par Render).
ENV ASPNETCORE_URLS=http://0.0.0.0:${PORT}
CMD ["dotnet", "Hello.Api.dll"]