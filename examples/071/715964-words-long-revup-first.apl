# مثال 715964 — جملة: ناخد الكلمات الكلمات الأطول من 5 حروف، نطبّق العكس بحروف كبيرة، ونطلع أول عنصر (نسخة بقيم مختلفة)
# words filter long, map revup, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/715964-words-long-revup-first.apl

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
    لو طول(w) > 5:
      r.أضف(w[::-1].علوي())
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("stone pencil"), "LICNEP", "حالة 2")
تأكد_يساوي(ف("yellow bridge stone stone light jumps"), "WOLLEY", "حالة 3")
تأكد_يساوي(ف("lazy bridge summer data winter rocket"), "EGDIRB", "حالة 4")
تأكد_يساوي(ف("summer forest loop night moon light apple jumps pencil"), "REMMUS", "حالة 5")
