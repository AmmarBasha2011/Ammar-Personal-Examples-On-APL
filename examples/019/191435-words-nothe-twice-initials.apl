# مثال 191435 — جملة: ناخد الكلمات غير the، نطبّق تكرار الكلمة، ونطلع الحروف الأولى مدموجة (نسخة بقيم مختلفة)
# words filter nothe, map twice, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191435-words-nothe-twice-initials.apl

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
      r.أضف(w + w)
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("garden noon loop"), "gnl", "حالة 2")
تأكد_يساوي(ف("summer loop garden code radar code"), "slgcrc", "حالة 3")
تأكد_يساوي(ف("planet stone eye moon garden"), "psemg", "حالة 4")
تأكد_يساوي(ف("level apple apple lazy level ocean"), "laallo", "حالة 5")
