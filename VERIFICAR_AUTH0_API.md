# ✅ LISTA DE VERIFICACIÓN - Configuración de Auth0 API

## 🎯 Objetivo
Configurar correctamente el **API** en Auth0 para que acepte el audience `https://aquaconecta-api`

---

## 📋 PASOS OBLIGATORIOS

### 1️⃣ Crear/Configurar API en Auth0 Dashboard

**URL**: https://manage.auth0.com/dashboard/us/dev-c18xi4y5iccg4xkd/apis

**Pasos**:
1. Click en **"Create API"** (o edita si ya existe)
2. Completa los campos:
   ```
   Name: AquaConecta API
   Identifier: https://aquaconecta-api
   Signing Algorithm: RS256
   ```
   ⚠️ **IMPORTANTE**: El **Identifier** debe ser EXACTAMENTE `https://aquaconecta-api`

3. Click en **"Create"**

### 2️⃣ Configurar Permisos (Scopes)

En la pestaña **"Permissions"** del API, agrega:
```
read:profile       - Leer perfil de usuario
write:profile      - Modificar perfil de usuario
read:devices       - Leer dispositivos
write:devices      - Controlar dispositivos
read:reports       - Leer reportes
write:reports      - Crear reportes
```

### 3️⃣ Autorizar la Aplicación Native

1. Ve a la pestaña **"Machine to Machine Applications"**
2. Busca **"AquaConecta Native"** (tu aplicación)
3. **Activa** el toggle
4. Click en la flecha para expandir
5. Selecciona TODOS los permisos que creaste
6. Click en **"Update"**

### 4️⃣ Configurar la Native Application

**URL**: https://manage.auth0.com/dashboard/us/dev-c18xi4y5iccg4xkd/applications

1. Busca **"AquaConecta Native"**
2. Ve a la pestaña **"Settings"**
3. Verifica:
   ```
   Application Type: Native
   Token Endpoint Authentication Method: None (PKCE)
   Allowed Callback URLs: com.example.mobileiot://login-callback
   Allowed Logout URLs: com.example.mobileiot://login-callback
   ```
4. Ve a la pestaña **"APIs"**
5. Verifica que **"AquaConecta API"** esté en la lista de APIs autorizadas

---

## 🔍 VERIFICACIÓN

### Probar desde Auth0 Dashboard

1. Ve a **APIs > AquaConecta API > Test**
2. Selecciona tu aplicación **"AquaConecta Native"**
3. Click en **"Copy Token"**
4. Ve a https://jwt.io
5. Pega el token
6. Verifica que contenga:
   ```json
   {
     "iss": "https://dev-c18xi4y5iccg4xkd.us.auth0.com/",
     "aud": "https://aquaconecta-api",
     ...
   }
   ```

### Verificar en tu App

Después de hacer login, deberías ver en los logs:
```
✅ Auth0Service: Sign in successful!
   Access Token: eyJhbGciOiJSUzI1NiI...
```

Y NO deberías ver:
```
❌ Service not found: http://10.0.2.2:8080/api/v1
```

---

## 🐛 PROBLEMAS COMUNES

### Error: "Service not found: http://10.0.2.2:8080/api/v1"
**Causa**: No se creó el API en Auth0 o el Identifier es incorrecto
**Solución**: Verifica que el API exista y el Identifier sea exactamente `https://aquaconecta-api`

### Error: "access_denied"
**Causa**: La aplicación no está autorizada para usar el API
**Solución**: Ve a APIs > Machine to Machine Applications y activa tu app

### Error: "403 Forbidden" en el backend
**Causa**: El backend no está validando correctamente el audience
**Solución**: Configura el backend para aceptar audience `https://aquaconecta-api`

---

## 📝 CONFIGURACIÓN DEL BACKEND

### Spring Boot (application.properties)

```properties
# Auth0 Configuration
spring.security.oauth2.resourceserver.jwt.issuer-uri=https://dev-c18xi4y5iccg4xkd.us.auth0.com/
spring.security.oauth2.resourceserver.jwt.audiences=https://aquaconecta-api

# CORS (si es necesario)
cors.allowed-origins=*
cors.allowed-methods=GET,POST,PUT,DELETE,OPTIONS
cors.allowed-headers=*
```

### Java SecurityConfig

```java
@Configuration
@EnableWebSecurity
public class SecurityConfig {

    @Value("${spring.security.oauth2.resourceserver.jwt.issuer-uri}")
    private String issuerUri;

    @Bean
    public SecurityFilterChain filterChain(HttpSecurity http) throws Exception {
        http
            .authorizeHttpRequests(authz -> authz
                .requestMatchers("/api/v1/**").authenticated()
                .anyRequest().permitAll()
            )
            .oauth2ResourceServer(oauth2 -> oauth2
                .jwt(jwt -> jwt
                    .decoder(jwtDecoder())
                )
            );
        return http.build();
    }

    @Bean
    public JwtDecoder jwtDecoder() {
        NimbusJwtDecoder jwtDecoder = JwtDecoders.fromIssuerLocation(issuerUri);
        
        OAuth2TokenValidator<Jwt> audienceValidator = 
            new AudienceValidator("https://aquaconecta-api");
        
        OAuth2TokenValidator<Jwt> withIssuer = 
            JwtValidators.createDefaultWithIssuer(issuerUri);
        
        OAuth2TokenValidator<Jwt> withAudience = 
            new DelegatingOAuth2TokenValidator<>(withIssuer, audienceValidator);
        
        jwtDecoder.setJwtValidator(withAudience);
        
        return jwtDecoder;
    }
}

// AudienceValidator.java
public class AudienceValidator implements OAuth2TokenValidator<Jwt> {
    private final String audience;

    public AudienceValidator(String audience) {
        this.audience = audience;
    }

    @Override
    public OAuth2TokenValidatorResult validate(Jwt jwt) {
        if (jwt.getAudience().contains(audience)) {
            return OAuth2TokenValidatorResult.success();
        }
        return OAuth2TokenValidatorResult.failure(
            new OAuth2Error("invalid_token", "Required audience not found", null)
        );
    }
}
```

---

## ✅ RESUMEN

| Componente | Valor |
|------------|-------|
| **Auth0 Domain** | `dev-c18xi4y5iccg4xkd.us.auth0.com` |
| **Client ID** | `d0hyIT6tlG7jKdMlS3y73X0gGrfqO0Vm` |
| **Redirect URI** | `com.example.mobileiot://login-callback` |
| **API Identifier (Audience)** | `https://aquaconecta-api` |
| **Token Type** | JWT (RS256) |
| **Flow** | Authorization Code + PKCE |

---

## 🚀 PRÓXIMOS PASOS

1. ✅ Crear API en Auth0 Dashboard
2. ✅ Autorizar la aplicación Native
3. ✅ Configurar el backend
4. 🧪 Probar el login desde la app
5. 🧪 Verificar que el backend acepte el token

---

## 📞 SOPORTE

Si después de seguir estos pasos sigues teniendo problemas:

1. Verifica los logs de Auth0:
   - Dashboard > Monitoring > Logs
   
2. Verifica los logs de la app móvil:
   ```bash
   flutter run --verbose
   ```

3. Verifica los logs del backend:
   - Busca errores de JWT validation
   - Verifica el audience del token recibido

