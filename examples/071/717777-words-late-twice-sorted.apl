# مثال 717777 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق تكرار الكلمة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter late, map twice, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717777-words-late-twice-sorted.apl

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
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("yellow purple purple"), ["purplepurple", "purplepurple", "yellowyellow"], "حالة 2")
تأكد_يساوي(ف("moon noon ocean data the radar"), ["moonmoon", "noonnoon", "oceanocean", "radarradar", "thethe"], "حالة 3")
تأكد_يساوي(ف("lazy night the quick light planet jumps night"), ["nightnight", "nightnight", "planetplanet", "quickquick", "thethe"], "حالة 4")
تأكد_يساوي(ف("star bridge purple noon lazy window cloud code"), ["noonnoon", "purplepurple", "starstar", "windowwindow"], "حالة 5")
