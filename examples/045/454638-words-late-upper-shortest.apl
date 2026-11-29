# مثال 454638 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق التحويل لكبير، ونطلع أقصر عنصر (نسخة بقيم مختلفة)
# words filter late, map upper, reduce shortest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454638-words-late-upper-shortest.apl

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
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) < طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("ocean garden dog"), "OCEAN", "حالة 2")
تأكد_يساوي(ف("tent ocean ocean star summer"), "TENT", "حالة 3")
تأكد_يساوي(ف("quick light river level yellow winter"), "QUICK", "حالة 4")
تأكد_يساوي(ف("banana ocean over winter eye winter garden dog moon"), "OVER", "حالة 5")
