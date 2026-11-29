# مثال 715914 — جملة: ناخد الكلمات الكلمات الأطول من 4 حروف، نطبّق أول حرفين، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter long, map two, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/715914-words-long-two-revorder.apl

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
    لو طول(w) > 4:
      r.أضف(w[:2])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("jumps winter"), ["wi", "ju"], "حالة 2")
تأكد_يساوي(ف("bridge apple tent pencil banana"), ["ba", "pe", "ap", "br"], "حالة 3")
تأكد_يساوي(ف("radar noon data eye rocket summer forest"), ["fo", "su", "ro", "ra"], "حالة 4")
تأكد_يساوي(ف("loop window planet stone loop stone planet river"), ["ri", "pl", "st", "st", "pl", "wi"], "حالة 5")
