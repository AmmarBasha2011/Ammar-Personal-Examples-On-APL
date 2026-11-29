# مثال 979625 — جملة: ناخد الكلمات المتماثلة، نطبّق عكس الكلمة، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter pal, map rev, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979625-words-pal-rev-join.apl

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
      r.أضف(w[::-1])
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("bridge yellow orange"), "", "حالة 2")
تأكد_يساوي(ف("planet pencil window apple rocket"), "", "حالة 3")
تأكد_يساوي(ف("over noon eye loop quick code night loop"), "noon eye", "حالة 4")
تأكد_يساوي(ف("jumps dog jumps dog noon quick stone"), "noon", "حالة 5")
