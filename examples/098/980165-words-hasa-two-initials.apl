# مثال 980165 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق أول حرفين، ونطلع الحروف الأولى مدموجة (نسخة بقيم مختلفة)
# words filter hasa, map two, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980165-words-hasa-two-initials.apl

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
تأكد_يساوي(ف("level jumps loop"), "", "حالة 2")
تأكد_يساوي(ف("tree radar brown forest lazy forest"), "rl", "حالة 3")
تأكد_يساوي(ف("over cloud light jumps forest list star star"), "ss", "حالة 4")
تأكد_يساوي(ف("pencil garden orange eye light silver winter code"), "go", "حالة 5")
