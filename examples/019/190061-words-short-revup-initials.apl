# مثال 190061 — جملة: ناخد الكلمات الكلمات الأقصر من 6 حروف، نطبّق العكس بحروف كبيرة، ونطلع الحروف الأولى مدموجة (نسخة بقيم مختلفة)
# words filter short, map revup, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190061-words-short-revup-initials.apl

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
      r.أضف(w[::-1].علوي())
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("loop rocket stone"), "PE", "حالة 2")
تأكد_يساوي(ف("cloud market orange cloud the"), "DDE", "حالة 3")
تأكد_يساوي(ف("fox orange star eye pencil light night brown"), "XRETTN", "حالة 4")
تأكد_يساوي(ف("river eye night radar forest forest quick"), "RETRK", "حالة 5")
