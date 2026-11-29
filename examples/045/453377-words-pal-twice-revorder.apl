# مثال 453377 — جملة: ناخد الكلمات المتماثلة، نطبّق تكرار الكلمة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter pal, map twice, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453377-words-pal-twice-revorder.apl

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
    لو w == w[::-1]:
      r.أضف(w + w)
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("moon"), [], "حالة 2")
تأكد_يساوي(ف("jumps jumps pencil river cloud"), [], "حالة 3")
تأكد_يساوي(ف("window light kayak bridge code purple"), ["kayakkayak"], "حالة 4")
تأكد_يساوي(ف("noon window tent silver tent river data winter"), ["noonnoon"], "حالة 5")
