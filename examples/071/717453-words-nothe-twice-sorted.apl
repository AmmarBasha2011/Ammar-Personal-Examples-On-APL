# مثال 717453 — جملة: ناخد الكلمات غير the، نطبّق تكرار الكلمة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter nothe, map twice, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717453-words-nothe-twice-sorted.apl

# نقسم الجملة لكلمات
# نفلتر ونحوّل ونجمع

دالة تأكد_يساوي(فعلي, متوقع, اسم):
  لو فعلي != متوقع:
    اطبع "فشل:", اسم
    اطبع "  متوقع:", متوقع
    اطبع "  فعلي:", فعلي
    قياسي_نظام_اخرج(1)
  اطبع "ناجح:", اسم

دالة ف(s):
  r = []
  لكل w في s.تقسيم():
    لو w != "the":
      r.أضف(w + w)
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("kayak moon eye"), ["eyeeye", "kayakkayak", "moonmoon"], "حالة 2")
تأكد_يساوي(ف("silver window radar rocket tent"), ["radarradar", "rocketrocket", "silversilver", "tenttent", "windowwindow"], "حالة 3")
تأكد_يساوي(ف("loop list market banana rocket the eye"), ["bananabanana", "eyeeye", "listlist", "looploop", "marketmarket", "rocketrocket"], "حالة 4")
تأكد_يساوي(ف("jumps over ocean tent dog bridge yellow"), ["bridgebridge", "dogdog", "jumpsjumps", "oceanocean", "overover", "tenttent", "yellowyellow"], "حالة 5")
