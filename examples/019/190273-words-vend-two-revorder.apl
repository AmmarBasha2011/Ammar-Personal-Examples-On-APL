# مثال 190273 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق أول حرفين، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter vend, map two, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190273-words-vend-two-revorder.apl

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
      r.أضف(w[:2])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("jumps"), [], "حالة 2")
تأكد_يساوي(ف("lazy garden the river"), ["th"], "حالة 3")
تأكد_يساوي(ف("moon purple loop silver forest kayak apple silver"), ["ap", "pu"], "حالة 4")
تأكد_يساوي(ف("item stone noon banana garden silver yellow moon brown"), ["ba", "st"], "حالة 5")
