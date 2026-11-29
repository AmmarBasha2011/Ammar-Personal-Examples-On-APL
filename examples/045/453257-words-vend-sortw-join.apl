# مثال 453257 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق حروف الكلمة مرتبة، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter vend, map sortw, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453257-words-vend-sortw-join.apl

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
      r.أضف("".ضم(sorted(w)))
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("pencil"), "", "حالة 2")
تأكد_يساوي(ف("window rocket winter star dog planet"), "", "حالة 3")
تأكد_يساوي(ف("radar market code river banana"), "cdeo aaabnn", "حالة 4")
تأكد_يساوي(ف("item silver brown rocket moon banana cloud banana ocean"), "aaabnn aaabnn", "حالة 5")
