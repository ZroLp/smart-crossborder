/** @type {import('next').NextConfig} */
const nextConfig = {
  reactStrictMode: true,
  // PGlite ships WASM/data assets next to its package. Keep it external so the
  // development fallback (no DATABASE_URL) can load them from node_modules
  // instead of Next's vendor-chunks directory.
  experimental: {
    serverComponentsExternalPackages: ['@electric-sql/pglite'],
  },
};

module.exports = nextConfig;
