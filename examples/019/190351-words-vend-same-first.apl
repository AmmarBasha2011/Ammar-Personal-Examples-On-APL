# مثال 190351 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق الكلمة كما هي، ونطلع أول عنصر (نسخة بقيم مختلفة)
# words filter vend, map same, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190351-words-vend-same-first.apl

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
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("bridge lazy"), "bridge", "حالة 2")
تأكد_يساوي(ف("planet bridge planet dog"), "bridge", "حالة 3")
تأكد_يساوي(ف("winter light noon rocket tent light bridge banana"), "bridge", "حالة 4")
تأكد_يساوي(ف("rocket orange light pencil brown eye code bridge"), "orange", "حالة 5")
