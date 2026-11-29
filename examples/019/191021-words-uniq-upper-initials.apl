# مثال 191021 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق التحويل لكبير، ونطلع الحروف الأولى مدموجة (نسخة بقيم مختلفة)
# words filter uniq, map upper, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191021-words-uniq-upper-initials.apl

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
    لو طول(set(w)) == طول(w):
      r.أضف(w.علوي())
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("jumps yellow light"), "JL", "حالة 2")
تأكد_يساوي(ف("purple forest summer level"), "F", "حالة 3")
تأكد_يساوي(ف("market yellow summer list tent moon jumps"), "MLJ", "حالة 4")
تأكد_يساوي(ف("night ocean brown banana fox summer quick"), "NOBFQ", "حالة 5")
