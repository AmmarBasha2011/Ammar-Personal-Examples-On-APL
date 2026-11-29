# مثال 454719 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق أول حرفين، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter late, map two, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454719-words-late-two-revorder.apl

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
تأكد_يساوي(ف("data night silver"), ["si", "ni"], "حالة 2")
تأكد_يساوي(ف("apple level brown stone apple river"), ["ri", "st"], "حالة 3")
تأكد_يساوي(ف("yellow dog star rocket jumps cloud quick"), ["qu", "ro", "st", "ye"], "حالة 4")
تأكد_يساوي(ف("ocean dog loop radar tree night"), ["ni", "tr", "ra", "oc"], "حالة 5")
