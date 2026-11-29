# مثال 716922 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق أول حرفين، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter hasa, map two, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716922-words-hasa-two-distinct.apl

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
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("pencil"), 0, "حالة 2")
تأكد_يساوي(ف("stone purple rocket purple orange summer"), 1, "حالة 3")
تأكد_يساوي(ف("ocean moon data bridge star list noon night"), 3, "حالة 4")
تأكد_يساوي(ف("quick yellow window banana planet river"), 2, "حالة 5")
