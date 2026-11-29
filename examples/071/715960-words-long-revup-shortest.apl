# مثال 715960 — جملة: ناخد الكلمات الكلمات الأطول من 4 حروف، نطبّق العكس بحروف كبيرة، ونطلع أقصر عنصر (نسخة بقيم مختلفة)
# words filter long, map revup, reduce shortest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/715960-words-long-revup-shortest.apl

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
    لو طول(w) > 4:
      r.أضف(w[::-1].علوي())
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) < طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("kayak quick yellow"), "KAYAK", "حالة 2")
تأكد_يساوي(ف("river winter cloud planet night"), "REVIR", "حالة 3")
تأكد_يساوي(ف("list purple radar window eye"), "RADAR", "حالة 4")
تأكد_يساوي(ف("star kayak orange window quick light ocean stone river"), "KAYAK", "حالة 5")
