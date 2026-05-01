# Deployment Configuration for Vercel

## Frontend Configuration

### Build Settings
- **Framework**: Vite
- **Build Command**: `npm run build`
- **Output Directory**: `dist`
- **Install Command**: `npm install`

### Environment Variables
Copy these to your Vercel Project Settings:

```
VITE_API_URL=https://api.example.com
VITE_SUPABASE_URL=your_supabase_url
VITE_SUPABASE_ANON_KEY=your_supabase_key
```

### Root Directory Setting
Set to: `frontend`

## Deployment Steps

1. **Push your code to GitHub**
   ```bash
   git add .
   git commit -m "Reorganize project structure"
   git push
   ```

2. **Connect to Vercel**
   - Go to https://vercel.com/new
   - Import your GitHub repository
   - Select the root directory as `frontend`
   - Add environment variables from Project Settings

3. **Deploy**
   - Click "Deploy"
   - Wait for build to complete

## Verification

After deployment:
- [ ] Frontend loads correctly
- [ ] API calls work properly
- [ ] Environment variables are set
- [ ] No console errors
