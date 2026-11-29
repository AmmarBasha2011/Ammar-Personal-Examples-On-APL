# مثال 452923 — جملة: ناخد الكلمات الكلمات الأقصر من 5 حروف، نطبّق التحويل لكبير، ونطلع أقصر عنصر (نسخة بقيم مختلفة)
# words filter short, map upper, reduce shortest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/452923-words-short-upper-shortest.apl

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
    لو طول(w) < 5:
      r.أضف(w.علوي())
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) < طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("jumps noon night"), "NOON", "حالة 2")
تأكد_يساوي(ف("planet level planet night bridge dog"), "DOG", "حالة 3")
تأكد_يساوي(ف("silver purple pencil light moon"), "MOON", "حالة 4")
تأكد_يساوي(ف("window window tent the radar tent eye planet river"), "THE", "حالة 5")
