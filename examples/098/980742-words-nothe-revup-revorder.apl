# مثال 980742 — جملة: ناخد الكلمات غير the، نطبّق العكس بحروف كبيرة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter nothe, map revup, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980742-words-nothe-revup-revorder.apl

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
      r.أضف(w[::-1].علوي())
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("moon summer over"), ["REVO", "REMMUS", "NOOM"], "حالة 2")
تأكد_يساوي(ف("stone brown list yellow purple level"), ["LEVEL", "ELPRUP", "WOLLEY", "TSIL", "NWORB", "ENOTS"], "حالة 3")
تأكد_يساوي(ف("level pencil lazy level the"), ["LEVEL", "YZAL", "LICNEP", "LEVEL"], "حالة 4")
تأكد_يساوي(ف("summer quick the loop garden lazy code"), ["EDOC", "YZAL", "NEDRAG", "POOL", "KCIUQ", "REMMUS"], "حالة 5")
