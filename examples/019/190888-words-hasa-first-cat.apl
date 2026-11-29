# مثال 190888 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق أول حرف، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter hasa, map first, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190888-words-hasa-first-cat.apl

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
    لو "a" في w:
      r.أضف(w[0])
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("code"), "", "حالة 2")
تأكد_يساوي(ف("market moon planet noon rocket summer"), "mp", "حالة 3")
تأكد_يساوي(ف("apple ocean apple radar forest radar radar"), "aoarrr", "حالة 4")
تأكد_يساوي(ف("apple night list river fox light purple dog orange"), "ao", "حالة 5")
