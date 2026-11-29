# مثال 980743 — جملة: ناخد الكلمات غير the، نطبّق العكس بحروف كبيرة، ونطلع أول عنصر (نسخة بقيم مختلفة)
# words filter nothe, map revup, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980743-words-nothe-revup-first.apl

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
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("radar winter"), "RADAR", "حالة 2")
تأكد_يساوي(ف("tree dog night the banana"), "EERT", "حالة 3")
تأكد_يساوي(ف("yellow river apple stone moon purple"), "WOLLEY", "حالة 4")
تأكد_يساوي(ف("eye night summer fox ocean fox rocket list"), "EYE", "حالة 5")
