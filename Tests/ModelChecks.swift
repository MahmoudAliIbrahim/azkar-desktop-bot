let suite = UUID().uuidString
let prefs = UserDefaults(suiteName: suite)!
defer { prefs.removePersistentDomain(forName: suite) }
let m = ReminderModel(defaults: prefs)
precondition(m.opacity == 1 && m.library.count == adhkar.count)
let item = Dhikr(customID: UUID(), text: "ذكر", source: "")
m.saveCustom(item)
m.toggleFavorite(item)
m.toggleFavorite(adhkar[0])
m.opacity = 0.55
m.companionColor = Color(red: 0.72, green: 0.62, blue: 0.95)
for _ in adhkar { m.next() }
precondition(m.dhikr.id == item.id)
m.saveCustom(Dhikr(customID: item.customID, text: "تعديل", source: "مصدر"))
precondition(m.dhikr.text == "تعديل")
let restored = ReminderModel(defaults: prefs)
precondition(restored.favorites == [item.id, adhkar[0].id])
precondition(restored.custom.first?.source == "مصدر" && restored.opacity == 0.55)
precondition(abs(NSColor(restored.companionColor).usingColorSpace(.sRGB)!.redComponent - 0.72) < 0.001)
m.deleteCustom(item)
precondition(m.dhikr.id == adhkar[0].id)
m.complete()
precondition(m.smiling && !m.isBubbleVisible)
let final = ReminderModel(defaults: prefs)
precondition(final.custom.isEmpty && final.favorites == [adhkar[0].id])
print("Model checks passed")
let date = ISO8601DateFormatter().date(from:"2026-12-21T12:00:00Z")!
var plan = DailyPlan()
let times = plan.times(date)
let formatter = DateFormatter()
formatter.timeZone = TimeZone(identifier: "Africa/Cairo")
formatter.dateFormat = "HH:mm"
print(times.map { formatter.string(from: $0) })
precondition(plan.due(at: times[0]) == nil)
plan.prayers = true
plan.lead = 5
plan.morning = true
plan.evening = true
for time in times {
    for delta in [0.0,-300] {
        guard case .prayer = plan.due(at: time.addingTimeInterval(delta)) else { fatalError() }
    }
}
let morning = times[0].addingTimeInterval(900)
guard case .invite(.morning) = plan.due(at: morning),
      case .invite(.evening) = plan.due(at: times[2].addingTimeInterval(900)) else { fatalError() }
plan.sunset = true
guard case .invite(.evening) = plan.due(at: times[3].addingTimeInterval(900)) else { fatalError() }
m.plan = plan
m.soundEnabled = false
m.quietEnabled = true
m.quietStart = 0
m.quietEnd = 0
m.dailyTick(times[0])
precondition(m.notice == nil)
m.quietEnabled = false
m.dailyTick(morning)
guard case .invite = m.notice else { fatalError() }
m.begin(.morning)
m.dailyTick(times[1])
for _ in 0..<DailyNotice.readings(.morning).reduce(0, { $0 + $1.count }) {
    guard case .session = m.notice else { fatalError("Finished early") }
    m.countReading()
}
guard case .finished = m.notice else { fatalError() }
m.complete()
m.togglePause()
m.dailyTick(times[2])
precondition(m.notice == nil)
m.togglePause()
m.snooze()
m.dailyTick(times[3])
precondition(m.notice == nil)
precondition(ReminderModel(defaults: prefs).plan.sunset)
for i in DailyPlan.cities.indices {
    plan.city = i
    for day in stride(from: 0, to: 365, by: 7) {
        let schedule = plan.times(date.addingTimeInterval(Double(day)*86400))
        precondition(schedule == schedule.sorted() && Set(schedule).count == 5)
    }
}
print("Daily checks passed")

m.cancelSnooze()
m.begin(.morning)
m.countReading()
let spokenStep = m.speechRevision
m.countReading()
precondition(m.speechRevision == spokenStep)
m.countReading(advance: true)
precondition(m.speechRevision == spokenStep + 1)
for left in [true, false] {
    for height in [92.0, 94, 102, 108, 124, 210] {
        let rect = CGRect(x: 0, y: 0, width: 190, height: height)
        let bounds = SpeechOutline(tailOnLeft: left, faceHeight: 52).path(in: rect).boundingRect
        precondition(bounds.minX == (left ? -10 : 0) && bounds.width == 200)
    }
}
print("Speech checks passed")

let testSuite = UUID().uuidString
let local = UserDefaults(suiteName: testSuite)!
defer { local.removePersistentDomain(forName: testSuite) }
let shuffled = ReminderModel(defaults: local)
shuffled.options.shuffle = true
var visited = Set([shuffled.dhikr.id])
for _ in 1..<15 {
    shuffled.next()
    precondition(visited.insert(shuffled.dhikr.id).inserted)
}
let resumed = ReminderModel(defaults: local)
precondition(resumed.dhikr.id == shuffled.dhikr.id)
for _ in 15..<adhkar.count {
    resumed.next()
    precondition(visited.insert(resumed.dhikr.id).inserted)
}
let lastID = resumed.dhikr.id
resumed.next()
precondition(resumed.dhikr.id != lastID)
resumed.complete()
resumed.toggleTasbih()
resumed.tapBot()
resumed.tapBot()
precondition(resumed.taps == 2 && resumed.totals.taps == 2)
resumed.toggleTasbih()
resumed.begin(.bedtime)
resumed.countReading()
let night = ReminderModel(defaults: local)
guard case .session(.bedtime, 0, 1) = night.notice else { fatalError("Failed to resume") }
for _ in 0..<100 { night.countReading() }
guard case .finished = night.notice else { fatalError() }
precondition(night.totals.sessions == 1 && night.totals.reminders == 1)
night.options.friday = true
night.options.bedtime = true
var utc = Calendar(identifier: .gregorian)
utc.timeZone = TimeZone(secondsFromGMT: 0)!
let friday = ISO8601DateFormatter().date(from: "2026-12-25T10:00:00Z")!
guard case .prayer = night.options.extra(at: friday, calendar: utc),
      case .invite(.bedtime) = night.options.extra(at: friday.addingTimeInterval(41400), calendar: utc)
else { fatalError() }
precondition(night.options.extra(at: friday.addingTimeInterval(86400), calendar: utc) == nil)
night.options.resume = false
night.options.progress = false
night.complete()
let clean = ReminderModel(defaults: local)
precondition(clean.dhikr.id == adhkar[0].id && clean.totals.taps == 0)
print("Shuffle, resume, totals, tasbih and schedule checks passed")
clean.begin(.bedtime)
clean.countReading()
clean.toggleTasbih()
clean.tapBot()
clean.toggleTasbih()
guard case .session(.bedtime, 0, 1) = clean.notice else { fatalError("Lost session during tasbih") }
clean.setBubbleVisible(false)
clean.plan = plan
clean.soundEnabled = false
clean.suppressed = true
clean.dailyTick(times[0])
precondition(clean.notice == nil)
print("Session interruption and suppressed alerts passed")

let dawn = DailyNotice.readings(.morning), dusk = DailyNotice.readings(.evening)
precondition(dawn.count == 24 && dusk.count == 22)
precondition(!dawn.contains { $0.text.contains("اللَّيْلَةِ") } && !dusk.contains { $0.text.contains("هَذَا الْيَوْمِ") })
for list in [dawn, dusk] {
    precondition(Set(list.map(\.text)).count == list.count)
    precondition(list.allSatisfy { !$0.text.isEmpty && $0.count > 0 && !$0.source.isEmpty })
}
clean.options.resume = true
clean.begin(.evening)
clean.countReading(advance: true)
let sized = clean.bubbleWindowSize.height
clean.setBubbleVisible(false)
precondition(sized > clean.bubbleWindowSize.height)
clean.begin(.evening)
clean.countReading(advance: true)
guard case .session(.evening, 1, 0) = ReminderModel(defaults: local).notice else { fatalError("Failed to resume evening") }
var stale = try! JSONDecoder().decode(ReadingPosition.self, from: local.data(forKey: "readingPosition")!)
stale.text = nil
local.set(try! JSONEncoder().encode(stale), forKey: "readingPosition")
precondition(ReminderModel(defaults: local).notice == nil)
print("Morning and evening content checks passed")
