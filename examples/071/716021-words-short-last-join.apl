# مثال 716021 — جملة: ناخد الكلمات الكلمات الأقصر من 6 حروف، نطبّق آخر حرف، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter short, map last, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716021-words-short-last-join.apl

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
      r.أضف(w[-1])
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("list rocket kayak"), "t k", "حالة 2")
تأكد_يساوي(ف("list market bridge bridge data eye"), "t a e", "حالة 3")
تأكد_يساوي(ف("apple planet night level banana light tree"), "e t l t e", "حالة 4")
تأكد_يساوي(ف("tent winter planet loop radar light noon brown"), "t p r t n n", "حالة 5")
