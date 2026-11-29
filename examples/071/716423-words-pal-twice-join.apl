# مثال 716423 — جملة: ناخد الكلمات المتماثلة، نطبّق تكرار الكلمة، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter pal, map twice, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716423-words-pal-twice-join.apl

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
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("star"), "", "حالة 2")
تأكد_يساوي(ف("the loop code garden"), "", "حالة 3")
تأكد_يساوي(ف("level river window winter list garden tent garden"), "levellevel", "حالة 4")
تأكد_يساوي(ف("kayak purple tree winter orange item apple dog planet"), "kayakkayak", "حالة 5")
