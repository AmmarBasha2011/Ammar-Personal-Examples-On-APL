# مثال 717433 — جملة: ناخد الكلمات غير the، نطبّق آخر حرف، ونطلع الحروف الأولى مدموجة (نسخة بقيم مختلفة)
# words filter nothe, map last, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717433-words-nothe-last-initials.apl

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
تأكد_يساوي(ف("star dog bridge"), "rge", "حالة 2")
تأكد_يساوي(ف("cloud star pencil planet noon"), "drltn", "حالة 3")
تأكد_يساوي(ف("market over jumps dog silver purple over apple"), "trsgrere", "حالة 4")
تأكد_يساوي(ف("data silver yellow cloud data summer"), "arwdar", "حالة 5")
