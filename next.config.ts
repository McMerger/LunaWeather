// next.js config - optimized for both local and Docker deployment
import type { NextConfig } from 'next';

const nextConfig: NextConfig = {
  // Enable standalone output for optimized Docker images
  output: 'standalone',

  // Image configuration
  images: {
    remotePatterns: [
      { protocol: 'https', hostname: 'placehold.co', port: '', pathname: '/**' },
      { protocol: 'https', hostname: 'images.unsplash.com', port: '', pathname: '/**' },
      { protocol: 'https', hostname: 'picsum.photos', port: '', pathname: '/**' }
    ]
  },

  // API rewrites for backend communication
  async rewrites() {
    const apiUrl = process.env.NEXT_PUBLIC_API_URL || 'http://localhost:8080';
    return [
      {
        source: '/api/:path*',
        destination: `${apiUrl}/:path*`
      }
    ];
  }
};

export default nextConfig;

