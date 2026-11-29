# مثال 454465 — جملة: ناخد الكلمات غير the، نطبّق أول حرف مع الطول، ونطلع الحروف الأولى مدموجة (نسخة بقيم مختلفة)
# words filter nothe, map tag, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454465-words-nothe-tag-initials.apl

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
    لو w != "the":
      r.أضف(w[0] + str(طول(w)))
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("quick"), "q", "حالة 2")
تأكد_يساوي(ف("eye level forest garden dog brown"), "elfgdb", "حالة 3")
تأكد_يساوي(ف("bridge ocean garden radar noon"), "bogrn", "حالة 4")
تأكد_يساوي(ف("loop ocean jumps jumps kayak over pencil"), "lojjkop", "حالة 5")
