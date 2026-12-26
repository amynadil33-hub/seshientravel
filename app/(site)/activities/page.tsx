import type { Metadata } from 'next'
import Link from 'next/link'
import { ArrowDown, Compass, Sparkles, Waves } from 'lucide-react'
import { PageHero } from '@/components/site/page-hero'
import { ListingCard } from '@/components/site/listing-card'
import { money } from '@/lib/format'
import { getContent, getMediaMap, listActivities, toImage } from '@/lib/queries'
import type { Activity } from '@/lib/types'

export const metadata: Metadata = {
  title: 'Activities & excursions',
  description: 'Snorkelling, sandbank picnics, sunset fishing and diving trips from Huraa island.',
}

export default async function ActivitiesPage() {
  const [{ text, images }, activities, media] = await Promise.all([getContent('activities'), listActivities(), getMediaMap()])
  const waterSports = activities.filter((activity) => activity.category === 'water_sports')
  const excursions = activities.filter((activity) => activity.category !== 'water_sports')

  return (
    <>
      <PageHero eyebrow="Explore" title={text.hero_title} subtitle={text.hero_subtitle} image={images.hero_image} compact />

      <section className="relative z-10 mx-auto -mt-5 max-w-6xl px-5 md:-mt-8">
        <div className="grid overflow-hidden rounded-2xl border border-white/70 bg-white shadow-xl shadow-navy/10 sm:grid-cols-[1fr_auto_1fr]">
          <CategoryJump
            href="#water-sports"
            icon={<Waves className="size-6" aria-hidden="true" />}
            label="Water sports"
            detail={`${waterSports.length} ways to make a splash`}
          />
          <div className="hidden w-px bg-border sm:block" />
          <CategoryJump
            href="#excursions"
            icon={<Compass className="size-6" aria-hidden="true" />}
            label="Island excursions"
            detail={`${excursions.length} ways to explore`}
          />
        </div>
      </section>

      <div className="mx-auto flex max-w-6xl flex-col gap-20 px-5 py-16 md:gap-24 md:py-24">
        <ActivityGroup
          id="water-sports"
          eyebrow="Make a splash"
          title="Water sports"
          description="From a calm paddle to a fast ride across the lagoon, choose your speed and make the turquoise water your playground."
          activities={waterSports}
          media={media}
          icon={<Waves className="size-7" aria-hidden="true" />}
        />
        <ActivityGroup
          id="excursions"
          eyebrow="Go beyond the shore"
          title="Excursions"
          description="Meet the reef, chase the sunset or claim a sandbank for the day. These are the stories you will take home from Huraa."
          activities={excursions}
          media={media}
          icon={<Compass className="size-7" aria-hidden="true" />}
        />

        <aside className="relative overflow-hidden rounded-3xl bg-navy px-6 py-10 text-navy-foreground md:px-10 md:py-12">
          <Sparkles className="absolute -right-5 -top-6 size-36 text-ocean/15" aria-hidden="true" />
          <div className="relative max-w-3xl">
            <p className="mb-3 text-sm font-semibold uppercase tracking-[0.18em] text-sunset">Good to know</p>
            <h2 className="text-2xl font-bold md:text-3xl">Your day, shaped around the island</h2>
            <p className="mt-4 leading-relaxed text-navy-foreground/75">
              Sea and weather conditions can shape timings and routes. Prices are quoted in USD; a 10% service charge and 16% TGST apply. Send your dates and group size and we will confirm the best available plan.
            </p>
          </div>
        </aside>
      </div>
    </>
  )
}

function CategoryJump({ href, icon, label, detail }: { href: string; icon: React.ReactNode; label: string; detail: string }) {
  return (
    <Link href={href} className="group flex items-center gap-4 px-5 py-5 transition-colors hover:bg-accent md:px-8 md:py-6">
      <span className="grid size-12 shrink-0 place-items-center rounded-full bg-ocean/10 text-ocean">{icon}</span>
      <span className="min-w-0">
        <span className="block font-heading text-lg font-bold">{label}</span>
        <span className="text-sm text-muted-foreground">{detail}</span>
      </span>
      <ArrowDown className="ml-auto size-5 text-ocean transition-transform group-hover:translate-y-1" aria-hidden="true" />
    </Link>
  )
}

function ActivityGroup({
  id,
  eyebrow,
  title,
  description,
  activities,
  media,
  icon,
}: {
  id: string
  eyebrow: string
  title: string
  description: string
  activities: Activity[]
  media: Awaited<ReturnType<typeof getMediaMap>>
  icon: React.ReactNode
}) {
  return (
    <section id={id} className="scroll-mt-24">
      <div className="mb-8 flex flex-col gap-5 md:mb-10 md:flex-row md:items-end md:justify-between">
        <div className="max-w-2xl">
          <div className="mb-4 flex items-center gap-3 text-ocean">
            <span className="grid size-12 place-items-center rounded-2xl bg-ocean/10">{icon}</span>
            <p className="text-sm font-semibold uppercase tracking-[0.18em]">{eyebrow}</p>
          </div>
          <h2 className="text-3xl font-bold md:text-5xl">{title}</h2>
          <p className="mt-4 text-lg leading-relaxed text-muted-foreground">{description}</p>
        </div>
        <p className="shrink-0 rounded-full bg-sand px-4 py-2 text-sm font-semibold">
          {activities.length} {activities.length === 1 ? 'experience' : 'experiences'}
        </p>
      </div>
      <div className="grid gap-6 sm:grid-cols-2 lg:grid-cols-3">
        {activities.map((activity) => (
          <ListingCard
            key={activity.id}
            href={`/activities/${activity.slug}`}
            image={toImage(media, activity.cover_media_id)}
            title={activity.title}
            summary={activity.summary}
            meta={activity.duration_label}
            price={activity.price_from !== null ? `From ${money(activity.price_from)}` : 'Price on request'}
            demo={activity.is_demo}
          />
        ))}
      </div>
    </section>
  )
}
