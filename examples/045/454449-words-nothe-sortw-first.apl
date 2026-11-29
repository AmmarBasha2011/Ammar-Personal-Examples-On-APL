# مثال 454449 — جملة: ناخد الكلمات غير the، نطبّق حروف الكلمة مرتبة، ونطلع أول عنصر (نسخة بقيم مختلفة)
# words filter nothe, map sortw, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454449-words-nothe-sortw-first.apl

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
      r.أضف("".ضم(sorted(w)))
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("bridge bridge night"), "bdegir", "حالة 2")
تأكد_يساوي(ف("item silver lazy silver apple pencil"), "eimt", "حالة 3")
تأكد_يساوي(ف("code dog code stone night moon"), "cdeo", "حالة 4")
تأكد_يساوي(ف("fox noon noon moon cloud window forest the"), "fox", "حالة 5")
