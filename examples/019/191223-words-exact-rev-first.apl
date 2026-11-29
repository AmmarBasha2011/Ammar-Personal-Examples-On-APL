# مثال 191223 — جملة: ناخد الكلمات اللي طولها 4 بالظبط، نطبّق عكس الكلمة، ونطلع أول عنصر (نسخة بقيم مختلفة)
# words filter exact, map rev, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191223-words-exact-rev-first.apl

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
    لو طول(w) == 4:
      r.أضف(w[::-1])
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("winter"), "", "حالة 2")
تأكد_يساوي(ف("data item code orange apple tree"), "atad", "حالة 3")
تأكد_يساوي(ف("yellow banana night tree data winter apple moon"), "eert", "حالة 4")
تأكد_يساوي(ف("radar jumps cloud eye dog noon over rocket brown"), "noon", "حالة 5")
