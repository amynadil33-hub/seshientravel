'use client'

import { useEffect, useState, type FormEvent } from 'react'
import { useRouter } from 'next/navigation'
import { Field } from '@/components/site/field'
import { Button } from '@/components/ui/button'
import { Input } from '@/components/ui/input'
import { createClient } from '@/lib/supabase/client'

type Status = 'checking' | 'ready' | 'saving' | 'invalid'

export function SetPasswordForm() {
  const router = useRouter()
  const [status, setStatus] = useState<Status>('checking')
  const [error, setError] = useState<string>()

  useEffect(() => {
    let active = true
    const supabase = createClient()

    async function prepareSession() {
      const params = new URLSearchParams(window.location.hash.slice(1))
      const accessToken = params.get('access_token')
      const refreshToken = params.get('refresh_token')
      const hashError = params.get('error_description')

      if (hashError) {
        if (active) {
          setError(hashError.replaceAll('+', ' '))
          setStatus('invalid')
        }
        return
      }

      if (accessToken && refreshToken) {
        const { error: sessionError } = await supabase.auth.setSession({
          access_token: accessToken,
          refresh_token: refreshToken,
        })
        window.history.replaceState(null, '', window.location.pathname)
        if (sessionError) {
          if (active) {
            setError('This password link is invalid or has expired. Please request a new one.')
            setStatus('invalid')
          }
          return
        }
      }

      const { data } = await supabase.auth.getSession()
      if (!active) return
      if (data.session) {
        setStatus('ready')
      } else {
        setError('This password link is invalid or has expired. Please request a new one.')
        setStatus('invalid')
      }
    }

    void prepareSession()
    return () => {
      active = false
    }
  }, [])

  async function submit(event: FormEvent<HTMLFormElement>) {
    event.preventDefault()
    setError(undefined)
    const form = new FormData(event.currentTarget)
    const password = String(form.get('password') ?? '')
    const confirmation = String(form.get('confirmation') ?? '')

    if (password.length < 8) {
      setError('Use at least 8 characters for your password.')
      return
    }
    if (password !== confirmation) {
      setError('The passwords do not match.')
      return
    }

    setStatus('saving')
    const supabase = createClient()
    const { error: updateError } = await supabase.auth.updateUser({ password })
    if (updateError) {
      setError(updateError.message)
      setStatus('ready')
      return
    }

    await supabase.auth.signOut()
    router.replace('/admin/login?password=updated')
    router.refresh()
  }

  if (status === 'checking') {
    return <p className="text-sm text-muted-foreground">Checking your secure link…</p>
  }

  if (status === 'invalid') {
    return (
      <p role="alert" className="text-sm leading-relaxed text-destructive">
        {error}
      </p>
    )
  }

  return (
    <form onSubmit={submit} className="flex flex-col gap-4">
      <Field id="password" label="New password">
        <Input id="password" name="password" type="password" autoComplete="new-password" minLength={8} required />
      </Field>
      <Field id="confirmation" label="Confirm new password">
        <Input id="confirmation" name="confirmation" type="password" autoComplete="new-password" minLength={8} required />
      </Field>
      {error && (
        <p role="alert" className="text-sm text-destructive">
          {error}
        </p>
      )}
      <Button type="submit" disabled={status === 'saving'} className="w-full">
        {status === 'saving' ? 'Saving password…' : 'Save password'}
      </Button>
    </form>
  )
}
