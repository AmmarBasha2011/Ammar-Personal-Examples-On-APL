# مثال 453151 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق التحويل لكبير، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter vend, map upper, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453151-words-vend-upper-cat.apl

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
      r.أضف(w.علوي())
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("fox"), "", "حالة 2")
تأكد_يساوي(ف("star forest star river"), "", "حالة 3")
تأكد_يساوي(ف("market silver yellow brown fox orange jumps"), "ORANGE", "حالة 4")
تأكد_يساوي(ف("moon list moon dog apple noon loop bridge code"), "APPLEBRIDGECODE", "حالة 5")
