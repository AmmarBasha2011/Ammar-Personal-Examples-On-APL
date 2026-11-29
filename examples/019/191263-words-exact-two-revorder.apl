# مثال 191263 — جملة: ناخد الكلمات اللي طولها 6 بالظبط، نطبّق أول حرفين، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter exact, map two, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191263-words-exact-two-revorder.apl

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
    لو طول(w) == 6:
      r.أضف(w[:2])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("cloud"), [], "حالة 2")
تأكد_يساوي(ف("over pencil yellow cloud window radar"), ["wi", "ye", "pe"], "حالة 3")
تأكد_يساوي(ف("pencil purple list noon pencil tree"), ["pe", "pu", "pe"], "حالة 4")
تأكد_يساوي(ف("noon summer purple window window data list tree"), ["wi", "wi", "pu", "su"], "حالة 5")
