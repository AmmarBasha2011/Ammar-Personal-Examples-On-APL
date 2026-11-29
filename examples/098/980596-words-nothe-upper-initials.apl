# مثال 980596 — جملة: ناخد الكلمات غير the، نطبّق التحويل لكبير، ونطلع الحروف الأولى مدموجة (نسخة بقيم مختلفة)
# words filter nothe, map upper, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980596-words-nothe-upper-initials.apl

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
      r.أضف(w.علوي())
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("rocket yellow"), "RY", "حالة 2")
تأكد_يساوي(ف("cloud noon pencil data"), "CNPD", "حالة 3")
تأكد_يساوي(ف("night summer bridge apple code pencil radar"), "NSBACPR", "حالة 4")
تأكد_يساوي(ف("bridge purple window summer moon summer eye"), "BPWSMSE", "حالة 5")
