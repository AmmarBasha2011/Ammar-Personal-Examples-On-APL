# مثال 453307 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق الكلمة بين نجمتين، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter vend, map stars, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453307-words-vend-stars-join.apl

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
    لو w[-1] في "aeiou":
      r.أضف("*" + w + "*")
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("item silver"), "", "حالة 2")
تأكد_يساوي(ف("orange pencil quick jumps garden apple"), "*orange* *apple*", "حالة 3")
تأكد_يساوي(ف("tree eye brown market orange"), "*tree* *eye* *orange*", "حالة 4")
تأكد_يساوي(ف("tent river lazy tent pencil radar item banana silver"), "*banana*", "حالة 5")
