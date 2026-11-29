# مثال 980160 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق أول حرفين، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter hasa, map two, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980160-words-hasa-two-distinct.apl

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
تأكد_يساوي(ف("pencil star"), 1, "حالة 2")
تأكد_يساوي(ف("apple eye garden purple"), 2, "حالة 3")
تأكد_يساوي(ف("cloud banana lazy market star river list rocket"), 4, "حالة 4")
تأكد_يساوي(ف("garden orange radar fox jumps jumps eye"), 3, "حالة 5")
