import type { Metadata } from 'next'
import Link from 'next/link'
import { SetPasswordForm } from '@/components/admin/set-password-form'

export const metadata: Metadata = { title: 'Set admin password', robots: { index: false, follow: false } }

export default function SetPasswordPage() {
  return (
    <main className="flex min-h-dvh items-center justify-center bg-muted px-4 py-12">
      <div className="flex w-full max-w-sm flex-col gap-6 rounded-2xl border border-border bg-card p-8">
        <div className="flex flex-col gap-1">
          <p className="font-serif text-xl font-semibold">Set your admin password</p>
          <p className="text-sm text-muted-foreground">Choose a password for your Sea Shine admin account.</p>
        </div>
        <SetPasswordForm />
        <Link href="/admin/login" className="text-center text-sm text-muted-foreground hover:text-foreground">
          Back to sign in
        </Link>
      </div>
    </main>
  )
}
