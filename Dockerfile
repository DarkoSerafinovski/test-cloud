# Prva faza: Koristimo lagani Linux da pripremimo fajlove
FROM alpine:latest AS build
WORKDIR /app
COPY . .

# Druga faza: Produkciono okruženje
FROM nginx:alpine
# Kopiramo fajlove u Nginx folder koji služi za prikazivanje sajta
COPY --from=build /app /usr/share/nginx/html

# Otvaramo port 80 za pristup preko browsera
EXPOSE 80