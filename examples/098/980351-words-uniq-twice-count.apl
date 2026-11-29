# مثال 980351 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق تكرار الكلمة، ونطلع العدد (نسخة بقيم مختلفة)
# words filter uniq, map twice, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980351-words-uniq-twice-count.apl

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
      r.أضف(w + w)
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("banana planet"), 1, "حالة 2")
تأكد_يساوي(ف("moon level orange quick orange silver"), 4, "حالة 3")
تأكد_يساوي(ف("the data tree orange data dog the the"), 5, "حالة 4")
تأكد_يساوي(ف("garden star purple over over dog river window"), 5, "حالة 5")
