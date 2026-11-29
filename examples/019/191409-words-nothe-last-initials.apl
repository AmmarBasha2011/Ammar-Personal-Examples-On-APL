# مثال 191409 — جملة: ناخد الكلمات غير the، نطبّق آخر حرف، ونطلع الحروف الأولى مدموجة (نسخة بقيم مختلفة)
# words filter nothe, map last, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191409-words-nothe-last-initials.apl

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
      r.أضف(w[-1])
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("pencil code"), "le", "حالة 2")
تأكد_يساوي(ف("eye silver purple night orange level"), "eretel", "حالة 3")
تأكد_يساوي(ف("light summer garden window stone over planet jumps"), "trnwerts", "حالة 4")
تأكد_يساوي(ف("level apple item stone ocean pencil light silver"), "lemenltr", "حالة 5")
