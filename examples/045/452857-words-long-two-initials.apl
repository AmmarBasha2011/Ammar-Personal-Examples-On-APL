# مثال 452857 — جملة: ناخد الكلمات الكلمات الأطول من 4 حروف، نطبّق أول حرفين، ونطلع الحروف الأولى مدموجة (نسخة بقيم مختلفة)
# words filter long, map two, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/452857-words-long-two-initials.apl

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
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("yellow stone"), "ys", "حالة 2")
تأكد_يساوي(ف("yellow cloud summer banana item bridge"), "ycsbb", "حالة 3")
تأكد_يساوي(ف("lazy pencil brown rocket eye level"), "pbrl", "حالة 4")
تأكد_يساوي(ف("radar over item tree forest river apple"), "rfra", "حالة 5")
