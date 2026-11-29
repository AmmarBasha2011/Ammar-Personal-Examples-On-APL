# مثال 191740 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق أول حرفين، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter late, map two, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191740-words-late-two-revorder.apl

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
    لو w[0] >= "m":
      r.أضف(w[:2])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("rocket stone"), ["st", "ro"], "حالة 2")
تأكد_يساوي(ف("level loop moon stone quick"), ["qu", "st", "mo"], "حالة 3")
تأكد_يساوي(ف("summer pencil window window item night"), ["ni", "wi", "wi", "pe", "su"], "حالة 4")
تأكد_يساوي(ف("forest winter pencil kayak radar purple"), ["pu", "ra", "pe", "wi"], "حالة 5")
