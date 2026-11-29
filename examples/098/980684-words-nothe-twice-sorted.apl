# مثال 980684 — جملة: ناخد الكلمات غير the، نطبّق تكرار الكلمة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter nothe, map twice, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980684-words-nothe-twice-sorted.apl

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
تأكد_يساوي(ف("moon purple loop"), ["looploop", "moonmoon", "purplepurple"], "حالة 2")
تأكد_يساوي(ف("orange planet orange orange data tree"), ["datadata", "orangeorange", "orangeorange", "orangeorange", "planetplanet", "treetree"], "حالة 3")
تأكد_يساوي(ف("data apple banana cloud radar stone"), ["appleapple", "bananabanana", "cloudcloud", "datadata", "radarradar", "stonestone"], "حالة 4")
تأكد_يساوي(ف("dog window kayak lazy jumps radar code garden quick"), ["codecode", "dogdog", "gardengarden", "jumpsjumps", "kayakkayak", "lazylazy", "quickquick", "radarradar", "windowwindow"], "حالة 5")
