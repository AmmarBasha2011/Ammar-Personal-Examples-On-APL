# مثال 716111 — جملة: ناخد الكلمات اللي تبدأ بحرف متحرك، نطبّق الحرف الأول كبير، ونطلع الحروف الأولى مدموجة (نسخة بقيم مختلفة)
# words filter vstart, map cap, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716111-words-vstart-cap-initials.apl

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
    لو w[0] في "aeiou":
      r.أضف(w[0].علوي() + w[1:])
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("banana banana over"), "O", "حالة 2")
تأكد_يساوي(ف("orange lazy banana the banana"), "O", "حالة 3")
تأكد_يساوي(ف("pencil night lazy purple the cloud"), "", "حالة 4")
تأكد_يساوي(ف("fox stone code window orange banana the ocean pencil"), "OO", "حالة 5")
