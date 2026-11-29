# مثال 716381 — جملة: ناخد الكلمات المتماثلة، نطبّق التحويل لكبير، ونطلع أول عنصر (نسخة بقيم مختلفة)
# words filter pal, map upper, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716381-words-pal-upper-first.apl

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
    لو w == w[::-1]:
      r.أضف(w.علوي())
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("list kayak"), "KAYAK", "حالة 2")
تأكد_يساوي(ف("loop eye forest level"), "EYE", "حالة 3")
تأكد_يساوي(ف("kayak cloud winter winter forest apple"), "KAYAK", "حالة 4")
تأكد_يساوي(ف("loop planet cloud banana noon bridge brown forest tree"), "NOON", "حالة 5")
