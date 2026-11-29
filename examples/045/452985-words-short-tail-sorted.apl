# مثال 452985 — جملة: ناخد الكلمات الكلمات الأقصر من 6 حروف، نطبّق الكلمة بدون أول حرف، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter short, map tail, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/452985-words-short-tail-sorted.apl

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
    لو طول(w) < 6:
      r.أضف(w[1:])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("code"), ["ode"], "حالة 2")
تأكد_يساوي(ف("purple winter pencil item"), ["tem"], "حالة 3")
تأكد_يساوي(ف("quick over market level fox"), ["evel", "ox", "uick", "ver"], "حالة 4")
تأكد_يساوي(ف("pencil cloud garden brown tree silver loop noon lazy"), ["azy", "loud", "oon", "oop", "ree", "rown"], "حالة 5")
