import { createMiddleware } from 'hono/factory'
import { createClient } from '@supabase/supabase-js'
import { HTTPException } from 'hono/http-exception'
import type { AppEnv } from '../types.js'

const supabaseUrl = process.env.SUPABASE_URL
const anonKey = process.env.SUPABASE_ANON_KEY

const anonClient = (supabaseUrl && anonKey) 
  ? createClient(supabaseUrl, anonKey, {
      auth: { autoRefreshToken: false, persistSession: false },
    })
  : null

export const authMiddleware = createMiddleware<AppEnv>(async (c, next) => {
  // BYPASS: Always treat as authenticated with a dummy user
  c.set('userId', '00000000-0000-0000-0000-000000000000')
  c.set('userEmail', 'test@example.com')
  await next()
})
