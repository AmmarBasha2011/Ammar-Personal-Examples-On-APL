# مثال 980740 — جملة: ناخد الكلمات غير the، نطبّق العكس بحروف كبيرة، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter nothe, map revup, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980740-words-nothe-revup-distinct.apl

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
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("radar"), 1, "حالة 2")
تأكد_يساوي(ف("moon stone orange fox"), 4, "حالة 3")
تأكد_يساوي(ف("silver loop cloud planet rocket tent tree summer"), 8, "حالة 4")
تأكد_يساوي(ف("silver item level quick jumps light purple light ocean"), 8, "حالة 5")
