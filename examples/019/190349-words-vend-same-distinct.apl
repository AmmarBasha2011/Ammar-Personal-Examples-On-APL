# مثال 190349 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق الكلمة كما هي، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter vend, map same, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190349-words-vend-same-distinct.apl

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
    لو w[-1] في "aeiou":
      r.أضف(w)
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("tree pencil pencil"), 1, "حالة 2")
تأكد_يساوي(ف("garden star winter stone code purple"), 3, "حالة 3")
تأكد_يساوي(ف("night noon dog tent winter lazy garden light"), 0, "حالة 4")
تأكد_يساوي(ف("winter moon cloud river winter lazy the yellow eye"), 2, "حالة 5")
