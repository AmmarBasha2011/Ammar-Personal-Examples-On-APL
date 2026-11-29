# مثال 980651 — جملة: ناخد الكلمات غير the، نطبّق أول حرف، ونطلع الحروف الأولى مدموجة (نسخة بقيم مختلفة)
# words filter nothe, map first, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980651-words-nothe-first-initials.apl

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
      r.أضف(w[0])
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("data loop"), "dl", "حالة 2")
تأكد_يساوي(ف("dog list banana light ocean"), "dlblo", "حالة 3")
تأكد_يساوي(ف("radar river banana data dog night ocean item"), "rrbddnoi", "حالة 4")
تأكد_يساوي(ف("noon planet radar light pencil fox apple loop summer"), "nprlpfals", "حالة 5")
