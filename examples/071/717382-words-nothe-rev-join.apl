# مثال 717382 — جملة: ناخد الكلمات غير the، نطبّق عكس الكلمة، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter nothe, map rev, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717382-words-nothe-rev-join.apl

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
      r.أضف(w[::-1])
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("brown"), "nworb", "حالة 2")
تأكد_يساوي(ف("forest lazy tent planet"), "tserof yzal tnet tenalp", "حالة 3")
تأكد_يساوي(ف("banana lazy moon code radar the"), "ananab yzal noom edoc radar", "حالة 4")
تأكد_يساوي(ف("stone orange garden stone fox tree quick stone"), "enots egnaro nedrag enots xof eert kciuq enots", "حالة 5")
