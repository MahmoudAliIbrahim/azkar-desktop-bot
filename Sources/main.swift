import AppKit
import ServiceManagement
import SwiftUI

struct Dhikr: Identifiable, Codable {
    var customID: UUID? = nil
    var id: String { customID?.uuidString ?? text }
    let text: String
    let source: String
}

private let adhkar = [
    Dhikr(text: "سُبْحَانَ اللَّهِ وَبِحَمْدِهِ", source: "صحيح البخاري ٦٤٠٦"),
    Dhikr(text: "الْحَمْدُ لِلَّهِ", source: "صحيح مسلم ٢١٣٧"),
    Dhikr(text: "لَا إِلَٰهَ إِلَّا اللَّهُ", source: "صحيح مسلم ٢١٣٧"),
    Dhikr(text: "اللَّهُ أَكْبَرُ", source: "صحيح مسلم ٢١٣٧"),
    Dhikr(text: "أَسْتَغْفِرُ اللَّهَ وَأَتُوبُ إِلَيْهِ", source: "صحيح البخاري ٦٣٠٧"),
    Dhikr(text: "لَا حَوْلَ وَلَا قُوَّةَ إِلَّا بِاللَّهِ", source: "صحيح البخاري ٦٣٨٤"),
    Dhikr(text: "اللَّهُمَّ صَلِّ وَسَلِّمْ عَلَى نَبِيِّنَا مُحَمَّدٍ", source: "الصلاة على النبي: الأحزاب ٥٦"),
    Dhikr(text: "سُبْحَانَ اللَّهِ وَالْحَمْدُ لِلَّهِ وَلَا إِلَٰهَ إِلَّا اللَّهُ وَاللَّهُ أَكْبَرُ", source: "صحيح مسلم ٢١٣٧"),
    Dhikr(text: "سُبْحَانَ اللَّهِ وَبِحَمْدِهِ، سُبْحَانَ اللَّهِ الْعَظِيمِ", source: "صحيح البخاري ٦٤٠٦"),
    Dhikr(text: "اللَّهُمَّ أَعِنِّي عَلَى ذِكْرِكَ وَشُكْرِكَ وَحُسْنِ عِبَادَتِكَ", source: "سنن أبي داود ١٥٢٢"),
    Dhikr(text: "رَبِّ زِدْنِي عِلْمًا", source: "سورة طه ١١٤"),
    Dhikr(text: "رَبَّنَا آتِنَا فِي الدُّنْيَا حَسَنَةً وَفِي الْآخِرَةِ حَسَنَةً وَقِنَا عَذَابَ النَّارِ", source: "سورة البقرة ٢٠١"),
    Dhikr(text: "رَبَّنَا تَقَبَّلْ مِنَّا إِنَّكَ أَنْتَ السَّمِيعُ الْعَلِيمُ", source: "سورة البقرة ١٢٧"),
    Dhikr(text: "رَبِّ اشْرَحْ لِي صَدْرِي وَيَسِّرْ لِي أَمْرِي", source: "سورة طه ٢٥–٢٦"),
    Dhikr(text: "حَسْبُنَا اللَّهُ وَنِعْمَ الْوَكِيلُ", source: "سورة آل عمران ١٧٣"),
    Dhikr(text: "رَبِّ اغْفِرْ وَارْحَمْ وَأَنْتَ خَيْرُ الرَّاحِمِينَ", source: "سورة المؤمنون ١١٨"),
    Dhikr(text: "رَبِّ إِنِّي لِمَا أَنْزَلْتَ إِلَيَّ مِنْ خَيْرٍ فَقِيرٌ", source: "سورة القصص ٢٤"),
    Dhikr(text: "لَا إِلَٰهَ إِلَّا أَنْتَ سُبْحَانَكَ إِنِّي كُنْتُ مِنَ الظَّالِمِينَ", source: "سورة الأنبياء ٨٧"),
    Dhikr(text: "رَبِّ ارْحَمْهُمَا كَمَا رَبَّيَانِي صَغِيرًا", source: "سورة الإسراء ٢٤"),
    Dhikr(text: "وَأُفَوِّضُ أَمْرِي إِلَى اللَّهِ إِنَّ اللَّهَ بَصِيرٌ بِالْعِبَادِ", source: "سورة غافر ٤٤"),
    Dhikr(text: "رَبَّنَا آتِنَا مِنْ لَدُنْكَ رَحْمَةً وَهَيِّئْ لَنَا مِنْ أَمْرِنَا رَشَدًا", source: "سورة الكهف ١٠"),
    Dhikr(text: "رَبِّ هَبْ لِي حُكْمًا وَأَلْحِقْنِي بِالصَّالِحِينَ", source: "سورة الشعراء ٨٣"),
    Dhikr(text: "حَسْبِيَ اللَّهُ لَا إِلَٰهَ إِلَّا هُوَ عَلَيْهِ تَوَكَّلْتُ وَهُوَ رَبُّ الْعَرْشِ الْعَظِيمِ", source: "سورة التوبة ١٢٩"),
    Dhikr(text: "رَبَّنَا اغْفِرْ لِي وَلِوَالِدَيَّ وَلِلْمُؤْمِنِينَ يَوْمَ يَقُومُ الْحِسَابُ", source: "سورة إبراهيم ٤١"),
    Dhikr(text: "أَنِّي مَسَّنِيَ الضُّرُّ وَأَنْتَ أَرْحَمُ الرَّاحِمِينَ", source: "سورة الأنبياء ٨٣"),
    Dhikr(text: "رَبِّ هَبْ لِي مِنَ الصَّالِحِينَ", source: "سورة الصافات ١٠٠"),
    Dhikr(text: "وَمَا تَوْفِيقِي إِلَّا بِاللَّهِ عَلَيْهِ تَوَكَّلْتُ وَإِلَيْهِ أُنِيبُ", source: "سورة هود ٨٨"),
    Dhikr(text: "رَبَّنَا ظَلَمْنَا أَنْفُسَنَا وَإِنْ لَمْ تَغْفِرْ لَنَا وَتَرْحَمْنَا لَنَكُونَنَّ مِنَ الْخَاسِرِينَ", source: "سورة الأعراف ٢٣"),
    Dhikr(text: "رَبَّنَا هَبْ لَنَا مِنْ أَزْوَاجِنَا وَذُرِّيَّاتِنَا قُرَّةَ أَعْيُنٍ وَاجْعَلْنَا لِلْمُتَّقِينَ إِمَامًا", source: "سورة الفرقان ٧٤"),
    Dhikr(text: "رَبَّنَا لَا تُزِغْ قُلُوبَنَا بَعْدَ إِذْ هَدَيْتَنَا وَهَبْ لَنَا مِنْ لَدُنْكَ رَحْمَةً إِنَّكَ أَنْتَ الْوَهَّابُ", source: "سورة آل عمران ٨")
]

enum CompanionCorner: String, CaseIterable {
    case topRight, topLeft, bottomRight, bottomLeft

    var title: String {
        switch self {
        case .topRight: return "أعلى اليمين"
        case .topLeft: return "أعلى اليسار"
        case .bottomRight: return "أسفل اليمين"
        case .bottomLeft: return "أسفل اليسار"
        }
    }
}

struct DailyPlan: Codable {
    static let cities: [(name: String, lat: Double, lon: Double)] = [
        ("القاهرة",30.0444,31.2357), ("الجيزة",30.0131,31.2089),
        ("الإسكندرية",31.2001,29.9187), ("المنصورة",31.04,31.38),
        ("طنطا",30.79,31.00), ("أسيوط",27.18,31.18), ("أسوان",24.09,32.90),
        ("مكة المكرمة",21.42,39.83), ("المدينة المنورة",24.47,39.61),
        ("الرياض",24.71,46.68), ("دبي",25.20,55.27), ("عمّان",31.95,35.93)
    ]
    static let names = ["الفجر","الظهر","العصر","المغرب","العشاء"]
    var city = 0
    var egypt = true
    var hanafi = false
    var prayers = false
    var lead = 0
    var morning = false
    var evening = false
    var sunset = false
    var delay = 15
    var enabled: Bool { prayers || morning || evening }

    // Solar coordinates at approximate local noon. Return absolute instants,
    // so the system time zone handles daylight saving at each prayer.
    func times(_ date: Date) -> [Date] {
        let place = Self.cities[city]
        let rad = Double.pi / 180
        let day = floor((date.timeIntervalSince1970 + place.lon * 240) / 86400)
        let d = day - 10957 - place.lon / 360
        let anomaly = (357.529 + 0.98560028 * d) * rad
        let mean = 280.459 + 0.98564736 * d
        let longitude = (mean + 1.915 * sin(anomaly) + 0.020 * sin(2 * anomaly)) * rad
        let tilt = (23.439 - 0.00000036 * d) * rad
        let ra = atan2(cos(tilt) * sin(longitude), cos(longitude)) / rad
        let equation = (mean - ra).remainder(dividingBy: 360)
        let noon = day * 86400 + 43200 - 240 * (place.lon + equation)
        let dec = asin(sin(tilt) * sin(longitude))
        let lat = place.lat * rad
        func offset(_ altitude: Double) -> Double {
            let ratio = (sin(altitude * rad) - sin(lat) * sin(dec)) / (cos(lat) * cos(dec))
            return acos(ratio) / rad * 240
        }
        let asr = atan(1 / ((hanafi ? 2.0 : 1.0) + tan(abs(lat - dec)))) / rad
        return [-offset(egypt ? -19.5 : -18), 0, offset(asr), offset(-0.833),
                offset(egypt ? -17.5 : -17)].map {
            Date(timeIntervalSince1970: ((noon + $0) / 60).rounded() * 60)
        }
    }

    func countdown(_ date: Date) -> String {
        let today = times(date)
        let i = today.firstIndex { $0 > date } ?? 0
        let next = today[i] > date ? today[i] : times(date.addingTimeInterval(86400))[0]
        let mins = Int(ceil(next.timeIntervalSince(date) / 60))
        return Self.names[i] + String(format: " %d:%02d", mins / 60, mins % 60)
    }

    func due(at date: Date) -> DailyNotice? {
        let schedule = times(date)
        func matches(_ i: Int, _ minutes: Int) -> Bool {
            (0..<60).contains(date.timeIntervalSince(schedule[i]) - Double(minutes * 60))
        }
        if prayers {
            for i in schedule.indices {
                if matches(i, 0) { return .prayer("حان وقت صلاة " + Self.names[i]) }
                if lead > 0 && matches(i, -lead) { return .prayer("بقي \(lead) دقائق على صلاة " + Self.names[i]) }
            }
        }
        if morning && matches(0, delay) { return .invite(.morning) }
        if evening && matches(sunset ? 3 : 2, delay) { return .invite(.evening) }
        return nil
    }
}

enum Routine: String {
    case morning = "أذكار الصباح", evening = "أذكار المساء", bedtime = "أذكار النوم"
}

enum DailyNotice {
    case prayer(String), invite(Routine), session(Routine, Int, Int), finished
    static func readings(_ routine: Routine) -> [(text: String, count: Int, source: String)] {
        if routine == .bedtime {
            return [("سُبْحَانَ اللَّهِ", 33, "البخاري ٥٣٦٢"),
                    ("الْحَمْدُ لِلَّهِ", 33, "البخاري ٥٣٦٢"),
                    ("اللَّهُ أَكْبَرُ", 34, "البخاري ٥٣٦٢"),
                    ("بِاسْمِكَ اللَّهُمَّ أَمُوتُ وَأَحْيَا", 1, "البخاري ٦٣٢٤")]
        }
        return daily(morning: routine == .morning)
    }

    // Follows the morning and evening chapter of Hisn al-Muslim.
    private static func daily(morning: Bool) -> [(text: String, count: Int, source: String)] {
        let tahlil = "لَا إِلَٰهَ إِلَّا اللَّهُ وَحْدَهُ لَا شَرِيكَ لَهُ، لَهُ الْمُلْكُ وَلَهُ الْحَمْدُ، وَهُوَ عَلَى كُلِّ شَيْءٍ قَدِيرٌ"
        var items: [(text: String, count: Int, source: String)] = [
            ("أَعُوذُ بِاللَّهِ مِنَ الشَّيْطَانِ الرَّجِيمِ\nاللَّهُ لَا إِلَٰهَ إِلَّا هُوَ الْحَيُّ الْقَيُّومُ ۚ لَا تَأْخُذُهُ سِنَةٌ وَلَا نَوْمٌ ۚ لَهُ مَا فِي السَّمَاوَاتِ وَمَا فِي الْأَرْضِ ۗ مَنْ ذَا الَّذِي يَشْفَعُ عِنْدَهُ إِلَّا بِإِذْنِهِ ۚ يَعْلَمُ مَا بَيْنَ أَيْدِيهِمْ وَمَا خَلْفَهُمْ ۖ وَلَا يُحِيطُونَ بِشَيْءٍ مِنْ عِلْمِهِ إِلَّا بِمَا شَاءَ ۚ وَسِعَ كُرْسِيُّهُ السَّمَاوَاتِ وَالْأَرْضَ ۖ وَلَا يَئُودُهُ حِفْظُهُمَا ۚ وَهُوَ الْعَلِيُّ الْعَظِيمُ", 1, "آية الكرسي: البقرة ٢٥٥"),
            ("بِسْمِ اللَّهِ الرَّحْمَٰنِ الرَّحِيمِ\nقُلْ هُوَ اللَّهُ أَحَدٌ ۝ اللَّهُ الصَّمَدُ ۝ لَمْ يَلِدْ وَلَمْ يُولَدْ ۝ وَلَمْ يَكُنْ لَهُ كُفُوًا أَحَدٌ", 3, "سورة الإخلاص · أبو داود ٥٠٨٢"),
            ("بِسْمِ اللَّهِ الرَّحْمَٰنِ الرَّحِيمِ\nقُلْ أَعُوذُ بِرَبِّ الْفَلَقِ ۝ مِنْ شَرِّ مَا خَلَقَ ۝ وَمِنْ شَرِّ غَاسِقٍ إِذَا وَقَبَ ۝ وَمِنْ شَرِّ النَّفَّاثَاتِ فِي الْعُقَدِ ۝ وَمِنْ شَرِّ حَاسِدٍ إِذَا حَسَدَ", 3, "سورة الفلق · أبو داود ٥٠٨٢"),
            ("بِسْمِ اللَّهِ الرَّحْمَٰنِ الرَّحِيمِ\nقُلْ أَعُوذُ بِرَبِّ النَّاسِ ۝ مَلِكِ النَّاسِ ۝ إِلَٰهِ النَّاسِ ۝ مِنْ شَرِّ الْوَسْوَاسِ الْخَنَّاسِ ۝ الَّذِي يُوَسْوِسُ فِي صُدُورِ النَّاسِ ۝ مِنَ الْجِنَّةِ وَالنَّاسِ", 3, "سورة الناس · أبو داود ٥٠٨٢"),
            (morning
                ? "أَصْبَحْنَا وَأَصْبَحَ الْمُلْكُ لِلَّهِ، وَالْحَمْدُ لِلَّهِ، لَا إِلَٰهَ إِلَّا اللَّهُ وَحْدَهُ لَا شَرِيكَ لَهُ، لَهُ الْمُلْكُ وَلَهُ الْحَمْدُ وَهُوَ عَلَى كُلِّ شَيْءٍ قَدِيرٌ، رَبِّ أَسْأَلُكَ خَيْرَ مَا فِي هَذَا الْيَوْمِ وَخَيْرَ مَا بَعْدَهُ، وَأَعُوذُ بِكَ مِنْ شَرِّ مَا فِي هَذَا الْيَوْمِ وَشَرِّ مَا بَعْدَهُ، رَبِّ أَعُوذُ بِكَ مِنَ الْكَسَلِ وَسُوءِ الْكِبَرِ، رَبِّ أَعُوذُ بِكَ مِنْ عَذَابٍ فِي النَّارِ وَعَذَابٍ فِي الْقَبْرِ"
                : "أَمْسَيْنَا وَأَمْسَى الْمُلْكُ لِلَّهِ، وَالْحَمْدُ لِلَّهِ، لَا إِلَٰهَ إِلَّا اللَّهُ وَحْدَهُ لَا شَرِيكَ لَهُ، لَهُ الْمُلْكُ وَلَهُ الْحَمْدُ وَهُوَ عَلَى كُلِّ شَيْءٍ قَدِيرٌ، رَبِّ أَسْأَلُكَ خَيْرَ مَا فِي هَذِهِ اللَّيْلَةِ وَخَيْرَ مَا بَعْدَهَا، وَأَعُوذُ بِكَ مِنْ شَرِّ مَا فِي هَذِهِ اللَّيْلَةِ وَشَرِّ مَا بَعْدَهَا، رَبِّ أَعُوذُ بِكَ مِنَ الْكَسَلِ وَسُوءِ الْكِبَرِ، رَبِّ أَعُوذُ بِكَ مِنْ عَذَابٍ فِي النَّارِ وَعَذَابٍ فِي الْقَبْرِ", 1, "مسلم ٢٧٢٣"),
            (morning
                ? "اللَّهُمَّ بِكَ أَصْبَحْنَا، وَبِكَ أَمْسَيْنَا، وَبِكَ نَحْيَا، وَبِكَ نَمُوتُ، وَإِلَيْكَ النُّشُورُ"
                : "اللَّهُمَّ بِكَ أَمْسَيْنَا، وَبِكَ أَصْبَحْنَا، وَبِكَ نَحْيَا، وَبِكَ نَمُوتُ، وَإِلَيْكَ الْمَصِيرُ", 1, "الترمذي ٣٣٩١"),
            ("اللَّهُمَّ أَنْتَ رَبِّي لَا إِلَٰهَ إِلَّا أَنْتَ، خَلَقْتَنِي وَأَنَا عَبْدُكَ، وَأَنَا عَلَى عَهْدِكَ وَوَعْدِكَ مَا اسْتَطَعْتُ، أَعُوذُ بِكَ مِنْ شَرِّ مَا صَنَعْتُ، أَبُوءُ لَكَ بِنِعْمَتِكَ عَلَيَّ، وَأَبُوءُ بِذَنْبِي فَاغْفِرْ لِي فَإِنَّهُ لَا يَغْفِرُ الذُّنُوبَ إِلَّا أَنْتَ", 1, "سيد الاستغفار: البخاري ٦٣٠٦"),
            ("اللَّهُمَّ إِنِّي \(morning ? "أَصْبَحْتُ" : "أَمْسَيْتُ") أُشْهِدُكَ، وَأُشْهِدُ حَمَلَةَ عَرْشِكَ، وَمَلَائِكَتَكَ، وَجَمِيعَ خَلْقِكَ، أَنَّكَ أَنْتَ اللَّهُ لَا إِلَٰهَ إِلَّا أَنْتَ وَحْدَكَ لَا شَرِيكَ لَكَ، وَأَنَّ مُحَمَّدًا عَبْدُكَ وَرَسُولُكَ", 4, "أبو داود ٥٠٧١"),
            ("اللَّهُمَّ مَا \(morning ? "أَصْبَحَ" : "أَمْسَى") بِي مِنْ نِعْمَةٍ أَوْ بِأَحَدٍ مِنْ خَلْقِكَ فَمِنْكَ وَحْدَكَ لَا شَرِيكَ لَكَ، فَلَكَ الْحَمْدُ وَلَكَ الشُّكْرُ", 1, "أبو داود ٥٠٧٥"),
            ("اللَّهُمَّ عَافِنِي فِي بَدَنِي، اللَّهُمَّ عَافِنِي فِي سَمْعِي، اللَّهُمَّ عَافِنِي فِي بَصَرِي، لَا إِلَٰهَ إِلَّا أَنْتَ. اللَّهُمَّ إِنِّي أَعُوذُ بِكَ مِنَ الْكُفْرِ وَالْفَقْرِ، وَأَعُوذُ بِكَ مِنْ عَذَابِ الْقَبْرِ، لَا إِلَٰهَ إِلَّا أَنْتَ", 3, "أبو داود ٥٠٩٢"),
            ("حَسْبِيَ اللَّهُ لَا إِلَٰهَ إِلَّا هُوَ عَلَيْهِ تَوَكَّلْتُ وَهُوَ رَبُّ الْعَرْشِ الْعَظِيمِ", 7, "أبو داود ٥٠٨١"),
            ("اللَّهُمَّ إِنِّي أَسْأَلُكَ الْعَفْوَ وَالْعَافِيَةَ فِي الدُّنْيَا وَالْآخِرَةِ، اللَّهُمَّ إِنِّي أَسْأَلُكَ الْعَفْوَ وَالْعَافِيَةَ فِي دِينِي وَدُنْيَايَ وَأَهْلِي وَمَالِي، اللَّهُمَّ اسْتُرْ عَوْرَاتِي، وَآمِنْ رَوْعَاتِي، اللَّهُمَّ احْفَظْنِي مِنْ بَيْنِ يَدَيَّ، وَمِنْ خَلْفِي، وَعَنْ يَمِينِي، وَعَنْ شِمَالِي، وَمِنْ فَوْقِي، وَأَعُوذُ بِعَظَمَتِكَ أَنْ أُغْتَالَ مِنْ تَحْتِي", 1, "أبو داود ٥٠٧٤"),
            ("اللَّهُمَّ عَالِمَ الْغَيْبِ وَالشَّهَادَةِ، فَاطِرَ السَّمَاوَاتِ وَالْأَرْضِ، رَبَّ كُلِّ شَيْءٍ وَمَلِيكَهُ، أَشْهَدُ أَنْ لَا إِلَٰهَ إِلَّا أَنْتَ، أَعُوذُ بِكَ مِنْ شَرِّ نَفْسِي، وَمِنْ شَرِّ الشَّيْطَانِ وَشِرْكِهِ، وَأَنْ أَقْتَرِفَ عَلَى نَفْسِي سُوءًا، أَوْ أَجُرَّهُ إِلَى مُسْلِمٍ", 1, "الترمذي ٣٣٩٢"),
            ("بِسْمِ اللَّهِ الَّذِي لَا يَضُرُّ مَعَ اسْمِهِ شَيْءٌ فِي الْأَرْضِ وَلَا فِي السَّمَاءِ وَهُوَ السَّمِيعُ الْعَلِيمُ", 3, "أبو داود ٥٠٨٨"),
            ("رَضِيتُ بِاللَّهِ رَبًّا، وَبِالْإِسْلَامِ دِينًا، وَبِمُحَمَّدٍ ﷺ نَبِيًّا", 3, "الترمذي ٣٣٨٩"),
            ("يَا حَيُّ يَا قَيُّومُ بِرَحْمَتِكَ أَسْتَغِيثُ، أَصْلِحْ لِي شَأْنِي كُلَّهُ، وَلَا تَكِلْنِي إِلَى نَفْسِي طَرْفَةَ عَيْنٍ", 1, "الحاكم ١/٥٤٥"),
            (morning
                ? "أَصْبَحْنَا وَأَصْبَحَ الْمُلْكُ لِلَّهِ رَبِّ الْعَالَمِينَ، اللَّهُمَّ إِنِّي أَسْأَلُكَ خَيْرَ هَذَا الْيَوْمِ: فَتْحَهُ، وَنَصْرَهُ، وَنُورَهُ، وَبَرَكَتَهُ، وَهُدَاهُ، وَأَعُوذُ بِكَ مِنْ شَرِّ مَا فِيهِ وَشَرِّ مَا بَعْدَهُ"
                : "أَمْسَيْنَا وَأَمْسَى الْمُلْكُ لِلَّهِ رَبِّ الْعَالَمِينَ، اللَّهُمَّ إِنِّي أَسْأَلُكَ خَيْرَ هَذِهِ اللَّيْلَةِ: فَتْحَهَا، وَنَصْرَهَا، وَنُورَهَا، وَبَرَكَتَهَا، وَهُدَاهَا، وَأَعُوذُ بِكَ مِنْ شَرِّ مَا فِيهَا وَشَرِّ مَا بَعْدَهَا", 1, "أبو داود ٥٠٨٤"),
            ("\(morning ? "أَصْبَحْنَا" : "أَمْسَيْنَا") عَلَى فِطْرَةِ الْإِسْلَامِ، وَعَلَى كَلِمَةِ الْإِخْلَاصِ، وَعَلَى دِينِ نَبِيِّنَا مُحَمَّدٍ ﷺ، وَعَلَى مِلَّةِ أَبِينَا إِبْرَاهِيمَ، حَنِيفًا مُسْلِمًا وَمَا كَانَ مِنَ الْمُشْرِكِينَ", 1, "أحمد ١٥٣٦٠"),
            ("سُبْحَانَ اللَّهِ وَبِحَمْدِهِ", 100, "مسلم ٢٦٩٢"),
            morning ? (tahlil, 100, "البخاري ٣٢٩٣") : (tahlil, 10, "النسائي، عمل اليوم والليلة ٢٤")
        ]
        if morning {
            items += [
                ("سُبْحَانَ اللَّهِ وَبِحَمْدِهِ: عَدَدَ خَلْقِهِ، وَرِضَا نَفْسِهِ، وَزِنَةَ عَرْشِهِ، وَمِدَادَ كَلِمَاتِهِ", 3, "مسلم ٢٧٢٦"),
                ("اللَّهُمَّ إِنِّي أَسْأَلُكَ عِلْمًا نَافِعًا، وَرِزْقًا طَيِّبًا، وَعَمَلًا مُتَقَبَّلًا", 1, "ابن ماجه ٩٢٥"),
                ("أَسْتَغْفِرُ اللَّهَ وَأَتُوبُ إِلَيْهِ", 100, "مسلم ٢٧٠٢")
            ]
        } else {
            items.append(("أَعُوذُ بِكَلِمَاتِ اللَّهِ التَّامَّاتِ مِنْ شَرِّ مَا خَلَقَ", 3, "أحمد ٧٨٩٨"))
        }
        items.append(("اللَّهُمَّ صَلِّ وَسَلِّمْ عَلَى نَبِيِّنَا مُحَمَّدٍ", 10, "الطبراني · مجمع الزوائد ١٠/١٢٠"))
        return items
    }
}

private extension Optional where Wrapped == DailyNotice {
    var isSession: Bool {
        if case .session = self { return true }
        return false
    }
}

struct CompanionOptions: Codable {
    var shuffle = false
    var resume = true
    var progress = true
    var hideFullscreen = false
    var avoid = false
    var hoverPrayer = false
    var gestures = true
    var sleep = true
    var accessory = 0
    var glass = true
    var match = true
    var transitions = true
    var sparkle = true
    var friday = false
    var fridayMinute = 600
    var bedtime = false
    var bedMinute = 1290

    func extra(at date: Date, calendar: Calendar = .current) -> DailyNotice? {
        let parts = calendar.dateComponents([.weekday, .hour, .minute], from: date)
        let minute = (parts.hour ?? 0) * 60 + (parts.minute ?? 0)
        if bedtime && minute == bedMinute { return .invite(.bedtime) }
        if friday && parts.weekday == 6 && minute == fridayMinute {
            return .prayer("تذكير الجمعة: قراءة سورة الكهف والصلاة على النبي ﷺ")
        }
        return nil
    }
}

struct DailyTotals: Codable {
    var day = Date()
    var reminders = 0
    var sessions = 0
    var taps = 0
}

struct ReadingPosition: Codable {
    var current: String
    var seen: Set<String>
    var routine: String?
    var step = 0
    var count = 0
    // Guards against resuming on a different dhikr after the list changes.
    var text: String?
}

final class ReminderModel: ObservableObject {
    private var restoring = false
    @Published var options = CompanionOptions() {
        didSet {
            guard !restoring else { return }
            defaults.set(try? JSONEncoder().encode(options), forKey: "companionOptions")
            if options.shuffle != oldValue.shuffle { seen = [currentID] }
            savePosition()
            if !options.progress { totals = DailyTotals() }
            updateDailyClock()
            onOptionsChange?()
        }
    }
    @Published var totals = DailyTotals() {
        didSet { defaults.set(try? JSONEncoder().encode(totals), forKey: "dailyTotals") }
    }
    @Published var dragging = false
    @Published var landing = 0
    @Published var tasbih = false
    @Published var taps = 0
    var suppressed = false
    var onOptionsChange: (() -> Void)?
    private var seen: Set<String> = [adhkar[0].id]
    private var hasSchedule: Bool { plan.enabled || options.bedtime || options.friday }

    func record(_ key: WritableKeyPath<DailyTotals, Int>) {
        guard options.progress else { return }
        if !Calendar.current.isDateInToday(totals.day) { totals = DailyTotals() }
        totals[keyPath: key] += 1
    }

    private var interruptedSession: DailyNotice?

    func toggleTasbih() {
        if !tasbih, case .session = notice { interruptedSession = notice }
        tasbih.toggle()
        taps = 0
        if !tasbih, let interruptedSession {
            notice = interruptedSession
            self.interruptedSession = nil
            setBubbleVisible(true)
        } else {
            if tasbih && interruptedSession == nil { notice = nil }
            setBubbleVisible(tasbih)
        }
    }

    func tapBot() {
        if tasbih {
            taps += 1
            record(\.taps)
        } else {
            setBubbleVisible(!isBubbleVisible)
        }
    }

    private func savePosition() {
        guard !restoring else { return }
        guard options.resume else {
            defaults.removeObject(forKey: "readingPosition")
            return
        }
        var position = ReadingPosition(current: currentID, seen: seen)
        if case let .session(routine, step, count) = notice {
            position.routine = routine.rawValue
            position.step = step
            position.count = count
            position.text = DailyNotice.readings(routine)[step].text
        }
        defaults.set(try? JSONEncoder().encode(position), forKey: "readingPosition")
    }

    private func restorePosition() {
        restoring = true
        defer { restoring = false }
        if let data = defaults.data(forKey: "companionOptions"),
           let value = try? JSONDecoder().decode(CompanionOptions.self, from: data) {
            options = value
        }
        if let data = defaults.data(forKey: "dailyTotals"),
           let value = try? JSONDecoder().decode(DailyTotals.self, from: data),
           Calendar.current.isDateInToday(value.day) { totals = value }
        guard options.resume, let data = defaults.data(forKey: "readingPosition"),
              let saved = try? JSONDecoder().decode(ReadingPosition.self, from: data) else { return }
        if library.contains(where: { $0.id == saved.current }) { currentID = saved.current }
        seen = saved.seen.union([currentID])
        if let name = saved.routine, let routine = Routine(rawValue: name) {
            let readings = DailyNotice.readings(routine)
            if readings.indices.contains(saved.step), readings[saved.step].text == saved.text,
               (0..<readings[saved.step].count).contains(saved.count) {
                notice = .session(routine, saved.step, saved.count)
            }
        }
    }


    @Published var plan = DailyPlan() {
        didSet {
            defaults.set(try? JSONEncoder().encode(plan), forKey: "dailyPlan")
            updateDailyClock()
        }
    }
    @Published var notice: DailyNotice? {
        didSet {
            savePosition()
            if isBubbleVisible && inSession != oldValue.isSession { onLayoutChange?() }
        }
    }
    private var inSession: Bool { notice.isSession }
    var onCountdown: ((String) -> Void)?
    private var dailyTimer: Timer?
    private var later: (Routine, Date)?
    private var lastDailyMinute: Int?
    private var lastAlert: Date?

    func updateDailyClock() {
        dailyTimer?.invalidate()
        if !options.bedtime && later?.0 == .bedtime { later = nil }
        if !plan.morning && later?.0 == .morning { later = nil }
        if !plan.evening && later?.0 == .evening { later = nil }
        onCountdown?(plan.prayers ? plan.countdown(Date()) : "")
        guard hasSchedule else { return }
        let now = Date()
        let start = Date(timeIntervalSince1970: floor(now.timeIntervalSince1970 / 60) * 60 + 60)
        let clock = Timer(fire: start, interval: 60, repeats: true) { [weak self] _ in
            self?.dailyTick(Date())
        }
        dailyTimer = clock
        RunLoop.main.add(clock, forMode: .common)
    }

    func dailyTick(_ now: Date) {
        guard hasSchedule else { return }
        onCountdown?(plan.prayers ? plan.countdown(now) : "")
        let minute = Int(now.timeIntervalSince1970 / 60)
        guard lastDailyMinute != minute else { return }
        lastDailyMinute = minute
        var event = plan.due(at: now) ?? options.extra(at: now)
        if let (routine, when) = later, now >= when {
            later = nil
            if event == nil && now.timeIntervalSince(when) < 60 { event = .invite(routine) }
        }
        guard let event, !suppressed, !tasbih, !isPaused, snoozedUntil == nil, !isQuiet(at: now) else { return }
        if case .session = notice { return }
        notice = event
        lastAlert = now
        setBubbleVisible(true)
        if soundEnabled { playSound() }
    }

    func postpone(_ routine: Routine) {
        later = (routine, Date().addingTimeInterval(600))
        setBubbleVisible(false)
    }

    func begin(_ routine: Routine) {
        later = nil
        tasbih = false
        interruptedSession = nil
        notice = .session(routine, 0, 0)
        setBubbleVisible(true)
    }

    func countReading(advance: Bool = false) {
        guard case let .session(routine, step, count) = notice else { return }
        let items = DailyNotice.readings(routine)
        if !advance && count + 1 < items[step].count {
            notice = .session(routine, step, count + 1)
        } else if step + 1 < items.count {
            notice = .session(routine, step + 1, 0)
            speechRevision += 1
        } else {
            record(\.sessions)
            withAnimation(.easeOut(duration: 0.25)) { notice = .finished }
            scheduleBubbleDismissal()
        }
    }


    @Published private var currentID = adhkar[0].id
    @Published private(set) var custom: [Dhikr] = []
    @Published private(set) var favorites: Set<String> = []
    @Published private(set) var speechRevision = 0
    @Published private(set) var smiling = false
    @Published var opacity = 1.0 {
        didSet { defaults.set(opacity, forKey: "botOpacity") }
    }
    var library: [Dhikr] { adhkar + custom }
    var dhikr: Dhikr { library.first { $0.id == currentID } ?? adhkar[0] }

    func toggleFavorite(_ item: Dhikr) {
        if !favorites.insert(item.id).inserted { favorites.remove(item.id) }
        defaults.set(Array(favorites), forKey: "favorites")
    }

    func saveCustom(_ item: Dhikr) {
        guard item.customID != nil, !item.text.isEmpty else { return }
        if let i = custom.firstIndex(where: { $0.id == item.id }) {
            custom[i] = item
        } else {
            custom.append(item)
        }
        defaults.set(try? JSONEncoder().encode(custom), forKey: "customAdhkar")
    }

    func deleteCustom(_ item: Dhikr) {
        guard item.customID != nil else { return }
        if favorites.contains(item.id) { toggleFavorite(item) }
        let wasCurrent = currentID == item.id
        custom.removeAll { $0.id == item.id }
        seen.remove(item.id)
        if wasCurrent {
            if options.shuffle { next() }
            else { currentID = adhkar[0].id }
        }
        savePosition()
        defaults.set(try? JSONEncoder().encode(custom), forKey: "customAdhkar")
    }

    func complete() {
        if notice == nil && !tasbih { record(\.reminders) }
        setBubbleVisible(false)
        smiling = true
        DispatchQueue.main.asyncAfter(deadline: .now() + 2) { [weak self] in
            self?.smiling = false
        }
    }

    @Published private(set) var isPaused = false
    @Published private(set) var isBubbleVisible = true
    @Published private(set) var snoozedUntil: Date?
    @Published var bubbleOnRight = false
    @Published var intervalMinutes = 5 {
        didSet {
            defaults.set(intervalMinutes, forKey: "intervalMinutes")
            if !isPaused && snoozedUntil == nil { startTimer() }
        }
    }
    @Published var popupSeconds = 30 {
        didSet {
            defaults.set(popupSeconds, forKey: "popupSeconds")
            if isBubbleVisible { scheduleBubbleDismissal() }
        }
    }
    @Published var snoozeMinutes = 10 {
        didSet { defaults.set(snoozeMinutes, forKey: "snoozeMinutes") }
    }
    static let mint = Color(red: 0.43, green: 0.76, blue: 0.64)
    @Published var companionColor = ReminderModel.mint {
        didSet {
            if companionColor == ReminderModel.mint {
                defaults.removeObject(forKey: "companionRGB")
                return
            }
            guard let rgb = NSColor(companionColor).usingColorSpace(.sRGB) else { return }
            defaults.set([rgb.redComponent, rgb.greenComponent, rgb.blueComponent], forKey: "companionRGB")
        }
    }
    @Published var companionScale = 1.0 {
        didSet {
            defaults.set(companionScale, forKey: "companionScale")
            onLayoutChange?()
        }
    }
    @Published var soundEnabled = true {
        didSet { defaults.set(soundEnabled, forKey: "soundEnabled") }
    }
    @Published var soundName = "Glass" {
        didSet { defaults.set(soundName, forKey: "soundName") }
    }
    @Published var soundVolume = 0.35 {
        didSet { defaults.set(soundVolume, forKey: "soundVolume") }
    }
    @Published private(set) var soundError: String?
    @Published private(set) var loginEnabled = false
    @Published private(set) var loginNeedsApproval = false
    @Published private(set) var loginError: String?
    @Published var quietEnabled = false {
        didSet { defaults.set(quietEnabled, forKey: "quietEnabled") }
    }
    @Published var quietStart = 22 * 60 {
        didSet { defaults.set(quietStart, forKey: "quietStart") }
    }
    @Published var quietEnd = 7 * 60 {
        didSet { defaults.set(quietEnd, forKey: "quietEnd") }
    }
    private let defaults: UserDefaults
    private let minuteSeconds: TimeInterval
    private var timer: Timer?
    private var hideTimer: Timer?
    var onVisibilityChange: ((Bool) -> Void)?
    var onPositionChange: ((NSPoint) -> Void)?
    var onLayoutChange: (() -> Void)?
    var onCornerChange: ((CompanionCorner) -> Void)?

    var companionSide: CGFloat { 92 * CGFloat(companionScale) }
    var companionWindowSize: NSSize {
        NSSize(width: companionSide + 16, height: companionSide + 16)
    }
    var bubbleWindowSize: NSSize {
        NSSize(width: PopupMetrics.width + PopupMetrics.gap + companionSide + 16, height: max(inSession ? PopupMetrics.sessionHeight : PopupMetrics.maxHeight, companionSide) + 16)
    }

    init(defaults: UserDefaults = .standard, minuteSeconds: TimeInterval = 60) {
        self.defaults = defaults
        self.minuteSeconds = minuteSeconds
        defaults.register(defaults: [
            "intervalMinutes": 5,
            "popupSeconds": 30,
            "snoozeMinutes": 10,
            "botOpacity": 1.0,
            "companionScale": 1.0,
            "soundEnabled": true,
            "soundName": "Glass",
            "soundVolume": 0.35,
            "quietEnabled": false,
            "quietStart": 22 * 60,
            "quietEnd": 7 * 60
        ])
        opacity = min(1, max(0.3, defaults.double(forKey: "botOpacity")))
        if let data = defaults.data(forKey: "customAdhkar"),
           let items = try? JSONDecoder().decode([Dhikr].self, from: data) {
            custom = items
        }
        favorites = Set(defaults.stringArray(forKey: "favorites") ?? [])
        let savedInterval = defaults.integer(forKey: "intervalMinutes")
        intervalMinutes = (1...1440).contains(savedInterval) ? savedInterval : 5
        let savedPopup = defaults.integer(forKey: "popupSeconds")
        popupSeconds = (5...300).contains(savedPopup) ? savedPopup : 30
        let savedSnooze = defaults.integer(forKey: "snoozeMinutes")
        snoozeMinutes = [5, 10, 15, 30].contains(savedSnooze) ? savedSnooze : 10
        if let rgb = defaults.array(forKey: "companionRGB") as? [Double],
           rgb.count == 3, rgb.allSatisfy({ (0...1).contains($0) }) {
            companionColor = Color(red: rgb[0], green: rgb[1], blue: rgb[2])
        }
        let savedScale = defaults.double(forKey: "companionScale")
        companionScale = (0.65...1.4).contains(savedScale) ? savedScale : 1
        soundEnabled = defaults.bool(forKey: "soundEnabled")
        let savedSound = defaults.string(forKey: "soundName") ?? "Glass"
        soundName = ["Glass", "Ping", "Pop"].contains(savedSound) ? savedSound : "Glass"
        soundVolume = min(max(defaults.double(forKey: "soundVolume"), 0), 1)
        quietEnabled = defaults.bool(forKey: "quietEnabled")
        quietStart = defaults.integer(forKey: "quietStart")
        quietEnd = defaults.integer(forKey: "quietEnd")
        if let data = defaults.data(forKey: "dailyPlan"),
           let saved = try? JSONDecoder().decode(DailyPlan.self, from: data),
           DailyPlan.cities.indices.contains(saved.city) {
            plan = saved
        }
        restorePosition()
        updateDailyClock()
        startTimer()
        scheduleBubbleDismissal()
        refreshLoginStatus()
    }

    func next() {
        let items = library
        let index = items.firstIndex { $0.id == currentID } ?? 0
        if options.shuffle {
            var remaining = items.filter { !seen.contains($0.id) }
            if remaining.isEmpty {
                seen.removeAll()
                remaining = items.filter { $0.id != currentID }
            }
            currentID = remaining.randomElement()?.id ?? currentID
            seen.insert(currentID)
        } else {
            currentID = items[(index + 1) % items.count].id
        }
        savePosition()
        if isBubbleVisible {
            speechRevision += 1
            scheduleBubbleDismissal()
        }
    }

    func setBubbleVisible(_ visible: Bool) {
        if !visible {
            notice = nil
            tasbih = false
            interruptedSession = nil
        }
        isBubbleVisible = visible
        hideTimer?.invalidate()
        if visible {
            smiling = false
            speechRevision += 1
            scheduleBubbleDismissal()
        }
        onVisibilityChange?(visible)
    }

    private func scheduleBubbleDismissal() {
        hideTimer?.invalidate()
        if tasbih { return }
        if case .session = notice { return }
        let timer = Timer(timeInterval: TimeInterval(popupSeconds), repeats: false) { [weak self] _ in
            self?.setBubbleVisible(false)
        }
        RunLoop.main.add(timer, forMode: .common)
        hideTimer = timer
    }

    func togglePause() {
        isPaused.toggle()
        if isPaused {
            timer?.invalidate()
            timer = nil
            snoozedUntil = nil
        } else {
            startTimer()
        }
    }

    func snooze() {
        guard !isPaused else { return }
        timer?.invalidate()
        let duration = TimeInterval(snoozeMinutes) * minuteSeconds
        snoozedUntil = Date().addingTimeInterval(duration)
        setBubbleVisible(false)
        let timer = Timer(timeInterval: duration, repeats: false) { [weak self] _ in
            guard let self else { return }
            self.snoozedUntil = nil
            self.deliverReminder()
            self.startTimer()
        }
        RunLoop.main.add(timer, forMode: .common)
        self.timer = timer
    }

    func cancelSnooze() {
        guard snoozedUntil != nil else { return }
        snoozedUntil = nil
        startTimer()
    }

    private func startTimer() {
        timer?.invalidate()
        let timer = Timer(timeInterval: TimeInterval(intervalMinutes) * minuteSeconds, repeats: true) { [weak self] _ in
            self?.deliverReminder()
        }
        RunLoop.main.add(timer, forMode: .common)
        self.timer = timer
    }

    private func deliverReminder() {
        let now = Date()
        guard !suppressed, !tasbih, notice == nil, !isQuiet(at: now),
              lastAlert.map({ now.timeIntervalSince($0) >= 60 }) ?? true else { return }
        if hasSchedule {
            for delta in [0.0, 60.0] {
                if plan.due(at: now.addingTimeInterval(delta)) != nil || options.extra(at: now.addingTimeInterval(delta)) != nil { return }
            }
        }
        next()
        setBubbleVisible(true)
        if soundEnabled { playSound() }
    }

    func playSound() {
        guard let sound = NSSound(named: NSSound.Name(soundName)) else {
            soundError = "تعذّر العثور على الصوت المحدد."
            NSLog("Azkar: sound %@ is unavailable", soundName)
            return
        }
        sound.volume = Float(soundVolume)
        if sound.play() {
            soundError = nil
        } else {
            soundError = "تعذّر تشغيل الصوت المحدد."
            NSLog("Azkar: could not play sound %@", soundName)
        }
    }

    func refreshLoginStatus() {
        let status = SMAppService.mainApp.status
        loginEnabled = status == .enabled
        loginNeedsApproval = status == .requiresApproval
    }

    func setLoginEnabled(_ enabled: Bool) {
        do {
            if enabled {
                try SMAppService.mainApp.register()
            } else {
                try SMAppService.mainApp.unregister()
            }
            loginError = nil
        } catch {
            loginError = "تعذّر تغيير إعداد تسجيل الدخول: \(error.localizedDescription)"
            NSLog("Azkar: login item registration failed: %@", error.localizedDescription)
        }
        refreshLoginStatus()
    }

    func isQuiet(at date: Date, calendar: Calendar = .current) -> Bool {
        guard quietEnabled else { return false }
        let parts = calendar.dateComponents([.hour, .minute], from: date)
        let minute = (parts.hour ?? 0) * 60 + (parts.minute ?? 0)
        if quietStart == quietEnd { return true }
        if quietStart < quietEnd { return minute >= quietStart && minute < quietEnd }
        return minute >= quietStart || minute < quietEnd
    }
}

private func adaptive(_ light: NSColor, _ dark: NSColor) -> Color {
    Color(nsColor: NSColor(name: nil) { appearance in
        appearance.bestMatch(from: [.aqua, .darkAqua]) == .darkAqua ? dark : light
    })
}

private let bubbleSurface = adaptive(
    NSColor(srgbRed: 0.98, green: 0.99, blue: 0.96, alpha: 1),
    NSColor(srgbRed: 0.10, green: 0.16, blue: 0.16, alpha: 1))
private let ink = adaptive(
    NSColor(srgbRed: 0.13, green: 0.28, blue: 0.25, alpha: 1), .white)
private let green = adaptive(
    NSColor(srgbRed: 0.17, green: 0.45, blue: 0.35, alpha: 1),
    NSColor(srgbRed: 0.52, green: 0.87, blue: 0.72, alpha: 1))
private let gold = Color(red: 0.82, green: 0.66, blue: 0.32)

struct CompanionView: View {
    @ObservedObject var model: ReminderModel
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @State private var floating = false
    @State private var lifted = false
    @State private var hovering = false
    @Environment(\.accessibilityVoiceOverEnabled) private var voiceOver

    private var showsClose: Bool { (hovering || voiceOver) && !model.dragging }

    var body: some View {
        HStack(alignment: .bottom, spacing: 0) {
            if model.isBubbleVisible && !model.bubbleOnRight {
                SpeechBubble(model: model)
                Color.clear.frame(width: PopupMetrics.gap, height: 1)
            }
            Spacer(minLength: 0)
            CompanionCharacterView(model: model)
                .offset(y: !reduceMotion && floating ? -2 : 1)
                .animation(reduceMotion ? nil : .easeInOut(duration: 1.8).repeatForever(autoreverses: true), value: floating)
                .offset(y: lifted && !reduceMotion ? -4 : 0)
                .task(id: model.smiling) {
                    lifted = false
                    guard model.smiling, !reduceMotion else { return }
                    withAnimation(.easeOut(duration: 0.12)) { lifted = true }
                    try? await Task.sleep(nanoseconds: 130_000_000)
                    guard !Task.isCancelled else { return }
                    withAnimation(.easeInOut(duration: 0.2)) { lifted = false }
                }
                .frame(width: model.companionSide, height: model.companionSide)
                .overlay(CompanionInteraction(model: model, onHover: { hovering = $0 }))
                .overlay(alignment: model.bubbleOnRight ? .topLeading : .topTrailing) {
                    if showsClose { CloseButton().transition(.opacity) }
                }
                .animation(reduceMotion ? nil : .easeOut(duration: 0.14), value: showsClose)
                .onAppear { floating = true }
            if model.isBubbleVisible && model.bubbleOnRight {
                Color.clear.frame(width: PopupMetrics.gap, height: 1)
                SpeechBubble(model: model)
            }
        }
        .padding(8)
        .frame(
            width: model.isBubbleVisible ? model.bubbleWindowSize.width : model.companionWindowSize.width,
            height: model.isBubbleVisible ? model.bubbleWindowSize.height : model.companionWindowSize.height,
            alignment: .bottomTrailing
        )
        .environment(\.layoutDirection, .leftToRight)
    }
}

private struct CloseButton: View {
    var body: some View {
        Button { NSApp.terminate(nil) } label: {
            Image(systemName: "xmark")
                .font(.system(size: 8, weight: .bold))
                .foregroundColor(ink)
                .frame(width: 18, height: 18)
                .background(Circle().fill(bubbleSurface))
                .overlay(Circle().stroke(green.opacity(0.45), lineWidth: 0.75))
                .contentShape(Circle())
        }
        .buttonStyle(.plain)
        .help("إنهاء أذكار")
        .accessibilityLabel("إنهاء أذكار")
    }
}

private enum PopupMetrics {
    static let width: CGFloat = 190
    static let maxHeight: CGFloat = 124
    static let sessionHeight: CGFloat = 210
    static let gap: CGFloat = 10
}

private struct SpeechOutline: Shape {
    let tailOnLeft: Bool
    let faceHeight: CGFloat

    func path(in rect: CGRect) -> Path {
        let w = rect.width, h = rect.height
        let y = min(h - 28, max(28, h - faceHeight))
        let r: CGFloat = 17
        var p = Path()
        p.move(to: CGPoint(x: r, y: 0))
        p.addArc(tangent1End: CGPoint(x: w, y: 0), tangent2End: CGPoint(x: w, y: y-9), radius: r)
        p.addLine(to: CGPoint(x: w, y: y-9))
        p.addQuadCurve(to: CGPoint(x: w+10, y: y+3), control: CGPoint(x: w, y: y))
        p.addQuadCurve(to: CGPoint(x: w, y: y+9), control: CGPoint(x: w, y: y+3))
        p.addArc(tangent1End: CGPoint(x: w, y: h), tangent2End: CGPoint(x: 0, y: h), radius: r)
        p.addArc(tangent1End: CGPoint(x: 0, y: h), tangent2End: .zero, radius: r)
        p.addArc(tangent1End: .zero, tangent2End: CGPoint(x: w, y: 0), radius: r)
        p.closeSubpath()
        return tailOnLeft ? p.applying(CGAffineTransform(a: -1, b: 0, c: 0, d: 1, tx: w, ty: 0)) : p
    }
}

private struct DesktopBlur: NSViewRepresentable {
    func makeNSView(context: Context) -> NSVisualEffectView {
        let view = NSVisualEffectView()
        view.blendingMode = .behindWindow
        view.material = .popover
        view.state = .active
        return view
    }
    func updateNSView(_ view: NSVisualEffectView, context: Context) {}
}

struct SpeechBubble: View {
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @Environment(\.accessibilityVoiceOverEnabled) private var voiceOver
    @State private var hovering = false
    @State private var appeared = false
    @ObservedObject var model: ReminderModel

    @Environment(\.accessibilityReduceTransparency) private var reduceTransparency
    private var tint: Color { model.options.match ? model.companionColor : green }

    private var height: CGFloat {
        if model.tasbih { return 102 }
        switch model.notice {
        case .session: return PopupMetrics.sessionHeight
        case .invite, .finished: return 102
        case .prayer: return 92
        case nil:
            if model.dhikr.customID != nil { return PopupMetrics.maxHeight }
            switch model.dhikr.text.count {
            case ...21: return 94
            case ...40: return 108
            default: return PopupMetrics.maxHeight
            }
        }
    }

    var body: some View {
        let shape = SpeechOutline(tailOnLeft: model.bubbleOnRight, faceHeight: model.companionSide * 0.57)
        Group {
            if model.tasbih {
                VStack(spacing: 5) {
                    Text("انقر على الرفيق للتسبيح").font(.caption)
                    Text("\(model.taps)").font(.title.bold()).monospacedDigit()
                    Button("إنهاء") { model.toggleTasbih() }.buttonStyle(BubbleButtonStyle(prominent: true))
                }.foregroundColor(ink)
            } else if let notice = model.notice {
                DailyCard(model: model, notice: notice)
                    .padding(.vertical, 3)
            } else {
                regular
            }
        }
        .padding(.horizontal, 9)
        .padding(.vertical, 8)
        .frame(width: PopupMetrics.width, height: height)
        .background {
            let glass = model.options.glass && !reduceTransparency
            ZStack {
                if glass { DesktopBlur().allowsHitTesting(false) }
                shape.fill(bubbleSurface.opacity(glass ? 0.16 : 1))
            }
                .overlay(shape.fill(bubbleSurface.opacity(glass ? 0.5 : 1)))
                .overlay(shape.fill(LinearGradient(colors: [tint.opacity(0.23), tint.opacity(0.035)],
                                                   startPoint: .topTrailing, endPoint: .center)))
                .overlay(alignment: .topTrailing) {
                    CornerRosette().stroke(green.opacity(0.12), lineWidth: 0.8)
                        .frame(width: 86, height: 86).offset(x: 43, y: -43)
                        .accessibilityHidden(true)
                }
                .clipShape(shape)
                .overlay(shape.stroke(tint.opacity(0.45), lineWidth: 0.75))
                .shadow(color: .black.opacity(0.13), radius: 4, y: 2)
                .shadow(color: .black.opacity(0.07), radius: 1, y: 1)
        }
        .contentShape(Rectangle())
        .onHover { hovering = $0 }
        .scaleEffect(appeared || reduceMotion ? 1 : 0.88,
                     anchor: model.bubbleOnRight ? .leading : .trailing)
        .onAppear {
            withAnimation(reduceMotion ? nil : .easeOut(duration: 0.18)) { appeared = true }
        }
        .environment(\.layoutDirection, .leftToRight)
    }

    private var regular: some View {
        VStack(spacing: 4) {
            Group {
                if model.dhikr.customID != nil {
                    ScrollView {
                        Text(model.dhikr.text)
                            .fixedSize(horizontal: false, vertical: true)
                            .frame(maxWidth: .infinity)
                    }.frame(height: 56).id(model.dhikr.id)
                } else {
                    Text(model.dhikr.text)
                        .lineLimit(4)
                        .minimumScaleFactor(0.7)
                        .frame(minHeight: 31, maxHeight: .infinity)
                }
            }
            .font(.system(size: model.dhikr.text.count <= 21 ? 18 : 16, weight: .medium))
            .foregroundColor(ink)
            .multilineTextAlignment(.center)
            .environment(\.layoutDirection, .rightToLeft)
            .frame(maxWidth: .infinity)

            .id(model.dhikr.id)
            .transition(.opacity)
            .animation(reduceMotion || !model.options.transitions ? nil : .easeInOut(duration: 0.22), value: model.dhikr.id)

            if !model.dhikr.source.isEmpty {
                HStack(spacing: 5) {
                    Capsule().fill(gold.opacity(0.65)).frame(width: 7, height: 1)
                    Text(model.dhikr.source)
                        .font(.system(size: 9, weight: .medium))
                        .foregroundColor(ink.opacity(0.73))
                        .lineLimit(1)
                        .help(model.dhikr.source)
                    Capsule().fill(gold.opacity(0.65)).frame(width: 7, height: 1)
                }
            }

            HStack(spacing: 6) {
                Group {
                    Menu {
                        Button(model.isPaused ? "استئناف التذكير" : "إيقاف التذكير مؤقتاً") {
                            model.togglePause()
                        }
                        Button(model.snoozedUntil == nil ? "غفوة التذكير" : "إلغاء الغفوة") {
                            if model.snoozedUntil == nil { model.snooze() } else { model.cancelSnooze() }
                        }.disabled(model.isPaused)
                        Divider()
                        Button("إخفاء") { model.setBubbleVisible(false) }
                    } label: {
                        Image(systemName: model.isPaused ? "pause.circle.fill" :
                                model.snoozedUntil != nil ? "clock.fill" : "ellipsis")
                            .foregroundColor(model.isPaused || model.snoozedUntil != nil ? .orange : green)
                            .frame(width: 21, height: 22)
                    }
                    .menuStyle(.borderlessButton)
                    .menuIndicator(.hidden)
                    .fixedSize()
                    .help("خيارات التذكير")
                    .accessibilityLabel("خيارات التذكير")
                    FavoriteButton(model: model, item: model.dhikr)
                }
                .opacity(hovering || voiceOver || model.isPaused || model.snoozedUntil != nil ? 1 : 0)
                .animation(reduceMotion ? nil : .easeOut(duration: 0.14), value: hovering)
                Spacer(minLength: 0)
                Button("ذكر آخر") { model.next() }
                    .font(.system(size: 11, weight: .medium))
                    .foregroundColor(green)
                    .buttonStyle(.plain)
                    .padding(.horizontal, 3)
                Button { model.complete() } label: {
                    HStack(spacing: 4) {
                        Image(systemName: "checkmark").font(.system(size: 9, weight: .bold))
                        Text("تم")
                    }
                }.buttonStyle(BubbleButtonStyle(prominent: true))
            }
            .padding(.top, 2)
            .layoutPriority(1)
        }
    }

}

private struct CornerRosette: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        let center = CGPoint(x: rect.midX, y: rect.midY)
        for i in 0..<8 {
            let angle = CGFloat(i) * .pi / 4
            let transform = CGAffineTransform(translationX: center.x, y: center.y)
                .rotated(by: angle)
            let r = rect.width / 2
            path.move(to: center)
            path.addQuadCurve(to: CGPoint(x: r, y: 0).applying(transform),
                              control: CGPoint(x: r * 0.5, y: -r * 0.48).applying(transform))
            path.addQuadCurve(to: center,
                              control: CGPoint(x: r * 0.5, y: r * 0.48).applying(transform))
        }
        return path
    }
}

struct DailyCard: View {
    @ObservedObject var model: ReminderModel
    let notice: DailyNotice

    var body: some View {
        VStack(spacing: 4) {
            switch notice {
            case .prayer(let title):
                Image(systemName: "moon.stars.fill").foregroundColor(green)
                Text(title).font(.headline).minimumScaleFactor(0.75).lineLimit(2)
                Button("تم") { model.complete() }
            case .invite(let routine):
                Text(routine.rawValue).font(.headline)
                Button("ابدأ الآن") { model.begin(routine) }
                HStack {
                    Button("بعد ١٠ دقائق") { model.postpone(routine) }
                    Button("تخطي") { model.setBubbleVisible(false) }
                }.buttonStyle(BubbleButtonStyle(prominent: false))
            case let .session(routine, step, count):
                let readings = DailyNotice.readings(routine)
                let item = readings[step]
                HStack {
                    Text(routine.rawValue)
                    Spacer()
                    Text("\(step + 1) / \(readings.count)")
                    Button("إنهاء") { model.setBubbleVisible(false) }.buttonStyle(.plain)
                }.font(.system(size: 10))
                ProgressView(value: (Double(step) + Double(count) / Double(item.count)) / Double(readings.count))
                    .tint(green)
                GeometryReader { area in
                    ScrollView {
                        Text(item.text).font(.system(size: 14))
                            .fixedSize(horizontal: false, vertical: true)
                            .padding(.vertical, 8)
                            .frame(maxWidth: .infinity, minHeight: area.size.height)
                    }
                    .id(step)
                    // Fading the edge shows that longer texts scroll.
                    .mask(VStack(spacing: 0) {
                        Color.black
                        LinearGradient(colors: [.black, .clear], startPoint: .top, endPoint: .bottom).frame(height: 10)
                    })
                }
                Text(item.source).font(.system(size: 9))
                HStack {
                    Button(item.count == 1 ? "التالي" : "تكرار \(count)/\(item.count)") { model.countReading() }
                    if item.count > 1 {
                        Button("أتممت العدد") { model.countReading(advance: true) }
                            .buttonStyle(BubbleButtonStyle(prominent: false))
                    }
                }
            case .finished:
                Image(systemName: "checkmark.circle.fill").font(.title).foregroundColor(green)
                    .transition(.scale.combined(with: .opacity))
                Text("تقبّل الله منك").font(.headline)
                Button("تم") { model.complete() }
            }
        }
        .buttonStyle(BubbleButtonStyle(prominent: true))
        .foregroundColor(ink)
        .multilineTextAlignment(.center)
        .environment(\.layoutDirection, .rightToLeft)
    }
}

struct DailySettings: View {
    private func timePicker(_ selection: Binding<Int>) -> some View {
        Picker("الوقت", selection: selection) {
            ForEach(0..<96, id: \.self) { slot in
                Text(String(format: "%02d:%02d", slot / 4, slot % 4 * 15)).tag(slot * 15)
            }
        }.labelsHidden().frame(width: 90)
    }

    @ObservedObject var model: ReminderModel
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                Text("مواقيت الصلاة").font(.title2.bold())
                Picker("المدينة", selection: $model.plan.city) {
                    ForEach(DailyPlan.cities.indices, id: \.self) { i in
                        Text(DailyPlan.cities[i].name).tag(i)
                    }
                }
                Picker("طريقة الحساب", selection: $model.plan.egypt) {
                    Text("الهيئة المصرية العامة للمساحة").tag(true)
                    Text("رابطة العالم الإسلامي").tag(false)
                }
                Picker("العصر", selection: $model.plan.hanafi) {
                    Text("الجمهور").tag(false)
                    Text("الحنفي").tag(true)
                }
                TimelineView(.periodic(from: Date(), by: 60)) { context in
                    let times = model.plan.times(context.date)
                    HStack {
                        ForEach(times.indices, id: \.self) { i in
                            VStack {
                                Text(DailyPlan.names[i]).foregroundColor(green)
                                Text(times[i], style: .time).monospacedDigit()
                            }.frame(maxWidth: .infinity)
                        }
                    }.font(.callout).padding(10)
                        .background(green.opacity(0.09), in: RoundedRectangle(cornerRadius: 10))
                }
                Text("مواقيت تقريبية بتوقيت جهازك. راجع تقويم مدينتك المحلي.")
                    .font(.caption).foregroundColor(.secondary)
                Toggle("تنبيه عند كل صلاة وعدّ تنازلي في شريط القوائم", isOn: $model.plan.prayers)
                Picker("تنبيه إضافي قبل الصلاة", selection: $model.plan.lead) {
                    Text("بدون").tag(0)
                    Text("٥ دقائق").tag(5)
                    Text("١٠ دقائق").tag(10)
                }.disabled(!model.plan.prayers)
                Divider()
                Text("الأوراد اليومية").font(.headline)
                HStack {
                    Toggle("أذكار الصباح بعد الفجر", isOn: $model.plan.morning)
                    Spacer()
                    Button("ابدأ الآن") { model.begin(.morning) }
                }
                HStack {
                    Toggle("أذكار المساء", isOn: $model.plan.evening)
                    Picker("الموعد", selection: $model.plan.sunset) {
                        Text("بعد العصر").tag(false)
                        Text("بعد المغرب").tag(true)
                    }.labelsHidden().frame(width: 110)
                    Spacer()
                    Button("ابدأ الآن") { model.begin(.evening) }
                }
                Picker("تأخير تذكير الأذكار", selection: $model.plan.delay) {
                    Text("٥ دقائق").tag(5)
                    Text("١٥ دقيقة").tag(15)
                    Text("٣٠ دقيقة").tag(30)
                }
                Divider()
                HStack {
                    Toggle("تذكير الجمعة", isOn: $model.options.friday)
                    Spacer()
                    timePicker($model.options.fridayMinute)
                }
                Text("سورة الكهف والصلاة على النبي ﷺ").font(.caption).foregroundColor(.secondary)
                HStack {
                    Toggle("أذكار النوم", isOn: $model.options.bedtime)
                    Spacer()
                    timePicker($model.options.bedMinute)
                    Button("ابدأ الآن") { model.begin(.bedtime) }
                }
                Text("تتوقف التنبيهات التلقائية أثناء ساعات الهدوء والغفوة والإيقاف المؤقت.")
                    .font(.caption).foregroundColor(.secondary)
            }.padding(18)
        }
    }
}

struct CompanionInteraction: NSViewRepresentable {
    @ObservedObject var model: ReminderModel
    var onHover: (Bool) -> Void

    func makeNSView(context: Context) -> CompanionMouseView {
        let view = CompanionMouseView()
        view.onClick = { model.tapBot() }
        view.onHover = onHover
        view.onDrag = { active in
            model.dragging = active
            if !active { model.landing += 1 }
        }
        view.hint = {
            if model.tasbih { return "التسبيح: " + String(model.taps) }
            return model.options.hoverPrayer ? "الصلاة القادمة: " + model.plan.countdown(Date())
                : "انقر للذكر، أو اسحب لتحريك الرفيق"
        }
        view.onMoved = { model.onPositionChange?($0) }
        view.setAccessibilityElement(true)
        view.setAccessibilityRole(.button)
        view.setAccessibilityLabel("إظهار الذكر أو إخفاؤه")
        view.toolTip = "انقر للذكر، أو اسحب لتحريك الرفيق"
        return view
    }

    func updateNSView(_ view: CompanionMouseView, context: Context) {
        view.setAccessibilityLabel(model.tasbih ? "تسبيح" : "إظهار الذكر أو إخفاؤه")
    }
}

final class CompanionMouseView: NSView {
    var onClick: (() -> Void)?
    var onDrag: ((Bool) -> Void)?
    var hint: (() -> String)?
    var onHover: ((Bool) -> Void)?
    private var tracking: NSTrackingArea?

    override func viewDidMoveToWindow() {
        super.viewDidMoveToWindow()
        // One area is enough: .inVisibleRect keeps it in step with resizes.
        guard window != nil, tracking == nil else { return }
        let area = NSTrackingArea(rect: bounds, options: [.activeAlways, .mouseEnteredAndExited, .inVisibleRect],
                                  owner: self, userInfo: nil)
        addTrackingArea(area)
        tracking = area
    }

    override func mouseEntered(with event: NSEvent) {
        toolTip = hint?()
        onHover?(true)
    }

    override func mouseExited(with event: NSEvent) { onHover?(false) }
    var onMoved: ((NSPoint) -> Void)?
    private var initialMouse = NSPoint.zero
    private var initialOrigin = NSPoint.zero
    private var dragged = false

    override func acceptsFirstMouse(for event: NSEvent?) -> Bool { true }

    override func mouseDown(with event: NSEvent) {
        guard let window else { return }
        initialMouse = window.convertPoint(toScreen: event.locationInWindow)
        initialOrigin = window.frame.origin
        dragged = false
    }

    override func mouseDragged(with event: NSEvent) {
        guard let window else { return }
        let mouse = window.convertPoint(toScreen: event.locationInWindow)
        let dx = mouse.x - initialMouse.x
        let dy = mouse.y - initialMouse.y
        if !dragged && (abs(dx) > 3 || abs(dy) > 3) {
            dragged = true
            onDrag?(true)
        }
        if dragged {
            window.setFrameOrigin(NSPoint(x: initialOrigin.x + dx, y: initialOrigin.y + dy))
        }
    }

    override func mouseUp(with event: NSEvent) {
        if dragged, let frame = window?.frame {
            onDrag?(false)
            onMoved?(NSPoint(x: frame.maxX, y: frame.minY))
        } else {
            onClick?()
        }
    }

    override func accessibilityPerformPress() -> Bool {
        onClick?()
        return true
    }
}

struct BubbleButtonStyle: ButtonStyle {
    var prominent: Bool

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.system(size: 10, weight: .semibold))
            .foregroundColor(prominent ? bubbleSurface : green)
            .padding(.horizontal, 8)
            .padding(.vertical, 5)
            .background(prominent ? green : green.opacity(0.09))
            .clipShape(Capsule())
            .opacity(configuration.isPressed ? 0.7 : 1)
    }
}

private struct DriftingLetters: ViewModifier {
    let still: Bool
    @State private var up = false
    func body(content: Content) -> some View {
        content.offset(y: up && !still ? -8 : 0)
            .animation(still ? nil : .easeInOut(duration: 2).repeatForever(), value: up)
            .onAppear { up = true }
    }
}

struct CompanionCharacterView: View {
    private let pixels = [
        "....................",
        ".......######.......",
        ".....##gggggg##.....",
        "....#gghhhhhhgg#....",
        "...#ghhhhggggggg#...",
        "...#g##########g#...",
        "..#gg#kkkkkkkk#gg#..",
        "..#gg#kekkkkek#gg#..",
        "..#gg#kekkkkek#gg#..",
        "..#gg#kkkeekkk#gg#..",
        "..#gg##########gg#..",
        "...#gggggggggggg#...",
        "....#gggggggggg#....",
        ".....##########.....",
        "..####gggyyggg####..",
        "..#g#gggyyggggg#g#..",
        "..#g#gggyyggggg#g#..",
        ".....#gggyyggg#.....",
        "......########......",
        "......###..###......",
        "......###..###......",
        "...................."
    ]
    @ObservedObject var model: ReminderModel
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @State private var blinking = false
    @State private var mouthOpen = false
    private var bodyColor: Color { model.companionColor }

    @State private var waving = false
    @State private var squashed = false
    @State private var glint = false

    private var reacting: Bool { model.options.gestures && !reduceMotion }

    @ViewBuilder
    private func ornaments(quiet: Bool) -> some View {
        ZStack {
            switch model.options.accessory {
            case 1:
                VStack(spacing: 0) {
                    RoundedRectangle(cornerRadius: 7).fill(.white).frame(width: 44, height: 13)
                    Capsule().fill(gold).frame(width: 48, height: 4)
                }.shadow(radius: 1).offset(y: -52)
            case 2:
                HStack(spacing: 0) {
                    Rectangle().fill(gold).frame(width: 5, height: 15)
                    VStack(spacing: 0) {
                        Circle().stroke(gold, lineWidth: 2).frame(width: 7, height: 7)
                        RoundedRectangle(cornerRadius: 3).fill(gold).frame(width: 14, height: 19)
                            .overlay(Capsule().fill(.yellow).frame(width: 6, height: 13))
                        Capsule().fill(gold).frame(width: 16, height: 3)
                    }
                }.offset(x: -56, y: 36)
            case 3:
                ForEach(0..<5, id: \.self) { i in
                    Image(systemName: "star.fill").font(.system(size: 11))
                        .foregroundColor(i.isMultiple(of: 2) ? gold : .pink)
                        .offset(x: CGFloat(i - 2) * 16, y: -59 + CGFloat(abs(i - 2)) * 4)
                }
            default: EmptyView()
            }
            if quiet && model.options.sleep {
                Text("z Z").bold().foregroundColor(gold)
                    .rotationEffect(.degrees(-17)).offset(x: 49, y: -44)
                    .modifier(DriftingLetters(still: reduceMotion))
            }
            if model.smiling && model.options.sparkle {
                ForEach([-1, 1], id: \.self) { side in
                    Image(systemName: "sparkles").font(.system(size: 15))
                        .foregroundColor(gold)
                        .scaleEffect(glint ? 1.25 : 0.6)
                        .offset(x: CGFloat(side) * 56, y: glint ? -45 : -25)
                        .opacity(glint ? 0 : 1)
                }
            }
        }.allowsHitTesting(false).accessibilityHidden(true)
    }


    private func face(at date: Date) -> [String] {
        if model.dragging && reacting { return ["eeekkeee", "ekekkeke", "kkkeekkk"] }
        if model.smiling {
            return ["kekkkkek", "ekekkeke", "kkkeekkk"]
        }
        if model.isPaused || model.snoozedUntil != nil || model.isQuiet(at: date) || blinking {
            return ["kkkkkkkk", "keekkeek", "kkkeekkk"]
        }
        let talking = model.isBubbleVisible && !reduceMotion && mouthOpen
        return ["kekkkkek", "kekkkkek", talking ? "kkeeeekk" : "kkkeekkk"]
    }

    var body: some View {
        TimelineView(.periodic(from: Calendar.current.dateInterval(of: .minute, for: Date())?.start ?? Date(), by: 60)) { context in
            character(expression: face(at: context.date), quiet: model.isQuiet(at: context.date))
        }
    }

    private func character(expression: [String], quiet: Bool) -> some View {
        let highlight = NSColor(bodyColor).blended(withFraction: 0.45, of: .white)
        let palette: [Character: Color] = [
            "#": Color(red: 0.10, green: 0.23, blue: 0.24),
            "g": bodyColor,
            "h": bodyColor == ReminderModel.mint
                ? Color(red: 0.72, green: 0.93, blue: 0.79)
                : Color(nsColor: highlight ?? .white),
            "k": Color(red: 0.12, green: 0.29, blue: 0.29),
            "e": Color(red: 0.75, green: 1.0, blue: 0.88),
            "y": gold
        ]
        return Canvas { context, size in
            let pixel = min(size.width / 20, size.height / 22)
            let origin = CGPoint(x: (size.width - pixel * 20) / 2, y: (size.height - pixel * 22) / 2)
            for (row, base) in pixels.enumerated() {
                let line = (7...9).contains(row) ? "..#gg#" + expression[row - 7] + "#gg#.." : base
                for (column, character) in line.enumerated() {
                    if waving && row >= 14 && row <= 16 && column >= 15 { continue }
                    if let color = palette[character] {
                        let rect = CGRect(x: origin.x + CGFloat(column) * pixel, y: origin.y + CGFloat(row) * pixel, width: pixel, height: pixel)
                        context.fill(Path(rect), with: .color(color))
                    }
                }
            }
            if waving {
                for (y, line) in ["...###", "...#g#", "...#g#", "####g#", "ggggg#", "######"].enumerated() {
                    for (x, c) in line.enumerated() {
                        guard let color = palette[c] else { continue }
                        let rect = CGRect(x: origin.x + CGFloat(14 + x) * pixel,
                                          y: origin.y + CGFloat(11 + y) * pixel, width: pixel, height: pixel)
                        context.fill(Path(rect), with: .color(color))
                    }
                }
            }
        }
        .frame(width: 130, height: 130)
        .overlay { ornaments(quiet: quiet) }
        .rotationEffect(.degrees(model.dragging && reacting ? -5 : 0))
        .scaleEffect(x: squashed ? 1.05 : 1, y: squashed ? 0.91 : 1, anchor: .bottom)
        .task(id: model.landing) {
            guard model.landing > 0, reacting else { return }
            withAnimation(.easeOut(duration: 0.08)) { squashed = true }
            try? await Task.sleep(nanoseconds: 90_000_000)
            withAnimation(.spring(response: 0.26, dampingFraction: 0.65)) { squashed = false }
        }
        .task(id: model.smiling) {
            glint = false
            guard model.smiling, model.options.sparkle, !reduceMotion else { return }
            try? await Task.sleep(nanoseconds: 50_000_000)
            guard !Task.isCancelled else { return }
            withAnimation(.easeOut(duration: 0.65)) { glint = true }
        }
        .task(id: reacting && !quiet && !model.isBubbleVisible && !model.dragging && !model.isPaused && model.snoozedUntil == nil) {
            waving = false
            guard reacting, !quiet, !model.isBubbleVisible, !model.dragging,
                  !model.isPaused, model.snoozedUntil == nil else { return }
            do {
                while !Task.isCancelled {
                    try await Task.sleep(nanoseconds: UInt64.random(in: 45...100) * 1_000_000_000)
                    for _ in 0..<4 {
                        waving.toggle()
                        try await Task.sleep(nanoseconds: 210_000_000)
                    }
                }
            } catch { return }
        }
        .shadow(color: .black.opacity(0.18), radius: 5, y: 3)
        .scaleEffect(0.7 * model.companionScale)
        .opacity(model.opacity)
        .task(id: model.isBubbleVisible && !reduceMotion ? model.speechRevision : nil) {
            mouthOpen = false
            guard model.isBubbleVisible, !reduceMotion else { return }
            for delay in [120, 90, 160, 110, 100, 140, 145] {
                guard !Task.isCancelled else { return }
                mouthOpen.toggle()
                do { try await Task.sleep(nanoseconds: UInt64(delay) * 1_000_000) }
                catch { return }
            }
            mouthOpen = false
        }
        .task(id: reduceMotion) {
            blinking = false
            guard !reduceMotion else { return }
            while !Task.isCancelled {
                do {
                    try await Task.sleep(nanoseconds: UInt64.random(in: 3...7) * 1_000_000_000)
                    blinking = true
                    try await Task.sleep(nanoseconds: 150_000_000)
                    blinking = false
                } catch { return }
            }
        }
    }
}

struct FavoriteButton: View {
    @ObservedObject var model: ReminderModel
    let item: Dhikr

    var body: some View {
        let saved = model.favorites.contains(item.id)
        let label = saved ? "إزالة من المفضلة" : "إضافة إلى المفضلة"
        Button { model.toggleFavorite(item) } label: {
            Image(systemName: saved ? "star.fill" : "star")
                .foregroundColor(saved ? .orange : green)
                .frame(width: 20, height: 20)
        }
        .buttonStyle(.plain)
        .help(label)
        .accessibilityLabel(Text(label))
    }
}

struct DhikrEditor: View {
    @ObservedObject var model: ReminderModel
    let item: Dhikr
    @Environment(\.dismiss) private var dismiss
    @State private var text = ""
    @State private var source = ""

    var body: some View {
        let trimmed = text.trimmingCharacters(in: .whitespacesAndNewlines)
        VStack(alignment: .leading, spacing: 14) {
            Text(item.text.isEmpty ? "إضافة ذكر" : "تعديل الذكر").font(.title2.bold())
            TextEditor(text: $text)
                .frame(height: 100)
                .font(.title3)
                .accessibilityLabel("نص الذكر")
                .overlay(RoundedRectangle(cornerRadius: 5).stroke(.secondary.opacity(0.4)))
            TextField("المصدر (اختياري)", text: $source)
            HStack {
                Button("حفظ") {
                    model.saveCustom(Dhikr(customID: item.customID, text: trimmed,
                        source: source.trimmingCharacters(in: .whitespacesAndNewlines)))
                    dismiss()
                }
                .disabled(trimmed.isEmpty)
                .keyboardShortcut(.defaultAction)
                Button("إلغاء") { dismiss() }.keyboardShortcut(.cancelAction)
            }
        }
        .padding(22)
        .frame(width: 380)
        .environment(\.layoutDirection, .rightToLeft)
        .onAppear { text = item.text; source = item.source }
    }
}

struct DhikrLibrary: View {
    @ObservedObject var model: ReminderModel
    @State private var filter = 0
    @State private var editing: Dhikr?
    @State private var deleting: Dhikr?

    private var entries: [Dhikr] {
        switch filter {
        case 1: return model.library.filter { model.favorites.contains($0.id) }
        case 2: return model.custom
        default: return model.library
        }
    }

    var body: some View {
        VStack(spacing: 14) {
            HStack {
                Picker("عرض", selection: $filter) {
                    Text("الكل").tag(0)
                    Text("المفضلة").tag(1)
                    Text("أذكاري").tag(2)
                }.pickerStyle(.segmented).labelsHidden()
                Button("إضافة ذكر") { editing = Dhikr(customID: UUID(), text: "", source: "") }
            }
            ScrollView {
                LazyVStack(alignment: .leading, spacing: 14) {
                    if entries.isEmpty {
                        Text(filter == 1 ? "اضغط على النجمة لإضافة ذكر إلى المفضلة." : "أضف ذكرك الأول.")
                            .foregroundColor(.secondary)
                    }
                    ForEach(entries) { item in
                        HStack(alignment: .top, spacing: 10) {
                            FavoriteButton(model: model, item: item)
                            VStack(alignment: .leading, spacing: 6) {
                                Text(item.text).font(.system(size: 17, weight: .medium))
                                    .fixedSize(horizontal: false, vertical: true)
                                Text(item.source.isEmpty ? "ذكر شخصي" : item.source)
                                    .font(.callout).foregroundColor(.secondary)
                            }.frame(maxWidth: .infinity, alignment: .leading)
                            if item.customID != nil {
                                Menu {
                                    Button("تعديل") { editing = item }
                                    Button("حذف", role: .destructive) { deleting = item }
                                } label: { Image(systemName: "ellipsis.circle") }
                                .menuStyle(.borderlessButton)
                                .fixedSize()
                                .accessibilityLabel("خيارات الذكر")
                            }
                        }
                        Divider()
                    }
                }
            }
        }
        .padding(18)
        .sheet(item: $editing) { item in
            DhikrEditor(model: model, item: item)
        }
        .alert(item: $deleting) { item in
            Alert(title: Text("حذف هذا الذكر؟"), message: Text(item.text),
                  primaryButton: .destructive(Text("حذف")) { model.deleteCustom(item) },
                  secondaryButton: .cancel(Text("إلغاء")))
        }
    }
}

struct SettingsView: View {
    @ObservedObject var model: ReminderModel
    @State private var intervalInput = ""
    @State private var popupInput = ""
    @State private var validationError: String?
    private let times = Array(stride(from: 0, to: 24 * 60, by: 30))

    var body: some View {
        TabView {
            preferences
                .tabItem { Text("الإعدادات") }
            ScrollView { VStack(spacing: 14) { companionSettings; styleSettings }.padding(18) }
                .tabItem { Text("المظهر") }
            DhikrLibrary(model: model)
                .tabItem { Text("كل الأذكار") }
            DailySettings(model: model)
                .tabItem { Text("الصلاة والأوراد") }
        }
        .frame(minWidth: 430, minHeight: 400)
        .background(Color(nsColor: .windowBackgroundColor))
        .environment(\.layoutDirection, .rightToLeft)
        .onAppear {
            intervalInput = String(model.intervalMinutes)
            popupInput = String(model.popupSeconds)
            model.refreshLoginStatus()
        }
    }

    private var preferences: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                Text("إعدادات أذكار")
                    .font(.system(size: 22, weight: .bold))
                behaviorSettings
                timingSettings
                soundSettings
                quietSettings
                loginSettings
            }
            .padding(22)
        }
    }

    private var behaviorSettings: some View {
        GroupBox("تجربة الرفيق") {
            VStack(alignment: .leading, spacing: 9) {
                Toggle("ترتيب عشوائي دون تكرار", isOn: $model.options.shuffle)
                Toggle("تذكّر موضع القراءة والجلسة عند إعادة التشغيل", isOn: $model.options.resume)
                Toggle("إخفاء الرفيق في ملء الشاشة والعروض", isOn: $model.options.hideFullscreen)
                Toggle("الابتعاد عن المؤشر بعد ثانيتين", isOn: $model.options.avoid)
                Toggle("عرض الصلاة القادمة عند تمرير المؤشر", isOn: $model.options.hoverPrayer)
                Toggle("ملخص اليوم على هذا الجهاز", isOn: $model.options.progress)
                if model.options.progress {
                    TimelineView(.periodic(from: Date(), by: 60)) { context in
                        let t = Calendar.current.isDate(model.totals.day, inSameDayAs: context.date)
                            ? model.totals : DailyTotals()
                        HStack {
                            Label("\(t.reminders) ذكر", systemImage: "checkmark.circle")
                            Spacer()
                            Label("\(t.sessions) ورد", systemImage: "book")
                            Spacer()
                            Label("\(t.taps) تسبيحة", systemImage: "circle.grid.3x3")
                        }.font(.callout).foregroundColor(green)
                    }
                }
                Button(model.tasbih ? "إنهاء التسبيح" : "بدء التسبيح بالنقر على الرفيق") {
                    model.toggleTasbih()
                }
            }.padding(8).frame(maxWidth: .infinity, alignment: .leading)
        }
    }

    private var styleSettings: some View {
        GroupBox("التفاصيل والحركة") {
            VStack(alignment: .leading, spacing: 10) {
                Picker("زينة الرفيق", selection: $model.options.accessory) {
                    Text("بدون").tag(0)
                    Text("طاقية").tag(1)
                    Text("فانوس رمضان").tag(2)
                    Text("زينة العيد").tag(3)
                }
                Toggle("حركات الراحة والسحب والهبوط", isOn: $model.options.gestures)
                Toggle("علامات النوم أثناء الهدوء", isOn: $model.options.sleep)
                Toggle("خلفية زجاجية", isOn: $model.options.glass)
                Toggle("تلوين الفقاعة بلون الرفيق", isOn: $model.options.match)
                Toggle("انتقالات ناعمة بين الأذكار", isOn: $model.options.transitions)
                Toggle("لمعة عند الإتمام", isOn: $model.options.sparkle)
            }.padding(8).frame(maxWidth: .infinity, alignment: .leading)
        }
    }

    private var timingSettings: some View {
        GroupBox("التذكيرات") {
            VStack(alignment: .leading, spacing: 10) {
                HStack {
                    Text("الفترة بين التذكيرات")
                    Spacer()
                    TextField("دقائق", text: $intervalInput)
                        .textFieldStyle(.roundedBorder)
                        .frame(width: 65)
                    Text("دقيقة")
                }
                HStack {
                    Text("مدة ظهور الذكر")
                    Spacer()
                    TextField("ثوانٍ", text: $popupInput)
                        .textFieldStyle(.roundedBorder)
                        .frame(width: 65)
                    Text("ثانية")
                }
                HStack {
                    Text("الغفوة")
                    Spacer()
                    Picker("الغفوة", selection: $model.snoozeMinutes) {
                        ForEach([5, 10, 15, 30], id: \.self) { minutes in
                            Text("\(minutes) دقيقة").tag(minutes)
                        }
                    }
                    .labelsHidden()
                    .frame(width: 110)
                }
                HStack {
                    Button("حفظ الأوقات", action: saveTiming)
                    Text("١–١٤٤٠ دقيقة، و٥–٣٠٠ ثانية")
                        .font(.system(size: 11))
                        .foregroundColor(.secondary)
                }
                if let validationError {
                    Text(validationError).font(.system(size: 11)).foregroundColor(.red)
                }
            }
            .padding(8)
            .frame(maxWidth: .infinity, alignment: .leading)
        }
    }

    private let presets: [(name: String, color: Color)] = [
        ("نعناعي", ReminderModel.mint),
        ("لافندر", Color(red: 0.72, green: 0.62, blue: 0.95)),
        ("سماوي", Color(red: 0.42, green: 0.74, blue: 0.96)),
        ("خوخي", Color(red: 1, green: 0.68, blue: 0.52)),
        ("فضي", Color(red: 0.70, green: 0.73, blue: 0.76))
    ]

    private var companionSettings: some View {
        GroupBox("الرفيق") {
            VStack(alignment: .leading, spacing: 10) {
                CompanionCharacterView(model: model)
                    .frame(maxWidth: .infinity, minHeight: 152)
                    .background(green.opacity(0.08), in: RoundedRectangle(cornerRadius: 14))
                    .accessibilityLabel("معاينة الرفيق")
                HStack(spacing: 14) {
                    ForEach(presets, id: \.name) { preset in
                        Button { model.companionColor = preset.color } label: {
                            Circle().fill(preset.color).frame(width: 26, height: 26)
                                .overlay(Circle().strokeBorder(.primary.opacity(0.15)))
                                .overlay(Circle().stroke(green, lineWidth: 2).padding(-3)
                                    .opacity(model.companionColor == preset.color ? 1 : 0))
                        }
                        .buttonStyle(.plain)
                        .help(preset.name)
                        .accessibilityLabel(Text(preset.name))
                    }
                }.padding(5)
                HStack {
                    Text("العتامة")
                    Slider(value: $model.opacity, in: 0.3...1, step: 0.05)
                    Text("\(Int((model.opacity * 100).rounded()))٪").frame(width: 45)
                }
                HStack {
                    Text("الحجم")
                    Slider(value: $model.companionScale, in: 0.65...1.4, step: 0.05)
                    Text("\(Int((model.companionScale * 100).rounded()))٪")
                        .frame(width: 45)
                }
                HStack {
                    ColorPicker("لون الرفيق", selection: $model.companionColor, supportsOpacity: false)
                    Button("استعادة اللون الافتراضي") {
                        model.companionColor = ReminderModel.mint
                    }
                }
                Text("اسحب الرفيق أو اختر زاوية على الشاشة الحالية.")
                    .font(.system(size: 11))
                    .foregroundColor(.secondary)
                HStack {
                    ForEach(CompanionCorner.allCases, id: \.self) { corner in
                        Button(corner.title) { model.onCornerChange?(corner) }
                    }
                }
            }
            .padding(8)
            .frame(maxWidth: .infinity, alignment: .leading)
        }
    }

    private var soundSettings: some View {
        GroupBox("الصوت") {
            VStack(alignment: .leading, spacing: 10) {
                Toggle("تشغيل صوت عند التذكير", isOn: $model.soundEnabled)
                HStack {
                    Picker("النغمة", selection: $model.soundName) {
                        Text("زجاج").tag("Glass")
                        Text("رنين").tag("Ping")
                        Text("فقاعة").tag("Pop")
                    }
                    Button("تجربة") { model.playSound() }
                }
                .disabled(!model.soundEnabled)
                HStack {
                    Text("مستوى الصوت")
                    Slider(value: $model.soundVolume, in: 0...1, step: 0.05)
                    Text("\(Int((model.soundVolume * 100).rounded()))٪").frame(width: 45)
                }
                .disabled(!model.soundEnabled)
                if let soundError = model.soundError {
                    Text(soundError).font(.system(size: 11)).foregroundColor(.red)
                }
            }
            .padding(8)
            .frame(maxWidth: .infinity, alignment: .leading)
        }
    }

    private var quietSettings: some View {
        GroupBox("ساعات هادئة") {
            VStack(alignment: .leading, spacing: 10) {
                Toggle("إيقاف التذكيرات خلال ساعات محددة", isOn: $model.quietEnabled)
                if model.quietEnabled {
                    HStack {
                        Picker("من", selection: $model.quietStart) {
                            ForEach(times, id: \.self) { minute in
                                Text(timeLabel(minute)).tag(minute)
                            }
                        }
                        Picker("إلى", selection: $model.quietEnd) {
                            ForEach(times, id: \.self) { minute in
                                Text(timeLabel(minute)).tag(minute)
                            }
                        }
                    }
                    Text(model.quietStart == model.quietEnd
                         ? "تساوي الوقتين يعني الهدوء طوال اليوم."
                         : "لا تظهر التذكيرات المجدولة خلال هذه الفترة.")
                        .font(.system(size: 11))
                        .foregroundColor(.secondary)
                }
            }
            .padding(8)
            .frame(maxWidth: .infinity, alignment: .leading)
        }
    }

    private var loginSettings: some View {
        GroupBox("بدء التشغيل") {
            VStack(alignment: .leading, spacing: 8) {
                Toggle("فتح أذكار عند تسجيل الدخول", isOn: Binding(
                    get: { model.loginEnabled || model.loginNeedsApproval },
                    set: { model.setLoginEnabled($0) }
                ))
                if model.loginNeedsApproval {
                    Text("يلزم السماح للتطبيق من إعدادات عناصر تسجيل الدخول.")
                        .font(.system(size: 11))
                    Button("فتح إعدادات النظام") { SMAppService.openSystemSettingsLoginItems() }
                }
                if let loginError = model.loginError {
                    Text(loginError).font(.system(size: 11)).foregroundColor(.red)
                }
            }
            .padding(8)
            .frame(maxWidth: .infinity, alignment: .leading)
        }
    }

    private func number(from text: String) -> Int? {
        let digits = text.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !digits.isEmpty, digits.allSatisfy({ ($0.wholeNumberValue ?? 10) < 10 }) else { return nil }
        return Int(digits.compactMap(\.wholeNumberValue).map(String.init).joined())
    }

    private func saveTiming() {
        guard let interval = number(from: intervalInput), (1...1440).contains(interval),
              let popup = number(from: popupInput), (5...300).contains(popup) else {
            validationError = "أدخل فترة من ١ إلى ١٤٤٠ دقيقة ومدة من ٥ إلى ٣٠٠ ثانية."
            return
        }
        if model.intervalMinutes != interval { model.intervalMinutes = interval }
        if model.popupSeconds != popup { model.popupSeconds = popup }
        validationError = nil
    }

    private func timeLabel(_ minute: Int) -> String {
        String(format: "%02d:%02d", minute / 60, minute % 60)
    }
}

final class AppDelegate: NSObject, NSApplicationDelegate {
    private let model = ReminderModel()
    private var window: NSPanel!
    private var settingsWindow: NSWindow?
    private var statusItem: NSStatusItem!
    private var pauseItem: NSMenuItem!
    private var snoozeItem: NSMenuItem!
    private var anchor = NSPoint.zero

    private var presenceTimer: Timer?
    private var hoverStart: Date?
    private var displacedFrom: NSRect?

    private func configurePresence() {
        presenceTimer?.invalidate()
        checkPresence()
        guard model.options.avoid || model.options.hideFullscreen else { return }
        let timer = Timer(timeInterval: 0.4, repeats: true) { [weak self] _ in
            self?.checkPresence()
        }
        timer.tolerance = 0.1
        RunLoop.main.add(timer, forMode: .common)
        presenceTimer = timer
    }

    private func checkPresence() {
        let presentation = NSApp.currentSystemPresentationOptions
        let hidden = model.options.hideFullscreen &&
            (presentation.contains(.fullScreen) || presentation.contains(.hideMenuBar) ||
             presentation.contains(.disableProcessSwitching))
        if hidden != model.suppressed {
            model.suppressed = hidden
            if hidden { window.orderOut(nil) }
            else { window.orderFrontRegardless() }
        }
        guard !model.dragging, NSEvent.pressedMouseButtons == 0 else {
            hoverStart = nil
            return
        }
        let mouse = NSEvent.mouseLocation
        let canMove = model.options.avoid && !model.isBubbleVisible && !hidden &&
            !NSWorkspace.shared.accessibilityDisplayShouldReduceMotion &&
            !NSEvent.modifierFlags.contains(.option)
        if let original = displacedFrom {
            if !canMove || !original.insetBy(dx: -14, dy: -14).contains(mouse) {
                displacedFrom = nil
                window.setFrame(original, display: true, animate: canMove)
            }
            return
        }
        guard canMove, window.frame.contains(mouse), let screen = window.screen else {
            hoverStart = nil
            return
        }
        if hoverStart == nil { hoverStart = Date() }
        guard let start = hoverStart, Date().timeIntervalSince(start) >= 2 else { return }
        hoverStart = nil
        let original = window.frame
        let dx = original.midX > screen.visibleFrame.midX ? -1.0 : 1.0
        displacedFrom = original
        window.setFrame(original.offsetBy(dx: dx * (original.width + 16), dy: 0), display: true, animate: true)
    }

    func applicationDidFinishLaunching(_ notification: Notification) {
        let size = model.bubbleWindowSize
        let screen = NSScreen.main?.visibleFrame ?? NSRect(x: 0, y: 0, width: 800, height: 600)
        let defaults = UserDefaults.standard
        let saved = NSPoint(x: defaults.double(forKey: "companionX"), y: defaults.double(forKey: "companionY"))
        if defaults.object(forKey: "companionX") != nil,
           defaults.object(forKey: "companionY") != nil,
           NSScreen.screens.contains(where: { $0.frame.contains(NSPoint(x: saved.x - 1, y: saved.y + 1)) }) {
            anchor = saved
        } else {
            anchor = NSPoint(x: screen.maxX - 20, y: screen.minY + 20)
        }
        selectBubbleSide()
        window = NSPanel(
            contentRect: frame(for: size),
            styleMask: [.borderless, .nonactivatingPanel],
            backing: .buffered,
            defer: false
        )
        window.contentView = NSHostingView(rootView: CompanionView(model: model))
        window.isOpaque = false
        window.backgroundColor = .clear
        window.hasShadow = false
        window.isMovableByWindowBackground = false
        window.level = .floating
        window.collectionBehavior = [.canJoinAllSpaces, .fullScreenAuxiliary]
        model.onVisibilityChange = { [weak self] visible in
            self?.resizeWindow(visible: visible)
        }
        model.onPositionChange = { [weak self] position in
            guard let self else { return }
            let offset = self.model.isBubbleVisible && self.model.bubbleOnRight
                ? self.model.bubbleWindowSize.width - self.model.companionWindowSize.width : 0
            self.displacedFrom = nil
            self.anchor = NSPoint(x: position.x - offset, y: position.y)
            defaults.set(self.anchor.x, forKey: "companionX")
            defaults.set(self.anchor.y, forKey: "companionY")
        }
        model.onLayoutChange = { [weak self] in
            guard let self else { return }
            self.resizeWindow(visible: self.model.isBubbleVisible)
        }
        model.onCornerChange = { [weak self] corner in
            self?.moveToCorner(corner)
        }

        statusItem = NSStatusBar.system.statusItem(withLength: NSStatusItem.variableLength)
        model.onCountdown = { [weak self] text in
            self?.statusItem.button?.title = text.isEmpty ? "☾" : "☾ " + text
        }
        model.updateDailyClock()
        statusItem.button?.toolTip = "أذكار"
        let menu = NSMenu()
        menu.addItem(NSMenuItem(title: "إظهار الذكر", action: #selector(showFromMenu), keyEquivalent: ""))
        menu.addItem(NSMenuItem(title: "الإعدادات…", action: #selector(showSettings), keyEquivalent: ","))
        menu.addItem(NSMenuItem(title: "التسبيح", action: #selector(toggleTasbih), keyEquivalent: ""))
        pauseItem = NSMenuItem(title: "إيقاف التذكير مؤقتاً", action: #selector(togglePauseFromMenu), keyEquivalent: "")
        menu.addItem(pauseItem)
        snoozeItem = NSMenuItem(title: "غفوة التذكير", action: #selector(toggleSnoozeFromMenu), keyEquivalent: "")
        menu.addItem(snoozeItem)
        menu.addItem(.separator())
        menu.addItem(NSMenuItem(title: "إنهاء أذكار", action: #selector(quit), keyEquivalent: "q"))
        statusItem.menu = menu
        menu.delegate = self
        model.onOptionsChange = { [weak self] in self?.configurePresence() }
        configurePresence()
        if !model.suppressed { window.orderFrontRegardless() }
    }

    private func resizeWindow(visible: Bool) {
        displacedFrom = nil
        hoverStart = nil
        if visible { selectBubbleSide() }
        let size = visible ? model.bubbleWindowSize : model.companionWindowSize
        window.setFrame(frame(for: size), display: true)
        if !model.suppressed { window.orderFrontRegardless() }
    }

    private func screenForAnchor() -> NSScreen? {
        let point = NSPoint(x: anchor.x - 1, y: anchor.y + 1)
        return NSScreen.screens.first(where: { $0.frame.contains(point) }) ?? NSScreen.main
    }

    private func selectBubbleSide() {
        guard let visible = screenForAnchor()?.visibleFrame else { return }
        let leftSpace = anchor.x - visible.minX
        let rightSpace = visible.maxX - (anchor.x - model.companionWindowSize.width)
        model.bubbleOnRight = leftSpace < model.bubbleWindowSize.width && rightSpace > leftSpace
    }

    private func frame(for size: NSSize) -> NSRect {
        let originX = anchor.x - (size == model.bubbleWindowSize && model.bubbleOnRight ? model.companionWindowSize.width : size.width)
        guard let screen = screenForAnchor() else {
            return NSRect(x: originX, y: anchor.y, width: size.width, height: size.height)
        }
        let visible = screen.visibleFrame
        let x = min(max(originX, visible.minX), visible.maxX - size.width)
        let y = min(max(anchor.y, visible.minY), visible.maxY - size.height)
        return NSRect(x: x, y: y, width: size.width, height: size.height)
    }

    private func moveToCorner(_ corner: CompanionCorner) {
        guard let visible = screenForAnchor()?.visibleFrame else { return }
        let isRight = corner == .topRight || corner == .bottomRight
        let isTop = corner == .topRight || corner == .topLeft
        anchor = NSPoint(
            x: isRight ? visible.maxX - 20 : visible.minX + model.companionWindowSize.width + 20,
            y: isTop ? visible.maxY - model.companionWindowSize.height - 20 : visible.minY + 20
        )
        UserDefaults.standard.set(anchor.x, forKey: "companionX")
        UserDefaults.standard.set(anchor.y, forKey: "companionY")
        resizeWindow(visible: model.isBubbleVisible)
    }

    @objc private func toggleTasbih() { model.toggleTasbih() }

    @objc private func showFromMenu() {
        model.setBubbleVisible(true)
    }

    @objc private func showSettings() {
        if settingsWindow == nil {
            let settings = NSWindow(
                contentRect: NSRect(x: 0, y: 0, width: 480, height: 700),
                styleMask: [.titled, .closable, .resizable, .miniaturizable],
                backing: .buffered,
                defer: false
            )
            settings.title = "إعدادات أذكار"
            settings.contentView = NSHostingView(rootView: SettingsView(model: model))
            settings.isReleasedWhenClosed = false
            settings.contentMinSize = NSSize(width: 430, height: 400)
            settings.center()
            settingsWindow = settings
        }
        model.refreshLoginStatus()
        settingsWindow?.makeKeyAndOrderFront(nil)
        NSApp.activate(ignoringOtherApps: true)
    }

    @objc private func togglePauseFromMenu() {
        model.togglePause()
    }

    @objc private func toggleSnoozeFromMenu() {
        if model.snoozedUntil == nil {
            model.snooze()
        } else {
            model.cancelSnooze()
        }
    }

    func applicationDidBecomeActive(_ notification: Notification) {
        model.refreshLoginStatus()
    }

    @objc private func quit() {
        NSApp.terminate(nil)
    }
}

extension AppDelegate: NSMenuDelegate {
    func menuWillOpen(_ menu: NSMenu) {
        menu.items.first { $0.action == #selector(toggleTasbih) }?.title = model.tasbih ? "إنهاء التسبيح" : "بدء التسبيح"
        pauseItem.title = model.isPaused ? "استئناف التذكير" : "إيقاف التذكير مؤقتاً"
        snoozeItem.title = model.snoozedUntil == nil ? "غفوة لمدة \(model.snoozeMinutes) دقائق" : "إلغاء الغفوة"
        snoozeItem.isEnabled = !model.isPaused
    }
}

let app = NSApplication.shared
let delegate = AppDelegate()
app.delegate = delegate
app.setActivationPolicy(.accessory)
app.run()
