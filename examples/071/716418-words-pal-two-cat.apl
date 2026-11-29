# مثال 716418 — جملة: ناخد الكلمات المتماثلة، نطبّق أول حرفين، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter pal, map two, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716418-words-pal-two-cat.apl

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
      r.أضف(w[:2])
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("apple planet"), "", "حالة 2")
تأكد_يساوي(ف("kayak eye star market level over"), "kaeyle", "حالة 3")
تأكد_يساوي(ف("market banana garden loop eye eye garden kayak"), "eyeyka", "حالة 4")
تأكد_يساوي(ف("ocean cloud tent apple list rocket purple silver tent"), "", "حالة 5")
