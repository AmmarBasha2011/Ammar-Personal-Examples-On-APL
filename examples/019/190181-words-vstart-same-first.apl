# مثال 190181 — جملة: ناخد الكلمات اللي تبدأ بحرف متحرك، نطبّق الكلمة كما هي، ونطلع أول عنصر (نسخة بقيم مختلفة)
# words filter vstart, map same, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190181-words-vstart-same-first.apl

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
    لو w[0] في "aeiou":
      r.أضف(w)
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("fox kayak light"), "", "حالة 2")
تأكد_يساوي(ف("level ocean banana garden tent"), "ocean", "حالة 3")
تأكد_يساوي(ف("tent market purple quick over"), "over", "حالة 4")
تأكد_يساوي(ف("star data loop star cloud data tree apple"), "apple", "حالة 5")
