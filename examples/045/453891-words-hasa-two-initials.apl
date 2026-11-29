# مثال 453891 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق أول حرفين، ونطلع الحروف الأولى مدموجة (نسخة بقيم مختلفة)
# words filter hasa, map two, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453891-words-hasa-two-initials.apl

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
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("apple"), "a", "حالة 2")
تأكد_يساوي(ف("tent stone brown night tent bridge"), "", "حالة 3")
تأكد_يساوي(ف("list apple the winter lazy item yellow"), "al", "حالة 4")
تأكد_يساوي(ف("list orange planet purple pencil apple star silver tent"), "opas", "حالة 5")
