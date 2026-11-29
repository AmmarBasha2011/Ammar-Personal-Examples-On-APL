# مثال 191477 — جملة: ناخد الكلمات غير the، نطبّق أول حرف مع الطول، ونطلع الحروف الأولى مدموجة (نسخة بقيم مختلفة)
# words filter nothe, map tag, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191477-words-nothe-tag-initials.apl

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
تأكد_يساوي(ف("apple dog pencil"), "adp", "حالة 2")
تأكد_يساوي(ف("apple tent tent light bridge radar"), "attlbr", "حالة 3")
تأكد_يساوي(ف("apple brown lazy stone rocket fox"), "ablsrf", "حالة 4")
تأكد_يساوي(ف("lazy orange tree night data summer orange lazy"), "lotndsol", "حالة 5")
