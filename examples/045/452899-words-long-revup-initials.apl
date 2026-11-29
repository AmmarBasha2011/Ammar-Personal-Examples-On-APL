# مثال 452899 — جملة: ناخد الكلمات الكلمات الأطول من 3 حروف، نطبّق العكس بحروف كبيرة، ونطلع الحروف الأولى مدموجة (نسخة بقيم مختلفة)
# words filter long, map revup, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/452899-words-long-revup-initials.apl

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
    لو طول(w) > 3:
      r.أضف(w[::-1].علوي())
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("garden level"), "NL", "حالة 2")
تأكد_يساوي(ف("planet winter radar star stone"), "TRRRE", "حالة 3")
تأكد_يساوي(ف("pencil pencil noon brown jumps orange rocket lazy"), "LLNNSETY", "حالة 4")
تأكد_يساوي(ف("item the purple rocket item stone"), "METME", "حالة 5")
