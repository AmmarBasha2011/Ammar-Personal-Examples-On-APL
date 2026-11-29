# مثال 453458 — جملة: ناخد الكلمات طولها زوجي، نطبّق عكس الكلمة، ونطلع أطول عنصر (نسخة بقيم مختلفة)
# words filter evlen, map rev, reduce longest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453458-words-evlen-rev-longest.apl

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
    لو طول(w) % 2 == 0:
      r.أضف(w[::-1])
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) > طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("market"), "tekram", "حالة 2")
تأكد_يساوي(ف("list radar purple loop"), "elprup", "حالة 3")
تأكد_يساوي(ف("level dog loop light planet noon silver item"), "tenalp", "حالة 4")
تأكد_يساوي(ف("planet kayak tree planet list fox noon jumps brown"), "tenalp", "حالة 5")
