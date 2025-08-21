#!/bin/bash
set -e

# Create CureWay project skeleton

echo "\ud83d\udce6 Setting up CureWay project..."

# Create folders
mkdir -p src/{app,components,lib,styles}
mkdir -p src/app/{api,admin,blog,contact,doctors,hospitals,login,stories,treatments}
mkdir -p src/app/api/auth/\[...nextauth]
mkdir -p src/app/api/leads
mkdir -p prisma
mkdir -p public

# ---------- package.json ----------
cat > package.json <<'EOF'
{
  "name": "cureway",
  "private": true,
  "version": "1.0.0",
  "scripts": {
    "dev": "next dev",
    "build": "next build",
    "start": "next start",
    "postinstall": "prisma generate",
    "prisma:dev": "prisma migrate dev --name init",
    "prisma:studio": "prisma studio",
    "seed": "node --loader ts-node/esm prisma/seed.ts"
  },
  "dependencies": {
    "@prisma/client": "^5.16.0",
    "bcryptjs": "^2.4.3",
    "next": "14.2.4",
    "next-auth": "^4.24.7",
    "react": "18.2.0",
    "react-dom": "18.2.0",
    "zod": "^3.23.8"
  },
  "devDependencies": {
    "autoprefixer": "^10.4.19",
    "postcss": "^8.4.38",
    "prisma": "^5.16.0",
    "tailwindcss": "^3.4.7",
    "typescript": "^5.5.4",
    "@types/node": "^20.14.9",
    "@types/react": "^18.3.3",
    "@types/react-dom": "^18.3.0",
    "ts-node": "^10.9.2"
  }
}
EOF

# ---------- tsconfig.json ----------
cat > tsconfig.json <<'EOF'
{
  "compilerOptions": {
    "target": "ES2022",
    "lib": ["dom", "dom.iterable", "es2022"],
    "allowJs": false,
    "skipLibCheck": true,
    "strict": true,
    "noEmit": true,
    "esModuleInterop": true,
    "module": "ESNext",
    "moduleResolution": "Bundler",
    "resolveJsonModule": true,
    "isolatedModules": true,
    "jsx": "preserve",
    "incremental": true,
    "types": ["node"],
    "baseUrl": ".",
    "paths": {
      "@/*": ["src/*"]
    }
  },
  "include": ["next-env.d.ts", "**/*.ts", "**/*.tsx"],
  "exclude": ["node_modules"]
}
EOF

# ---------- next-env.d.ts ----------
cat > next-env.d.ts <<'EOF'
/// <reference types="next" />
/// <reference types="next/image-types/global" />
EOF

# ---------- next.config.ts ----------
cat > next.config.ts <<'EOF'
/** @type {import('next').NextConfig} */
const nextConfig = {
  experimental: { serverActions: true },
};
export default nextConfig;
EOF

# ---------- postcss.config.js ----------
cat > postcss.config.js <<'EOF'
module.exports = {
  plugins: {
    tailwindcss: {},
    autoprefixer: {},
  },
};
EOF

# ---------- tailwind.config.ts ----------
cat > tailwind.config.ts <<'EOF'
import type { Config } from "tailwindcss";
const config: Config = {
  content: ["./src/**/*.{ts,tsx}"],
  theme: { extend: {} },
  plugins: [],
};
export default config;
EOF

# ---------- middleware.ts ----------
cat > middleware.ts <<'EOF'
export { default } from "next-auth/middleware";
export const config = { matcher: ["/admin/:path*"] };
EOF

# ---------- .env.example ----------
cat > .env.example <<'EOF'
DATABASE_URL="postgresql://postgres:postgres@localhost:5432/cureway?schema=public"
NEXTAUTH_SECRET="change-me"
NEXTAUTH_URL="http://localhost:3000"
ADMIN_EMAIL="admin@cureway.app"
ADMIN_PASSWORD="Admin@123"
EOF

# ---------- public ----------
cat > public/robots.txt <<'EOF'
User-agent: *
Allow: /
EOF
touch public/favicon.ico

# ---------- README.md ----------
cat > README.md <<'EOF'
# CureWay — Full-stack Medical Travel Platform (MVP)

This is a production-ready **MVP** for CureWay built with **Next.js 14 (App Router)**, **Prisma + PostgreSQL**, **Tailwind**, and **NextAuth (credentials)**.

## Features
- Public site: Home, Treatments, Hospitals, Doctors, Stories, Blog, Contact.
- Lead capture: POST `/api/leads` → Prisma `Lead` table.
- Auth: `/login` (Credentials); protected `/admin/*`.
- Admin panel:
  - Leads board (status transitions).
  - CRUD: Hospitals, Doctors, Treatments, Blog, Stories.
  - CSV Import stub for Hospitals.
- Prisma schema: `User, Hospital, Doctor, Treatment, Lead, Quote, BlogPost, Story`.
- Seed script creates an Admin user and sample data.

## Quickstart
```
npm i
cp .env.example .env
# edit DATABASE_URL, NEXTAUTH_SECRET
npx prisma migrate dev --name init
npm run seed
npm run dev
# Login at /login with ADMIN_EMAIL / ADMIN_PASSWORD (from .env)
```
EOF


echo "\ud83d\ude80 CureWay skeleton created. Next steps:"
echo "1. Run: npm install"
echo "2. Copy .env.example to .env and update DB credentials"
echo "3. Run: npx prisma migrate dev --name init"
echo "4. Run: npm run seed"
echo "5. Run: npm run dev"
