# مثال 717400 — جملة: ناخد الكلمات غير the، نطبّق طول الكلمة كنص، ونطلع أقصر عنصر (نسخة بقيم مختلفة)
# words filter nothe, map len, reduce shortest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717400-words-nothe-len-shortest.apl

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
      r.أضف(str(طول(w)))
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) < طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("forest"), "6", "حالة 2")
تأكد_يساوي(ف("radar ocean market purple forest"), "5", "حالة 3")
تأكد_يساوي(ف("winter eye moon ocean noon light bridge over"), "6", "حالة 4")
تأكد_يساوي(ف("data fox winter river light market code summer"), "4", "حالة 5")
