import 'server-only'
import nodemailer from 'nodemailer'
import type { EnquiryKind, PriceBreakdown } from '@/lib/types'

type EnquiryNotification = {
  kind: EnquiryKind
  subjectTitle?: string | null
  name: string
  email: string
  phone?: string | null
  preferredDate?: string | null
  partySize?: number | null
  message: string
}

type BookingNotification = {
  reference: string
  guestName: string
  email: string
  phone: string
  country?: string | null
  guesthouseName: string
  roomName: string
  checkIn: string
  checkOut: string
  adults: number
  children: number
  rooms: number
  arrivalNotes?: string | null
  breakdown: PriceBreakdown
}

const cleanSubject = (value: string) => value.replace(/[\r\n]+/g, ' ').trim()
const escapeHtml = (value: string | number) =>
  String(value)
    .replaceAll('&', '&amp;')
    .replaceAll('<', '&lt;')
    .replaceAll('>', '&gt;')
    .replaceAll('"', '&quot;')
    .replaceAll("'", '&#039;')

const line = (label: string, value: string | number | null | undefined) =>
  value === null || value === undefined || value === '' ? '' : `${label}: ${value}`

function mailConfig() {
  const user = process.env.ZOHO_SMTP_USER?.trim()
  const pass = process.env.ZOHO_SMTP_PASSWORD
  if (!user || !pass) return null

  const parsedPort = Number(process.env.ZOHO_SMTP_PORT ?? 465)
  const port = Number.isInteger(parsedPort) ? parsedPort : 465
  return {
    host: process.env.ZOHO_SMTP_HOST?.trim() || 'smtp.zoho.com',
    port,
    secure: port === 465,
    user,
    pass,
    from: process.env.ZOHO_MAIL_FROM?.trim() || user,
    to: process.env.ZOHO_MAIL_TO?.trim() || user,
  }
}

async function sendNotification({ subject, replyTo, text, html }: { subject: string; replyTo: string; text: string; html: string }) {
  const config = mailConfig()
  if (!config) {
    console.warn('[Sea Shine] Zoho email is not configured; the form submission was saved without an email notification.')
    return false
  }

  const transporter = nodemailer.createTransport({
    host: config.host,
    port: config.port,
    secure: config.secure,
    auth: { user: config.user, pass: config.pass },
  })

  await transporter.sendMail({
    from: `Sea Shine Website <${config.from}>`,
    to: config.to,
    replyTo,
    subject: cleanSubject(subject),
    text,
    html,
  })
  return true
}

export async function sendEnquiryNotification(data: EnquiryNotification) {
  const subjectName = data.subjectTitle ? ` — ${data.subjectTitle}` : ''
  const subject = `New ${data.kind} enquiry${subjectName}`
  const rows = [
    line('Type', data.kind),
    line('Subject', data.subjectTitle),
    line('Name', data.name),
    line('Email', data.email),
    line('Phone / WhatsApp', data.phone),
    line('Preferred date', data.preferredDate),
    line('Party size', data.partySize),
  ].filter(Boolean)

  return sendNotification({
    subject,
    replyTo: data.email,
    text: `${rows.join('\n')}\n\nMessage:\n${data.message}`,
    html: `
      <h1 style="font-size:22px">New website enquiry</h1>
      <table cellpadding="6" cellspacing="0" style="border-collapse:collapse">
        ${rows
          .map((row) => {
            const separator = row.indexOf(':')
            return `<tr><th align="left" valign="top">${escapeHtml(row.slice(0, separator))}</th><td>${escapeHtml(row.slice(separator + 1).trim())}</td></tr>`
          })
          .join('')}
      </table>
      <h2 style="font-size:18px">Message</h2>
      <p style="white-space:pre-wrap">${escapeHtml(data.message)}</p>
    `,
  })
}

export async function sendBookingNotification(data: BookingNotification) {
  const guestCount = data.adults + data.children
  const rows = [
    line('Reference', data.reference),
    line('Guest', data.guestName),
    line('Email', data.email),
    line('Phone / WhatsApp', data.phone),
    line('Country', data.country),
    line('Guesthouse', data.guesthouseName),
    line('Room', data.roomName),
    line('Check-in', data.checkIn),
    line('Check-out', data.checkOut),
    line('Guests', `${guestCount} (${data.adults} adults, ${data.children} children)`),
    line('Rooms', data.rooms),
    line('Quoted total', `${data.breakdown.currency} ${data.breakdown.total.toFixed(2)}`),
  ].filter(Boolean)

  return sendNotification({
    subject: `New booking request ${data.reference} — ${data.guestName}`,
    replyTo: data.email,
    text: `${rows.join('\n')}\n\nArrival details & requests:\n${data.arrivalNotes || 'None provided'}`,
    html: `
      <h1 style="font-size:22px">New booking request</h1>
      <table cellpadding="6" cellspacing="0" style="border-collapse:collapse">
        ${rows
          .map((row) => {
            const separator = row.indexOf(':')
            return `<tr><th align="left" valign="top">${escapeHtml(row.slice(0, separator))}</th><td>${escapeHtml(row.slice(separator + 1).trim())}</td></tr>`
          })
          .join('')}
      </table>
      <h2 style="font-size:18px">Arrival details &amp; requests</h2>
      <p style="white-space:pre-wrap">${escapeHtml(data.arrivalNotes || 'None provided')}</p>
    `,
  })
}
