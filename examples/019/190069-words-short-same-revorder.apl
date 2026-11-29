# مثال 190069 — جملة: ناخد الكلمات الكلمات الأقصر من 5 حروف، نطبّق الكلمة كما هي، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter short, map same, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190069-words-short-same-revorder.apl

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
    لو طول(w) < 5:
      r.أضف(w)
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("garden loop market"), ["loop"], "حالة 2")
تأكد_يساوي(ف("garden banana apple river"), [], "حالة 3")
تأكد_يساوي(ف("quick kayak code loop kayak item"), ["item", "loop", "code"], "حالة 4")
تأكد_يساوي(ف("noon quick fox tent quick winter"), ["tent", "fox", "noon"], "حالة 5")
