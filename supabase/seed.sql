-- ============================================================
-- DEMO SEED DATA — clearly labelled placeholder content.
-- Generated from lib/demo-data.ts by `pnpm seed:generate`.
-- Partner guesthouses, rooms, rates, fees, menu items and durations
-- are DEMO values. Replace them with verified details before launch.
-- Legacy prices from the previous website are inserted as DRAFT.
-- Image URLs point to /images/* bundled with the site; replace them
-- through Admin → Media.
-- Safe to re-run: existing rows with the same id are skipped.
-- ============================================================

-- media
insert into public.media (id, url, storage_path, alt, caption, width, height, is_demo, created_at) values
  ('00000000-0000-4000-8000-000000000001', '/images/hero-huraa.png', null, 'Aerial view of Huraa island with its harbour, palms and turquoise lagoon', 'Huraa, North Malé Atoll', null, null, true, '2026-01-01T00:00:00.000Z'),
  ('00000000-0000-4000-8000-000000000002', '/images/huraa-village.png', null, 'Sandy lane on Huraa lined with coral-stone walls, bougainvillea and bicycles', 'Everyday island life', null, null, true, '2026-01-01T00:00:00.000Z'),
  ('00000000-0000-4000-8000-000000000003', '/images/huraa-beach.png', null, 'Quiet white sand beach with a leaning palm and clear shallow water', 'Huraa beach', null, null, true, '2026-01-01T00:00:00.000Z'),
  ('00000000-0000-4000-8000-000000000004', '/images/huraa-harbour.png', null, 'Wooden dhoni boats moored in the harbour at sunset', 'The harbour at dusk', null, null, true, '2026-01-01T00:00:00.000Z'),
  ('00000000-0000-4000-8000-000000000005', '/images/surf-reef.png', null, 'Surfer riding a glassy right-hand reef wave over clear turquoise water', 'North Malé reef break', null, null, true, '2026-01-01T00:00:00.000Z'),
  ('00000000-0000-4000-8000-000000000006', '/images/surf-boat.png', null, 'Surfboards stacked on a boat anchored in a channel beside a reef break', 'Boat trips to the breaks', null, null, true, '2026-01-01T00:00:00.000Z'),
  ('00000000-0000-4000-8000-000000000007', '/images/surf-paddle.png', null, 'Aerial view of two surfers paddling over turquoise water and reef', 'Paddling out', null, null, true, '2026-01-01T00:00:00.000Z'),
  ('00000000-0000-4000-8000-000000000008', '/images/snorkel.png', null, 'Snorkeller floating above a colourful coral reef with tropical fish', 'House reef snorkelling', null, null, true, '2026-01-01T00:00:00.000Z'),
  ('00000000-0000-4000-8000-000000000009', '/images/sandbank.png', null, 'Tiny white sandbank in a turquoise lagoon with a shade umbrella and boat', 'Sandbank picnic', null, null, true, '2026-01-01T00:00:00.000Z'),
  ('00000000-0000-4000-8000-000000000010', '/images/fishing.png', null, 'Silhouetted hands holding a fishing line over the ocean at sunset', 'Traditional handline fishing', null, null, true, '2026-01-01T00:00:00.000Z'),
  ('00000000-0000-4000-8000-000000000011', '/images/diving.png', null, 'Scuba diver beside a coral wall as a manta ray glides overhead', 'Diving North Malé Atoll', null, null, true, '2026-01-01T00:00:00.000Z'),
  ('00000000-0000-4000-8000-000000000012', '/images/restaurant.png', null, 'Open-air restaurant tables on the sand under palms and string lights at dusk', 'Sea Shine restaurant (demo photo)', null, null, true, '2026-01-01T00:00:00.000Z'),
  ('00000000-0000-4000-8000-000000000013', '/images/food-curry.png', null, 'Tuna curry with roshi flatbread, rice, lime and chilli', 'Island-style curry (demo photo)', null, null, true, '2026-01-01T00:00:00.000Z'),
  ('00000000-0000-4000-8000-000000000014', '/images/food-grill.png', null, 'Whole grilled reef fish with lime, chilli and coconut sambal', 'Grilled catch (demo photo)', null, null, true, '2026-01-01T00:00:00.000Z'),
  ('00000000-0000-4000-8000-000000000015', '/images/food-breakfast.png', null, 'Mas huni with roshi flatbread, black tea and fresh papaya', 'Maldivian breakfast (demo photo)', null, null, true, '2026-01-01T00:00:00.000Z'),
  ('00000000-0000-4000-8000-000000000016', '/images/stay-exterior.png', null, 'Small white two-storey guesthouse with a wooden balcony and palms', 'Demo partner guesthouse', null, null, true, '2026-01-01T00:00:00.000Z'),
  ('00000000-0000-4000-8000-000000000017', '/images/stay-room.png', null, 'Bright double bedroom with white linen and a palm-view window', 'Demo partner room', null, null, true, '2026-01-01T00:00:00.000Z'),
  ('00000000-0000-4000-8000-000000000018', '/images/stay-terrace.png', null, 'Rooftop terrace with bean bags overlooking palms and the lagoon at sunset', 'Demo rooftop terrace', null, null, true, '2026-01-01T00:00:00.000Z'),
  ('00000000-0000-4000-8000-000000000019', '/images/huraa-mangrove.png', null, 'Calm mangrove lagoon with trees reflected in still water', 'Huraa mangroves', null, null, true, '2026-01-01T00:00:00.000Z'),
  ('00000000-0000-4000-8000-000000000020', '/images/huraa/island-palms.jpeg', null, 'Coconut palms and tropical trees framing an open island clearing', 'Green island interiors', null, null, false, '2026-01-01T00:00:00.000Z'),
  ('00000000-0000-4000-8000-000000000021', '/images/huraa/snorkelling-lagoon.jpeg', null, 'Snorkellers crossing the blue lagoon beside a palm-lined island', 'Snorkelling from Huraa', null, null, false, '2026-01-01T00:00:00.000Z'),
  ('00000000-0000-4000-8000-000000000022', '/images/huraa/guided-snorkelling.jpeg', null, 'A small group snorkelling together in calm open water', 'A guided snorkelling trip', null, null, false, '2026-01-01T00:00:00.000Z'),
  ('00000000-0000-4000-8000-000000000023', '/images/huraa/beach-sunset.jpeg', null, 'Sun setting over a quiet white-sand beach framed by palm leaves', 'Sunset on the beach', null, null, false, '2026-01-01T00:00:00.000Z'),
  ('00000000-0000-4000-8000-000000000024', '/images/huraa/palm-beach.jpeg', null, 'A broad white-sand beach beneath coconut palms and a deep blue sky', 'A quiet island beach', null, null, false, '2026-01-01T00:00:00.000Z'),
  ('00000000-0000-4000-8000-000000000025', '/images/huraa/lagoon-beach.jpeg', null, 'White sand, palms and a calm pale-blue lagoon under scattered clouds', 'Lagoon-side calm', null, null, false, '2026-01-01T00:00:00.000Z'),
  ('00000000-0000-4000-8000-000000000026', '/images/huraa/island-lane.jpeg', null, 'A sandy island lane winding beneath dense coconut palms', 'Walking through Huraa', null, null, false, '2026-01-01T00:00:00.000Z'),
  ('00000000-0000-4000-8000-000000000027', '/images/huraa/towable-water-ride.jpeg', null, 'Two travellers smiling on a towable water ride in the turquoise lagoon', 'Fun on the lagoon', null, null, false, '2026-01-01T00:00:00.000Z'),
  ('00000000-0000-4000-8000-000000000028', '/images/huraa/jet-ski-tow.jpeg', null, 'A jet ski towing a water ride across the lagoon', 'Water adventure', null, null, false, '2026-01-01T00:00:00.000Z'),
  ('00000000-0000-4000-8000-000000000029', '/images/huraa/jet-ski-lagoon.jpeg', null, 'A local guide riding a jet ski across clear turquoise water', 'Jet ski on the lagoon', null, null, false, '2026-01-01T00:00:00.000Z'),
  ('00000000-0000-4000-8000-000000000030', '/images/huraa/jet-ski-turn.jpeg', null, 'A jet ski carving a fast turn through bright blue water', 'A fast turn on the lagoon', null, null, false, '2026-01-01T00:00:00.000Z'),
  ('00000000-0000-4000-8000-000000000031', '/images/huraa/jet-ski-spray.jpeg', null, 'A jet ski sweeping past in a fan of white spray', 'Lagoon adventure', null, null, false, '2026-01-01T00:00:00.000Z'),
  ('00000000-0000-4000-8000-000000000032', '/images/huraa/towable-lagoon.jpeg', null, 'Two travellers riding a towable across shallow turquoise water', 'A day out on the water', null, null, false, '2026-01-01T00:00:00.000Z'),
  ('00000000-0000-4000-8000-000000000033', '/images/huraa/mangrove-lagoon.jpeg', null, 'Mangrove trees reflected in a still island lagoon', 'Huraa mangrove lagoon', null, null, false, '2026-01-01T00:00:00.000Z'),
  ('00000000-0000-4000-8000-000000000034', '/images/huraa/island-playground.jpeg', null, 'A colourful children’s playground shaded by tropical trees', 'Family life on the island', null, null, false, '2026-01-01T00:00:00.000Z'),
  ('00000000-0000-4000-8000-000000000035', '/images/huraa/huraa-harbour.jpeg', null, 'Traditional boats and speedboats moored in Huraa harbour', 'Huraa harbour', null, null, false, '2026-01-01T00:00:00.000Z'),
  ('00000000-0000-4000-8000-000000000036', '/images/huraa/historic-cemetery.jpeg', null, 'A small historic cemetery and coral-stone building beneath coconut palms', 'Island history', null, null, false, '2026-01-01T00:00:00.000Z'),
  ('00000000-0000-4000-8000-000000000037', '/images/huraa/water-villas-sunset.jpeg', null, 'Water villas silhouetted against a soft orange lagoon sunset', 'Evening across the atoll', null, null, false, '2026-01-01T00:00:00.000Z'),
  ('00000000-0000-4000-8000-000000000038', '/images/huraa/local-workshop.jpeg', null, 'Island residents working together in a traditional local workshop', 'Everyday work on Huraa', null, null, false, '2026-01-01T00:00:00.000Z'),
  ('00000000-0000-4000-8000-000000000039', '/images/huraa/huraa-health-centre.jpeg', null, 'The white Huraa health centre beneath a dramatic tropical sky', 'Huraa health centre', null, null, false, '2026-01-01T00:00:00.000Z'),
  ('00000000-0000-4000-8000-000000000040', '/images/huraa/island-school.jpeg', null, 'A bright island school building surrounded by coconut palms', 'The island school', null, null, false, '2026-01-01T00:00:00.000Z'),
  ('00000000-0000-4000-8000-000000000041', '/images/huraa/island-cemetery.jpeg', null, 'A quiet island cemetery surrounded by palms and tropical greenery', 'A peaceful corner of Huraa', null, null, false, '2026-01-01T00:00:00.000Z'),
  ('00000000-0000-4000-8000-000000000042', '/images/huraa/souvenir-shop.jpeg', null, 'A shaded island souvenir shop displaying local art, shells and textiles', 'Local crafts and souvenirs', null, null, false, '2026-01-01T00:00:00.000Z'),
  ('00000000-0000-4000-8000-000000000043', '/images/huraa/sunset-boat.jpeg', null, 'A small boat crossing a calm sea beneath a vivid orange sunset', 'Sunset on the water', null, null, false, '2026-01-01T00:00:00.000Z'),
  ('00000000-0000-4000-8000-000000000044', '/images/huraa/working-harbour.jpeg', null, 'Local boats and a passenger vessel at the working island harbour', 'The working harbour', null, null, false, '2026-01-01T00:00:00.000Z'),
  ('00000000-0000-4000-8000-000000000045', '/images/huraa/island-mosque.jpeg', null, 'A white island mosque with arched windows and a turquoise roof', 'Huraa mosque', null, null, false, '2026-01-01T00:00:00.000Z'),
  ('00000000-0000-4000-8000-000000000046', '/images/huraa/speedboat-aerial.jpeg', null, 'A passenger speedboat leaving a long white wake across deep blue water', 'Speedboat transfer', null, null, false, '2026-01-01T00:00:00.000Z'),
  ('00000000-0000-4000-8000-000000000047', '/images/huraa/speedboat-cruise.jpeg', null, 'A passenger speedboat cruising across the atoll', 'Travelling between the islands', null, null, false, '2026-01-01T00:00:00.000Z'),
  ('00000000-0000-4000-8000-000000000048', '/images/huraa/speedboat-fleet.jpeg', null, 'Several speedboats crossing open water in formation', 'Boats across North Male Atoll', null, null, false, '2026-01-01T00:00:00.000Z'),
  ('00000000-0000-4000-8000-000000000049', '/images/huraa/traditional-dhoni.jpeg', null, 'A traditional wooden dhoni moored at the harbour under a brilliant blue sky', 'Traditional Maldivian dhoni', null, null, false, '2026-01-01T00:00:00.000Z')
on conflict (id) do nothing;

-- guesthouses
insert into public.guesthouses (id, slug, name, summary, description, location, map_link, amenities, house_rules, cover_media_id, status, is_demo, sort) values
  ('00000000-0000-4000-8000-000000000101', 'demo-lagoon-house', 'Lagoon House (Demo Partner)', 'DEMO LISTING — replace with a verified partner guesthouse. A short walk to the beach.', 'This is placeholder content showing how a partner guesthouse appears on the site. Replace the name, photos, description, rooms and rates with verified details supplied by the partner property before publishing.

Sea Shine Travel & Tours handles your booking request and confirms availability directly with the guesthouse.', 'Huraa, North Malé Atoll', null, array['Air conditioning', 'Wi-Fi', 'Private bathroom', 'Breakfast available', 'Airport transfer on request']::text[], 'Local island etiquette applies: modest dress in the village, bikini beach for swimwear. No alcohol on local islands.', '00000000-0000-4000-8000-000000000016', 'published', true, 1),
  ('00000000-0000-4000-8000-000000000102', 'demo-harbour-view', 'Harbour View Rooms (Demo Partner)', 'DEMO LISTING — replace with a verified partner guesthouse. Rooftop terrace over the lagoon.', 'Placeholder partner property for the demo preview. Use the admin portal to replace every detail and photo with verified information, or set the listing to draft.', 'Huraa, North Malé Atoll', null, array['Air conditioning', 'Wi-Fi', 'Rooftop terrace', 'Surfboard storage']::text[], 'Quiet hours after 22:00. Local island etiquette applies.', '00000000-0000-4000-8000-000000000018', 'published', true, 2)
on conflict (id) do nothing;

-- room_types
insert into public.room_types (id, guesthouse_id, name, description, bed_config, size_sqm, max_adults, max_children, max_occupancy, inventory, base_rate, min_nights, amenities, cover_media_id, status, sort) values
  ('00000000-0000-4000-8000-000000000201', '00000000-0000-4000-8000-000000000101', 'Double Room (Demo)', 'Demo room type — replace with verified room details from the partner.', '1 double bed', null, 2, 1, 3, 4, 70, 2, array['Air conditioning', 'Private bathroom', 'Wi-Fi']::text[], '00000000-0000-4000-8000-000000000017', 'published', 1),
  ('00000000-0000-4000-8000-000000000202', '00000000-0000-4000-8000-000000000101', 'Triple Room (Demo)', 'Demo room type — replace with verified room details from the partner.', '1 double + 1 single bed', null, 3, 1, 3, 2, 90, 2, array['Air conditioning', 'Private bathroom', 'Wi-Fi']::text[], '00000000-0000-4000-8000-000000000017', 'published', 2),
  ('00000000-0000-4000-8000-000000000203', '00000000-0000-4000-8000-000000000102', 'Standard Double (Demo)', 'Demo room type — replace with verified room details from the partner.', '1 double bed', null, 2, 0, 2, 3, 65, 2, array['Air conditioning', 'Private bathroom', 'Wi-Fi']::text[], '00000000-0000-4000-8000-000000000017', 'published', 1),
  ('00000000-0000-4000-8000-000000000204', '00000000-0000-4000-8000-000000000102', 'Family Room (Demo)', 'Demo room type — replace with verified room details from the partner.', '1 double + 2 single beds', null, 2, 2, 4, 1, 110, 2, array['Air conditioning', 'Private bathroom', 'Wi-Fi']::text[], '00000000-0000-4000-8000-000000000017', 'published', 2)
on conflict (id) do nothing;

-- seasonal_rates
insert into public.seasonal_rates (id, room_type_id, label, start_date, end_date, nightly_rate, min_nights) values
  ('00000000-0000-4000-8000-000000000301', '00000000-0000-4000-8000-000000000201', 'Festive season (demo)', '2026-12-20', '2027-01-05', 95, 4),
  ('00000000-0000-4000-8000-000000000302', '00000000-0000-4000-8000-000000000203', 'Peak surf season (demo)', '2027-03-01', '2027-04-30', 80, null)
on conflict (id) do nothing;

-- fees
insert into public.fees (id, name, kind, amount, active, sort, note) values
  ('00000000-0000-4000-8000-000000000401', 'Service charge (demo — verify)', 'percent', 10, true, 1, 'Applied to accommodation.'),
  ('00000000-0000-4000-8000-000000000402', 'T-GST (demo — verify current rate)', 'percent_compound', 17, true, 2, 'Applied to accommodation plus prior charges.'),
  ('00000000-0000-4000-8000-000000000403', 'Green tax (demo — verify)', 'per_person_night', 6, true, 3, 'Per guest per night.')
on conflict (id) do nothing;

-- surf_packages
insert into public.surf_packages (id, slug, title, summary, description, duration_label, duration_nights, inclusions, accommodation_options, price_from, price_note, cover_media_id, status, is_legacy, is_demo, sort) values
  ('00000000-0000-4000-8000-000000000501', 'north-male-surf-week', 'North Malé Surf Week', 'Seven nights on Huraa with daily boat trips to the North Malé Atoll reef breaks.', 'If you grew up looking at surf magazines with double-page spreads of perfect reef breaks peeling around empty tropical islands, start packing. Surfers from around the world make the pilgrimage to the Maldives every year — and Huraa puts you a short boat ride from some of the best-known breaks in North Malé Atoll.

We arrange your stay at a partner guesthouse, daily surf trips with a local boat crew and help choosing the right break for the swell and wind.', '7 nights (demo — confirm)', 7, array['Partner guesthouse accommodation', 'Daily boat surf trips', 'Local crew who know the breaks', 'Meal plan options on request']::text[], array['Double room', 'Triple room (shared)']::text[], null, 'Rates confirmed on enquiry', '00000000-0000-4000-8000-000000000005', 'published', false, true, 1),
  ('00000000-0000-4000-8000-000000000502', 'flexible-surf-stay', 'Flexible Surf Stay', 'Choose your dates and nights — we build a surf trip around the swell.', 'Not sure how many nights you need? Tell us your dates and level, and we will put together accommodation and boat trips that suit you. Ideal for surfers combining Huraa with time elsewhere in the Maldives.', 'Flexible (demo — confirm)', null, array['Partner guesthouse accommodation', 'Boat surf trips (per session or daily)', 'Board storage']::text[], array['Double room', 'Triple room (shared)', 'Family room']::text[], null, 'Rates confirmed on enquiry', '00000000-0000-4000-8000-000000000006', 'published', false, true, 2),
  ('00000000-0000-4000-8000-000000000503', 'legacy-double-room-surf-package', 'LEGACY — Double Room Surf Package', 'Imported from the previous website for review. Not published.', 'Previous website listing: "Surf Package includes: Room, Full Board and Daily Surf Trips — $100 per person, per night." This referred to the former Sea Shine guesthouse and must be reviewed before any use.', 'Per night', null, array['Room', 'Full board', 'Daily surf trips']::text[], array['Double room']::text[], 100, 'Legacy price per person, per night — pending review', '00000000-0000-4000-8000-000000000007', 'draft', true, false, 10),
  ('00000000-0000-4000-8000-000000000504', 'legacy-triple-room-surf-package', 'LEGACY — Triple Room Surf Package', 'Imported from the previous website for review. Not published.', 'Previous website listing: "Surf Package includes: Room, Full Board and Daily Surf Trips — $85 per person, per night." Previous free-night specials: 7+ nights 1 night free, 14+ nights 2 nights free. Pending review.', 'Per night', null, array['Room', 'Full board', 'Daily surf trips']::text[], array['Triple room']::text[], 85, 'Legacy price per person, per night — pending review', '00000000-0000-4000-8000-000000000007', 'draft', true, false, 11)
on conflict (id) do nothing;

-- surf_breaks
insert into public.surf_breaks (id, name, wave, description, status, sort) values
  ('00000000-0000-4000-8000-000000000601', 'Sultans', 'Right-hand reef', 'An exposed reef break with consistent surf that picks up distant groundswell from the south. Good at all stages of the tide, popular and can get crowded. Watch out for rocks.', 'published', 1),
  ('00000000-0000-4000-8000-000000000602', 'Honky''s', 'Left-hand reef', 'A reliable, exposed left-hand reef that favours clean south groundswells and north-easterly offshores. Surfable through the tide; take care with urchins and rocks.', 'published', 2),
  ('00000000-0000-4000-8000-000000000603', 'Jailbreaks', 'Right-hand reef', 'A reasonably consistent right-hander that works best with south swell and south-south-west offshores. Good through the tide. Watch for rocks and dead coral.', 'published', 3),
  ('00000000-0000-4000-8000-000000000604', 'Chickens', 'Left-hand reef', 'A long left-hand reef break in North Malé Atoll. Conditions and access details to be confirmed by the Sea Shine team.', 'published', 4),
  ('00000000-0000-4000-8000-000000000605', 'Cokes (Colas)', 'Right-hand reef', 'A fairly consistent right-hander that likes south-west groundswell and north-west offshores. Rocks are a hazard.', 'published', 5),
  ('00000000-0000-4000-8000-000000000606', 'Ninja''s', 'Right-hand reef', 'Imported from the previous website. Access arrangements unverified — pending review before publishing.', 'draft', 6),
  ('00000000-0000-4000-8000-000000000607', 'Lohi''s', 'Left-hand reef', 'Imported from the previous website. Access arrangements unverified — pending review before publishing.', 'draft', 7),
  ('00000000-0000-4000-8000-000000000608', 'Pasta Point', 'Left-hand reef', 'Imported from the previous website. Access arrangements unverified — pending review before publishing.', 'draft', 8)
on conflict (id) do nothing;

-- activities
insert into public.activities (id, slug, category, title, summary, description, duration_label, inclusions, price_from, price_note, cover_media_id, status, is_demo, sort) values
  ('00000000-0000-4000-8000-000000000701', 'jet-ski', 'water_sports', 'Jet ski', 'Swap the shore for spray on a quick, high-energy lagoon ride.', 'Take to Huraa’s turquoise lagoon on a jet ski and turn fifteen minutes into a proper holiday highlight. Send us your preferred date and we will confirm availability and conditions.', '15 minutes', array['Lagoon jet ski session', 'Local team support']::text[], 35, 'Per couple, plus 10% service charge and 16% TGST', '00000000-0000-4000-8000-000000000031', 'published', false, 1),
  ('00000000-0000-4000-8000-000000000702', 'fun-tube', 'water_sports', 'Fun tube', 'Hold on, laugh loud and skim across the lagoon together.', 'A playful towable ride made for sharing. The fun tube is a short burst of speed, splashes and holiday photos on the bright waters around Huraa.', '15 minutes', array['Towable fun tube ride', 'Local team support']::text[], 20, 'Per couple, plus 10% service charge and 16% TGST', '00000000-0000-4000-8000-000000000027', 'published', false, 2),
  ('00000000-0000-4000-8000-000000000703', 'banana-boat', 'water_sports', 'Banana boat', 'A fast, splashy lagoon ride with room to share the fun.', 'Climb aboard for a fifteen-minute banana boat ride across the lagoon. It is an easy pick for friends and families looking to add a little adrenaline to the day.', '15 minutes', array['Banana boat ride', 'Local team support']::text[], 10, 'Per person, plus 10% service charge and 16% TGST', '00000000-0000-4000-8000-000000000032', 'published', false, 3),
  ('00000000-0000-4000-8000-000000000704', 'wakeboarding', 'water_sports', 'Wakeboarding', 'Find your balance, catch the pull and carve across clear water.', 'Give wakeboarding a go in the warm Maldivian lagoon. Whether you are chasing your first steady run or another clean turn, we will confirm the session around local conditions.', '15 minutes', array['Wakeboarding session', 'Local team support']::text[], 50, 'Per couple, plus 10% service charge and 16% TGST', '00000000-0000-4000-8000-000000000028', 'published', false, 4),
  ('00000000-0000-4000-8000-000000000705', 'parasailing', 'water_sports', 'Parasailing', 'Rise above the lagoon for a whole new view of the atoll.', 'See the blues of North Malé Atoll from above on a parasailing session. It is equal parts peaceful panorama and unforgettable adventure.', '15 minutes', array['Parasailing session', 'Local team support']::text[], 50, 'Per couple, plus 10% service charge and 16% TGST', '00000000-0000-4000-8000-000000000037', 'published', false, 5),
  ('00000000-0000-4000-8000-000000000706', 'surf-trip', 'water_sports', 'Surf trip', 'Chase the best available break with a trip shaped around the day.', 'Huraa sits close to celebrated North Malé surf breaks. Tell us your level and preferred date, and we will help arrange a surf trip suited to the conditions and chosen point.', 'Flexible', array['Trip planning around your chosen surf point', 'Local boat arrangement']::text[], null, 'Price depends on surf point; 10% service charge and 16% TGST apply', '00000000-0000-4000-8000-000000000006', 'published', false, 6),
  ('00000000-0000-4000-8000-000000000707', 'stand-up-paddle', 'water_sports', 'Stand-up paddle', 'Slow the pace and explore the lagoon one paddle stroke at a time.', 'Glide over clear, shallow water on a stand-up paddleboard. The one-hour session is a relaxed way to enjoy Huraa’s lagoon and find your balance.', '1 hour', array['One-hour paddle session']::text[], 20, 'Plus 10% service charge and 16% TGST', '00000000-0000-4000-8000-000000000007', 'published', false, 7),
  ('00000000-0000-4000-8000-000000000708', 'canoeing', 'water_sports', 'Canoeing', 'Paddle out and enjoy a quieter hour on the water.', 'Set your own easy rhythm in a canoe and take in the island from the lagoon. A simple, peaceful option for a bright Maldivian morning or late afternoon.', '1 hour', array['One-hour canoe session']::text[], 20, 'Plus 10% service charge and 16% TGST', '00000000-0000-4000-8000-000000000025', 'published', false, 8),
  ('00000000-0000-4000-8000-000000000709', 'house-reef-snorkelling', 'excursions', 'House reef snorkelling', 'Slip beneath the surface and meet the reef life close to home.', 'Explore the house reef and discover the colour, movement and calm beneath Huraa’s surrounding waters. We will confirm the best time for your outing based on local conditions.', 'Duration confirmed on enquiry', array['House reef snorkelling outing', 'Local team support']::text[], 20, 'Per person, plus 10% service charge and 16% TGST', '00000000-0000-4000-8000-000000000022', 'published', false, 101),
  ('00000000-0000-4000-8000-000000000710', 'stingray-snorkelling', 'excursions', 'Stingray snorkelling', 'Search the shallows for one of the lagoon’s most graceful visitors.', 'Join a snorkelling outing focused on the waters where stingrays may be seen. Wildlife sightings are never guaranteed, but the search is part of the adventure.', 'Duration confirmed on enquiry', array['Guided snorkelling outing', 'Local team support']::text[], 30, 'Per person, plus 10% service charge and 16% TGST', '00000000-0000-4000-8000-000000000021', 'published', false, 102),
  ('00000000-0000-4000-8000-000000000711', 'fish-feeding', 'excursions', 'Fish feeding', 'A colourful, easy-going encounter with tropical marine life.', 'Get a closer look at the reef life around Huraa on a relaxed fish-feeding outing. A light, accessible choice for travellers who want more time by the water.', 'Duration confirmed on enquiry', array['Fish-feeding outing', 'Local team support']::text[], 15, 'Per person, plus 10% service charge and 16% TGST', '00000000-0000-4000-8000-000000000021', 'published', false, 103),
  ('00000000-0000-4000-8000-000000000712', 'manta-trip', 'excursions', 'Manta trip', 'Head out in search of the ocean’s gentle giants.', 'Set off across the atoll for the chance to encounter manta rays in their natural habitat. Routes and sightings depend on the season and conditions, and will be confirmed before departure.', 'Duration confirmed on enquiry', array['Boat excursion', 'Local crew']::text[], 40, 'Per person, plus 10% service charge and 16% TGST', '00000000-0000-4000-8000-000000000011', 'published', false, 104),
  ('00000000-0000-4000-8000-000000000713', 'turtle-safari', 'excursions', 'Turtle safari', 'Snorkel with your eyes open for turtles cruising the reef.', 'Travel to a suitable snorkelling area and look for sea turtles among the reef life. Our team schedules the trip around the day’s sea conditions.', 'Duration confirmed on enquiry', array['Boat excursion', 'Local team support']::text[], 30, 'Per person, plus 10% service charge and 16% TGST', '00000000-0000-4000-8000-000000000022', 'published', false, 105),
  ('00000000-0000-4000-8000-000000000714', 'shark-safari', 'excursions', 'Shark safari', 'Discover a wilder side of the reef on a guided ocean outing.', 'Venture out for the chance to observe sharks in their natural environment. The destination and timing depend on conditions, with safety and responsible viewing guiding the trip.', 'Duration confirmed on enquiry', array['Boat excursion', 'Local crew']::text[], 30, 'Per person, plus 10% service charge and 16% TGST', '00000000-0000-4000-8000-000000000011', 'published', false, 106),
  ('00000000-0000-4000-8000-000000000715', 'sunset-fishing', 'excursions', 'Sunset fishing', 'Try Maldivian fishing as the sky changes colour over the atoll.', 'Head out by boat in the cooler evening light and enjoy a classic island experience on the water. Availability and departure time are confirmed on enquiry.', 'Evening', array['Sunset boat outing', 'Fishing session with local crew']::text[], 35, 'Per person, plus 10% service charge and 16% TGST', '00000000-0000-4000-8000-000000000043', 'published', false, 107),
  ('00000000-0000-4000-8000-000000000716', 'sandbank-picnic', 'excursions', 'Sandbank picnic', 'Escape to a tiny sweep of white sand surrounded by turquoise.', 'Make the lagoon your backdrop for a memorable sandbank picnic. Swim, unwind and enjoy that wonderfully castaway feeling before the boat ride back to Huraa.', 'Duration confirmed on enquiry', array['Sandbank boat excursion', 'Picnic outing']::text[], 40, 'Per person, plus 10% service charge and 16% TGST', '00000000-0000-4000-8000-000000000009', 'published', false, 108),
  ('00000000-0000-4000-8000-000000000717', 'half-day-picnic', 'excursions', 'Half-day picnic', 'Give the lagoon half a day and let island time take over.', 'Stretch the experience into a half-day picnic with time to swim, relax and enjoy the scenery. Share the outing as a couple and make the water your day’s main event.', 'Half day', array['Half-day boat outing', 'Picnic experience']::text[], 40, 'Per couple, plus 10% service charge and 16% TGST', '00000000-0000-4000-8000-000000000025', 'published', false, 109),
  ('00000000-0000-4000-8000-000000000718', 'dolphin-cruise', 'excursions', 'Dolphin cruise', 'Cruise the atoll in search of dolphins in open water.', 'Take to the boat for the chance to watch dolphins travelling and playing around the atoll. Sightings depend on nature, but the ocean views make the journey worthwhile.', 'Duration confirmed on enquiry', array['Dolphin-watching cruise', 'Local crew']::text[], 80, 'Per person, plus 10% service charge and 16% TGST', '00000000-0000-4000-8000-000000000047', 'published', false, 110)
on conflict (id) do nothing;

-- menu_items
insert into public.menu_items (id, category, name, description, price, dietary, status, is_demo, sort) values
  ('00000000-0000-4000-8000-000000000801', 'Breakfast', 'Mas huni & roshi (demo)', 'Demo menu item — tuna, coconut, onion and chilli with warm flatbread.', null, array[]::text[], 'published', true, 1),
  ('00000000-0000-4000-8000-000000000802', 'Breakfast', 'Fresh fruit plate (demo)', 'Demo menu item — seasonal tropical fruit.', null, array['Vegan']::text[], 'published', true, 2),
  ('00000000-0000-4000-8000-000000000803', 'Mains', 'Island fish curry (demo)', 'Demo menu item — replace with the real menu.', null, array[]::text[], 'published', true, 3),
  ('00000000-0000-4000-8000-000000000804', 'Mains', 'Grilled catch of the day (demo)', 'Demo menu item — replace with the real menu.', null, array['Gluten free']::text[], 'published', true, 4),
  ('00000000-0000-4000-8000-000000000805', 'Mains', 'Vegetable curry (demo)', 'Demo menu item — replace with the real menu.', null, array['Vegetarian']::text[], 'published', true, 5),
  ('00000000-0000-4000-8000-000000000806', 'Drinks', 'Fresh coconut (demo)', 'Demo menu item.', null, array['Vegan']::text[], 'published', true, 6)
on conflict (id) do nothing;

-- gallery_items
insert into public.gallery_items (id, gallery_key, media_id, position, caption, status) values
  ('00000000-0000-4000-8000-000000000901', 'huraa', '00000000-0000-4000-8000-000000000026', 1, null, 'published'),
  ('00000000-0000-4000-8000-000000000902', 'huraa', '00000000-0000-4000-8000-000000000024', 2, null, 'published'),
  ('00000000-0000-4000-8000-000000000903', 'huraa', '00000000-0000-4000-8000-000000000035', 3, null, 'published'),
  ('00000000-0000-4000-8000-000000000904', 'huraa', '00000000-0000-4000-8000-000000000033', 4, null, 'published'),
  ('00000000-0000-4000-8000-000000000905', 'huraa', '00000000-0000-4000-8000-000000000049', 5, null, 'published'),
  ('00000000-0000-4000-8000-000000000906', 'huraa', '00000000-0000-4000-8000-000000000042', 6, null, 'published'),
  ('00000000-0000-4000-8000-000000000907', 'huraa', '00000000-0000-4000-8000-000000000034', 7, null, 'published'),
  ('00000000-0000-4000-8000-000000000908', 'huraa', '00000000-0000-4000-8000-000000000045', 8, null, 'published'),
  ('00000000-0000-4000-8000-000000000910', 'restaurant', '00000000-0000-4000-8000-000000000012', 1, null, 'published'),
  ('00000000-0000-4000-8000-000000000911', 'restaurant', '00000000-0000-4000-8000-000000000015', 2, null, 'published'),
  ('00000000-0000-4000-8000-000000000912', 'restaurant', '00000000-0000-4000-8000-000000000013', 3, null, 'published'),
  ('00000000-0000-4000-8000-000000000913', 'restaurant', '00000000-0000-4000-8000-000000000014', 4, null, 'published'),
  ('00000000-0000-4000-8000-000000000920', 'gallery', '00000000-0000-4000-8000-000000000023', 1, null, 'published'),
  ('00000000-0000-4000-8000-000000000921', 'gallery', '00000000-0000-4000-8000-000000000021', 2, null, 'published'),
  ('00000000-0000-4000-8000-000000000922', 'gallery', '00000000-0000-4000-8000-000000000026', 3, null, 'published'),
  ('00000000-0000-4000-8000-000000000923', 'gallery', '00000000-0000-4000-8000-000000000024', 4, null, 'published'),
  ('00000000-0000-4000-8000-000000000924', 'gallery', '00000000-0000-4000-8000-000000000022', 5, null, 'published'),
  ('00000000-0000-4000-8000-000000000925', 'gallery', '00000000-0000-4000-8000-000000000035', 6, null, 'published'),
  ('00000000-0000-4000-8000-000000000926', 'gallery', '00000000-0000-4000-8000-000000000046', 7, null, 'published'),
  ('00000000-0000-4000-8000-000000000927', 'gallery', '00000000-0000-4000-8000-000000000025', 8, null, 'published'),
  ('00000000-0000-4000-8000-000000000928', 'gallery', '00000000-0000-4000-8000-000000000033', 9, null, 'published'),
  ('00000000-0000-4000-8000-000000000929', 'gallery', '00000000-0000-4000-8000-000000000043', 10, null, 'published'),
  ('00000000-0000-4000-8000-000000000950', 'gallery', '00000000-0000-4000-8000-000000000027', 11, null, 'published'),
  ('00000000-0000-4000-8000-000000000951', 'gallery', '00000000-0000-4000-8000-000000000028', 12, null, 'published'),
  ('00000000-0000-4000-8000-000000000952', 'gallery', '00000000-0000-4000-8000-000000000029', 13, null, 'published'),
  ('00000000-0000-4000-8000-000000000953', 'gallery', '00000000-0000-4000-8000-000000000030', 14, null, 'published'),
  ('00000000-0000-4000-8000-000000000954', 'gallery', '00000000-0000-4000-8000-000000000031', 15, null, 'published'),
  ('00000000-0000-4000-8000-000000000955', 'gallery', '00000000-0000-4000-8000-000000000032', 16, null, 'published'),
  ('00000000-0000-4000-8000-000000000956', 'gallery', '00000000-0000-4000-8000-000000000034', 17, null, 'published'),
  ('00000000-0000-4000-8000-000000000957', 'gallery', '00000000-0000-4000-8000-000000000049', 18, null, 'published'),
  ('00000000-0000-4000-8000-000000000958', 'gallery', '00000000-0000-4000-8000-000000000044', 19, null, 'published'),
  ('00000000-0000-4000-8000-000000000959', 'gallery', '00000000-0000-4000-8000-000000000042', 20, null, 'published'),
  ('00000000-0000-4000-8000-000000000960', 'gallery', '00000000-0000-4000-8000-000000000037', 21, null, 'published'),
  ('00000000-0000-4000-8000-000000000961', 'gallery', '00000000-0000-4000-8000-000000000048', 22, null, 'published'),
  ('00000000-0000-4000-8000-000000000930', 'guesthouse:00000000-0000-4000-8000-000000000101', '00000000-0000-4000-8000-000000000016', 1, null, 'published'),
  ('00000000-0000-4000-8000-000000000931', 'guesthouse:00000000-0000-4000-8000-000000000101', '00000000-0000-4000-8000-000000000017', 2, null, 'published'),
  ('00000000-0000-4000-8000-000000000932', 'guesthouse:00000000-0000-4000-8000-000000000101', '00000000-0000-4000-8000-000000000003', 3, null, 'published'),
  ('00000000-0000-4000-8000-000000000933', 'guesthouse:00000000-0000-4000-8000-000000000102', '00000000-0000-4000-8000-000000000018', 1, null, 'published'),
  ('00000000-0000-4000-8000-000000000934', 'guesthouse:00000000-0000-4000-8000-000000000102', '00000000-0000-4000-8000-000000000017', 2, null, 'published'),
  ('00000000-0000-4000-8000-000000000935', 'guesthouse:00000000-0000-4000-8000-000000000102', '00000000-0000-4000-8000-000000000004', 3, null, 'published'),
  ('00000000-0000-4000-8000-000000000940', 'surf:00000000-0000-4000-8000-000000000501', '00000000-0000-4000-8000-000000000005', 1, null, 'published'),
  ('00000000-0000-4000-8000-000000000941', 'surf:00000000-0000-4000-8000-000000000501', '00000000-0000-4000-8000-000000000006', 2, null, 'published'),
  ('00000000-0000-4000-8000-000000000942', 'surf:00000000-0000-4000-8000-000000000501', '00000000-0000-4000-8000-000000000007', 3, null, 'published'),
  ('00000000-0000-4000-8000-000000000943', 'surf:00000000-0000-4000-8000-000000000502', '00000000-0000-4000-8000-000000000006', 1, null, 'published'),
  ('00000000-0000-4000-8000-000000000944', 'surf:00000000-0000-4000-8000-000000000502', '00000000-0000-4000-8000-000000000005', 2, null, 'published')
on conflict (id) do nothing;

