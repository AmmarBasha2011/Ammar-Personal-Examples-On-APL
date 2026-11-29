# مثال 452858 — جملة: ناخد الكلمات الكلمات الأطول من 4 حروف، نطبّق أول حرفين، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter long, map two, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/452858-words-long-two-desc.apl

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
    لو طول(w) > 4:
      r.أضف(w[:2])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("summer market yellow"), ["ye", "su", "ma"], "حالة 2")
تأكد_يساوي(ف("forest winter summer winter light"), ["wi", "wi", "su", "li", "fo"], "حالة 3")
تأكد_يساوي(ف("silver river code apple radar"), ["si", "ri", "ra", "ap"], "حالة 4")
تأكد_يساوي(ف("star radar orange night dog cloud eye fox"), ["ra", "or", "ni", "cl"], "حالة 5")
