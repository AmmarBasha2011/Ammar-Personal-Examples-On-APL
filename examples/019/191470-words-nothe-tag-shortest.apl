# مثال 191470 — جملة: ناخد الكلمات غير the، نطبّق أول حرف مع الطول، ونطلع أقصر عنصر (نسخة بقيم مختلفة)
# words filter nothe, map tag, reduce shortest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191470-words-nothe-tag-shortest.apl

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
      r.أضف(w[0] + str(طول(w)))
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) < طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("brown lazy"), "b5", "حالة 2")
تأكد_يساوي(ف("purple planet kayak purple"), "p6", "حالة 3")
تأكد_يساوي(ف("eye loop level list silver forest fox banana"), "e3", "حالة 4")
تأكد_يساوي(ف("rocket banana star loop purple night level light garden"), "r6", "حالة 5")
