# مثال 453232 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق تكرار الكلمة، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter vend, map twice, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453232-words-vend-twice-cat.apl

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
      r.أضف(w + w)
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("stone"), "stonestone", "حالة 2")
تأكد_يساوي(ف("yellow tree rocket level"), "treetree", "حالة 3")
تأكد_يساوي(ف("data night night banana winter light over"), "datadatabananabanana", "حالة 4")
تأكد_يساوي(ف("over garden jumps kayak star lazy market bridge kayak"), "bridgebridge", "حالة 5")
