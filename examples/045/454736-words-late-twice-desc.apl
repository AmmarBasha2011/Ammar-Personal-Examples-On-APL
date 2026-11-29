# مثال 454736 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق تكرار الكلمة، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter late, map twice, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454736-words-late-twice-desc.apl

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
    لو w[0] >= "m":
      r.أضف(w + w)
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("loop"), [], "حالة 2")
تأكد_يساوي(ف("moon ocean apple planet window"), ["windowwindow", "planetplanet", "oceanocean", "moonmoon"], "حالة 3")
تأكد_يساوي(ف("moon list fox planet rocket stone star market"), ["stonestone", "starstar", "rocketrocket", "planetplanet", "moonmoon", "marketmarket"], "حالة 4")
تأكد_يساوي(ف("cloud night the radar night cloud market forest data"), ["thethe", "radarradar", "nightnight", "nightnight", "marketmarket"], "حالة 5")
