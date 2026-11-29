# مثال 453985 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق التحويل لكبير، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter uniq, map upper, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453985-words-uniq-upper-cat.apl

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
    لو طول(set(w)) == طول(w):
      r.أضف(w.علوي())
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("loop lazy"), "LAZY", "حالة 2")
تأكد_يساوي(ف("fox fox moon tent yellow list"), "FOXFOXLIST", "حالة 3")
تأكد_يساوي(ف("pencil ocean bridge apple banana eye"), "PENCILOCEANBRIDGE", "حالة 4")
تأكد_يساوي(ف("rocket summer night light purple banana item stone banana"), "ROCKETNIGHTLIGHTITEMSTONE", "حالة 5")
