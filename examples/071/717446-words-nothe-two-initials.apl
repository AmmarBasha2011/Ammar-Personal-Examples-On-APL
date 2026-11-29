# مثال 717446 — جملة: ناخد الكلمات غير the، نطبّق أول حرفين، ونطلع الحروف الأولى مدموجة (نسخة بقيم مختلفة)
# words filter nothe, map two, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717446-words-nothe-two-initials.apl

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
      r.أضف(w[:2])
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("dog"), "d", "حالة 2")
تأكد_يساوي(ف("cloud tent banana level window market"), "ctblwm", "حالة 3")
تأكد_يساوي(ف("dog list bridge eye eye moon over bridge"), "dlbeemob", "حالة 4")
تأكد_يساوي(ف("orange radar lazy loop silver pencil quick brown garden"), "orllspqbg", "حالة 5")
