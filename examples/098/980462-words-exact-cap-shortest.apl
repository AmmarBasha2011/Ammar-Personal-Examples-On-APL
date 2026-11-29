# مثال 980462 — جملة: ناخد الكلمات اللي طولها 6 بالظبط، نطبّق الحرف الأول كبير، ونطلع أقصر عنصر (نسخة بقيم مختلفة)
# words filter exact, map cap, reduce shortest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980462-words-exact-cap-shortest.apl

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
    لو طول(w) == 6:
      r.أضف(w[0].علوي() + w[1:])
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) < طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("silver noon jumps"), "Silver", "حالة 2")
تأكد_يساوي(ف("window data forest banana"), "Window", "حالة 3")
تأكد_يساوي(ف("planet tree light loop dog purple night planet"), "Planet", "حالة 4")
تأكد_يساوي(ف("purple banana pencil jumps tree tree level yellow"), "Purple", "حالة 5")
