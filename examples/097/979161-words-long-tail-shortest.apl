# مثال 979161 — جملة: ناخد الكلمات الكلمات الأطول من 5 حروف، نطبّق الكلمة بدون أول حرف، ونطلع أقصر عنصر (نسخة بقيم مختلفة)
# words filter long, map tail, reduce shortest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979161-words-long-tail-shortest.apl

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
    لو طول(w) > 5:
      r.أضف(w[1:])
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) < طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("silver"), "ilver", "حالة 2")
تأكد_يساوي(ف("pencil window pencil eye bridge garden"), "encil", "حالة 3")
تأكد_يساوي(ف("tree the noon loop pencil stone ocean moon"), "encil", "حالة 4")
تأكد_يساوي(ف("winter cloud summer radar rocket orange"), "inter", "حالة 5")
