# مثال 190410 — جملة: ناخد الكلمات المتماثلة، نطبّق تكرار الكلمة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter pal, map twice, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190410-words-pal-twice-revorder.apl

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
تأكد_يساوي(ف("noon"), ["noonnoon"], "حالة 2")
تأكد_يساوي(ف("night dog winter banana cloud item"), [], "حالة 3")
تأكد_يساوي(ف("fox banana orange forest tent over"), [], "حالة 4")
تأكد_يساوي(ف("jumps orange the noon level lazy"), ["levellevel", "noonnoon"], "حالة 5")
