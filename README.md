# hotel

## Project setup
```
npm install
```

### Compiles and hot-reloads for development
```
npm run serve
```

### Compiles and minifies for production
```
npm run build
```

### Deploys
A push to `main` builds the site and copies it to the shared `therapist` Lightsail box, where nginx serves it
(`.github/workflows/deploy.yml`, `infra/nginx.conf`). Images live in `public/assets/imgs`: remove a photo's
location data before you add it (`magick in.jpg -auto-orient -resize '1600x1600>' -strip out.jpg`).

### Lints and fixes files
- Uses `eslint`
-- See `./.eslintrc.js
```
npm run lint
```

### Customize configuration
See [Configuration Reference](https://cli.vuejs.org/config/).

### Documentation
- Built with [vue styleguidist](https://vue-styleguidist.github.io/docs/Documenting.html#)
```
npm run styleguide
```
```
npm run styleguide:build
```
