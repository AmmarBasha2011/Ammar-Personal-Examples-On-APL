# مثال 189970 — جملة: ناخد الكلمات الكلمات الأقصر من 6 حروف، نطبّق التحويل لكبير، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter short, map upper, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/018/189970-words-short-upper-cat.apl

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
    لو طول(w) < 6:
      r.أضف(w.علوي())
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("light dog"), "LIGHTDOG", "حالة 2")
تأكد_يساوي(ف("quick banana garden lazy"), "QUICKLAZY", "حالة 3")
تأكد_يساوي(ف("yellow forest cloud noon loop river orange"), "CLOUDNOONLOOPRIVER", "حالة 4")
تأكد_يساوي(ف("light ocean winter item night lazy"), "LIGHTOCEANITEMNIGHTLAZY", "حالة 5")
