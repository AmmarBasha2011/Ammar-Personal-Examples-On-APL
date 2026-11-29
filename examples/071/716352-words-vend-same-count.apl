# مثال 716352 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق الكلمة كما هي، ونطلع العدد (نسخة بقيم مختلفة)
# words filter vend, map same, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716352-words-vend-same-count.apl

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
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("pencil dog"), 0, "حالة 2")
تأكد_يساوي(ف("brown banana brown orange night jumps"), 2, "حالة 3")
تأكد_يساوي(ف("fox purple market purple purple over"), 3, "حالة 4")
تأكد_يساوي(ف("data item ocean apple yellow winter moon noon summer"), 2, "حالة 5")
