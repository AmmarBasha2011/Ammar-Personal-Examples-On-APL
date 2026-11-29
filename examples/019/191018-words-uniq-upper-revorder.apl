# مثال 191018 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق التحويل لكبير، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter uniq, map upper, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191018-words-uniq-upper-revorder.apl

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
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("the summer"), ["THE"], "حالة 2")
تأكد_يساوي(ف("purple lazy level radar tree"), ["LAZY"], "حالة 3")
تأكد_يساوي(ف("bridge cloud item stone window stone"), ["STONE", "STONE", "ITEM", "CLOUD", "BRIDGE"], "حالة 4")
تأكد_يساوي(ف("banana orange winter cloud item data tent"), ["ITEM", "CLOUD", "WINTER", "ORANGE"], "حالة 5")
