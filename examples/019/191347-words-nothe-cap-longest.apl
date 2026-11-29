# مثال 191347 — جملة: ناخد الكلمات غير the، نطبّق الحرف الأول كبير، ونطلع أطول عنصر (نسخة بقيم مختلفة)
# words filter nothe, map cap, reduce longest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191347-words-nothe-cap-longest.apl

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
      r.أضف(w[0].علوي() + w[1:])
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) > طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("moon purple"), "Purple", "حالة 2")
تأكد_يساوي(ف("window list moon light summer"), "Window", "حالة 3")
تأكد_يساوي(ف("the dog level lazy data silver rocket"), "Silver", "حالة 4")
تأكد_يساوي(ف("star level brown yellow winter kayak code"), "Yellow", "حالة 5")
