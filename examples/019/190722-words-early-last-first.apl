# مثال 190722 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق آخر حرف، ونطلع أول عنصر (نسخة بقيم مختلفة)
# words filter early, map last, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190722-words-early-last-first.apl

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
    لو w[0] < "m":
      r.أضف(w[-1])
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("river summer"), "", "حالة 2")
تأكد_يساوي(ف("tree forest kayak purple garden night"), "t", "حالة 3")
تأكد_يساوي(ف("radar orange list silver quick light jumps"), "t", "حالة 4")
تأكد_يساوي(ف("ocean over the level lazy ocean moon orange"), "l", "حالة 5")
