# مثال 454729 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق تكرار الكلمة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter late, map twice, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454729-words-late-twice-sorted.apl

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
تأكد_يساوي(ف("star"), ["starstar"], "حالة 2")
تأكد_يساوي(ف("quick eye the radar forest"), ["quickquick", "radarradar", "thethe"], "حالة 3")
تأكد_يساوي(ف("list moon item jumps garden"), ["moonmoon"], "حالة 4")
تأكد_يساوي(ف("market banana purple tent lazy night"), ["marketmarket", "nightnight", "purplepurple", "tenttent"], "حالة 5")
