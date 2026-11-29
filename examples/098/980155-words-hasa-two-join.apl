# مثال 980155 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق أول حرفين، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter hasa, map two, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980155-words-hasa-two-join.apl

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
      r.أضف(w[:2])
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("pencil stone"), "", "حالة 2")
تأكد_يساوي(ف("forest stone market river tree moon"), "ma", "حالة 3")
تأكد_يساوي(ف("ocean forest loop bridge fox data yellow forest"), "oc da", "حالة 4")
تأكد_يساوي(ف("list orange yellow quick orange market"), "or or ma", "حالة 5")
