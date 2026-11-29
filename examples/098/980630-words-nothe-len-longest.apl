# مثال 980630 — جملة: ناخد الكلمات غير the، نطبّق طول الكلمة كنص، ونطلع أطول عنصر (نسخة بقيم مختلفة)
# words filter nothe, map len, reduce longest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980630-words-nothe-len-longest.apl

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
    لو طول(y) > طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("silver"), "6", "حالة 2")
تأكد_يساوي(ف("silver window dog noon"), "6", "حالة 3")
تأكد_يساوي(ف("quick orange pencil eye silver rocket summer"), "5", "حالة 4")
تأكد_يساوي(ف("lazy winter cloud the river noon tree summer night"), "4", "حالة 5")
