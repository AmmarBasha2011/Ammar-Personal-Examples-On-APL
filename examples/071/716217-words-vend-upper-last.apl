# مثال 716217 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق التحويل لكبير، ونطلع آخر عنصر (نسخة بقيم مختلفة)
# words filter vend, map upper, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716217-words-vend-upper-last.apl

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
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("night moon"), "", "حالة 2")
تأكد_يساوي(ف("rocket loop purple lazy moon bridge"), "BRIDGE", "حالة 3")
تأكد_يساوي(ف("ocean level radar yellow tree forest river"), "TREE", "حالة 4")
تأكد_يساوي(ف("summer night market list garden banana bridge river eye"), "EYE", "حالة 5")
