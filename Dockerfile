
# Build stage
FROM mcr.microsoft.com/dotnet/sdk:10.0 AS build
WORKDIR /src

# Copy project file
COPY ["src/CampusEvents/CampusEvents.csproj", "src/CampusEvents/"]

# Restore dependencies
RUN dotnet restore "src/CampusEvents/CampusEvents.csproj"

# Copy source code
COPY . .

# Publish application
WORKDIR /src/src/CampusEvents
RUN dotnet publish "CampusEvents.csproj" \
    -c Release \
    -o /app/publish \
    /p:UseAppHost=false

# Runtime stage
FROM mcr.microsoft.com/dotnet/aspnet:10.0 AS final
WORKDIR /app

COPY --from=build /app/publish .

ENV ASPNETCORE_URLS=http://+:10000
EXPOSE 10000

ENTRYPOINT ["dotnet", "CampusEvents.dll"]
