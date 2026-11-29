# مثال 454740 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق الكلمة بدون أول حرف، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter late, map tail, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454740-words-late-tail-cat.apl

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
      r.أضف(w[1:])
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("fox eye"), "", "حالة 2")
تأكد_يساوي(ف("level star banana lazy radar"), "taradar", "حالة 3")
تأكد_يساوي(ف("night tent planet radar apple garden cloud"), "ightentlanetadar", "حالة 4")
تأكد_يساوي(ف("tent apple summer data apple data summer garden yellow"), "entummerummerellow", "حالة 5")
