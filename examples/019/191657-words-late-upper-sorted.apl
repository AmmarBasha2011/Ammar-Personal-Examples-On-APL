# مثال 191657 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق التحويل لكبير، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter late, map upper, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191657-words-late-upper-sorted.apl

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
      r.أضف(w.علوي())
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("forest"), [], "حالة 2")
تأكد_يساوي(ف("tent banana over winter"), ["OVER", "TENT", "WINTER"], "حالة 3")
تأكد_يساوي(ف("tent jumps forest summer orange code code"), ["ORANGE", "SUMMER", "TENT"], "حالة 4")
تأكد_يساوي(ف("forest river moon radar banana jumps stone orange planet"), ["MOON", "ORANGE", "PLANET", "RADAR", "RIVER", "STONE"], "حالة 5")
