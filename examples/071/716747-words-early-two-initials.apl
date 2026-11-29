# مثال 716747 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق أول حرفين، ونطلع الحروف الأولى مدموجة (نسخة بقيم مختلفة)
# words filter early, map two, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716747-words-early-two-initials.apl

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
    لو w[0] < "m":
      r.أضف(w[:2])
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("silver noon"), "", "حالة 2")
تأكد_يساوي(ف("eye silver planet list purple"), "el", "حالة 3")
تأكد_يساوي(ف("planet list banana bridge item"), "lbbi", "حالة 4")
تأكد_يساوي(ف("planet purple orange over eye dog banana garden code"), "edbgc", "حالة 5")
