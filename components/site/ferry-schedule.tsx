import { ArrowUpRight, Ship } from 'lucide-react'

const shuttleTrips = [
  { period: 'Morning', direction: 'Huraa to Malé', stops: ['K. Huraa', 'Hulhumalé', 'Airport', 'Malé'], times: ['7:00 AM', '7:25 AM', '7:30 AM'] },
  { period: 'Morning', direction: 'Malé to Huraa', stops: ['Malé', 'Airport', 'Hulhumalé', 'K. Huraa'], times: ['9:20 AM', '9:25 AM', '9:30 AM'] },
  { period: 'Afternoon', direction: 'Huraa to Malé', stops: ['K. Huraa', 'Hulhumalé', 'Airport', 'Malé'], times: ['4:00 PM', '4:20 PM', '4:25 PM'] },
  { period: 'Evening', direction: 'Malé to Huraa', stops: ['Malé', 'Airport', 'Hulhumalé', 'K. Huraa'], times: ['6:30 PM', '6:35 PM', '6:45 PM'] },
]

const directDepartures = [
  { days: 'Saturday to Thursday', rows: [['8:00 AM', '11:00 AM'], ['1:00 PM', '3:30 PM'], ['6:00 PM', '10:00 PM']] },
  { days: 'Friday', rows: [['8:00 AM', '9:00 AM'], ['2:00 PM', '3:30 PM'], ['6:00 PM', '10:00 PM']] },
  { days: 'Extra departures on Thursday, Friday and Saturday', rows: [['7:30 PM', '8:30 PM']] },
]

export function FerrySchedule() {
  return (
    <section id="ferry-schedule" aria-labelledby="ferry-heading" className="scroll-mt-24 border-b bg-sand/50">
      <div className="mx-auto max-w-6xl px-5 py-14 md:py-20">
        <div className="flex items-center gap-4">
          <span className="grid size-12 shrink-0 place-items-center rounded-2xl bg-accent text-navy"><Ship className="size-6" aria-hidden="true" /></span>
          <h2 id="ferry-heading" className="text-3xl font-bold md:text-5xl">Ferry schedule</h2>
        </div>
        <p className="mt-3 text-muted-foreground">All times are Maldives local time.</p>

        <div className="mt-8 grid items-start gap-6 lg:grid-cols-2">
          <section aria-labelledby="shuttle-heading" className="rounded-3xl border bg-card p-5 sm:p-7">
            <h3 id="shuttle-heading" className="text-2xl font-bold">Huraa Shuttle</h3>
            <p className="mt-1 text-sm text-muted-foreground">Every day except Friday · via Hulhumalé and the airport</p>
            <div className="mt-5 grid gap-3 sm:grid-cols-2">
              {shuttleTrips.map((trip) => (
                <div key={`${trip.period}-${trip.direction}`} className="rounded-2xl bg-accent/60 p-4">
                  <p className="text-xs font-semibold uppercase tracking-wider text-muted-foreground">{trip.period}</p>
                  <h4 className="mt-1 text-lg font-bold">{trip.direction}</h4>
                  <ol className="mt-4 space-y-2.5 border-l-2 border-ocean/40 pl-3 text-sm">
                    {trip.stops.map((stop, index) => (
                      <li key={stop} className="flex justify-between gap-x-2">
                        <span>{stop}</span>
                        <span className="shrink-0 font-semibold tabular-nums">{trip.times[index] ?? 'Arrives'}</span>
                      </li>
                    ))}
                  </ol>
                </div>
              ))}
            </div>
            <div className="mt-5 flex flex-wrap items-center gap-x-4 gap-y-2 text-sm">
              <a href="https://wa.me/9607741313" className="font-semibold underline underline-offset-4">WhatsApp +960 774 1313</a>
              <span className="text-muted-foreground">Also on Viber</span>
            </div>
            <SchedulePoster href="/images/ferry/huraa-shuttle.png" label="Huraa Shuttle" />
          </section>

          <section aria-labelledby="direct-ferry-heading" className="rounded-3xl border bg-card p-5 sm:p-7">
            <h3 id="direct-ferry-heading" className="text-2xl font-bold">Huraa Direct Ferry</h3>
            <p className="mt-1 text-sm text-muted-foreground">Sea Shine Ferry Service · direct between Huraa and Malé</p>
            <div className="mt-5 space-y-4">
              {directDepartures.map(({ days, rows }) => (
                <table key={days} className="w-full table-fixed text-sm">
                  <caption className="mb-2 text-left font-semibold">{days}</caption>
                  <thead className="bg-navy text-navy-foreground">
                    <tr>
                      <th scope="col" className="rounded-tl-lg px-2 py-2.5 text-center font-semibold">Huraa to Malé</th>
                      <th scope="col" className="rounded-tr-lg px-2 py-2.5 text-center font-semibold">Malé to Huraa</th>
                    </tr>
                  </thead>
                  <tbody className="divide-y divide-border bg-sand/60">
                    {rows.map(([fromHuraa, fromMale]) => (
                      <tr key={fromHuraa}>
                        <td className="px-2 py-2 text-center font-semibold tabular-nums">{fromHuraa}</td>
                        <td className="px-2 py-2 text-center font-semibold tabular-nums">{fromMale}</td>
                      </tr>
                    ))}
                  </tbody>
                </table>
              ))}
            </div>
            <div className="mt-5 flex flex-wrap gap-x-4 gap-y-2 text-sm font-semibold">
              <a href="tel:+9607741313" className="underline underline-offset-4">+960 774 1313</a>
              <a href="tel:+9607671313" className="underline underline-offset-4">+960 767 1313</a>
              <a href="mailto:info@maldivesseashine.com" className="underline underline-offset-4">info@maldivesseashine.com</a>
            </div>
            <SchedulePoster href="/images/ferry/huraa-direct-ferry.png" label="Huraa Direct Ferry" />
          </section>
        </div>
      </div>
    </section>
  )
}

function SchedulePoster({ href, label }: { href: string; label: string }) {
  return (
    <a href={href} className="mt-4 inline-flex items-center gap-1.5 text-sm font-medium text-muted-foreground underline underline-offset-4 hover:text-navy">
      View {label} poster <ArrowUpRight className="size-4" aria-hidden="true" />
    </a>
  )
}
