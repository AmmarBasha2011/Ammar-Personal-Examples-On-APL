# مثال 191202 — جملة: ناخد الكلمات اللي طولها 5 بالظبط، نطبّق التحويل لكبير، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter exact, map upper, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191202-words-exact-upper-distinct.apl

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
    لو طول(w) == 5:
      r.أضف(w.علوي())
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("night"), 1, "حالة 2")
تأكد_يساوي(ف("tree night lazy tree"), 1, "حالة 3")
تأكد_يساوي(ف("garden data winter ocean kayak quick code rocket"), 3, "حالة 4")
تأكد_يساوي(ف("orange item summer winter window code code light"), 1, "حالة 5")
