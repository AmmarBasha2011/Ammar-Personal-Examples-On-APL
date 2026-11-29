# مثال 190014 — جملة: ناخد الكلمات الكلمات الأقصر من 6 حروف، نطبّق تكرار الكلمة، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter short, map twice, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190014-words-short-twice-join.apl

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
      r.أضف(w + w)
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("quick banana"), "quickquick", "حالة 2")
تأكد_يساوي(ف("purple river orange yellow moon level"), "riverriver moonmoon levellevel", "حالة 3")
تأكد_يساوي(ف("silver brown noon market level kayak star"), "brownbrown noonnoon levellevel kayakkayak starstar", "حالة 4")
تأكد_يساوي(ف("banana rocket list ocean lazy market"), "listlist oceanocean lazylazy", "حالة 5")
