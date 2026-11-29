# مثال 452852 — جملة: ناخد الكلمات الكلمات الأطول من 3 حروف، نطبّق أول حرفين، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter long, map two, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/452852-words-long-two-sorted.apl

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
      r.أضف(w[:2])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("stone noon"), ["no", "st"], "حالة 2")
تأكد_يساوي(ف("tent night tent item night bridge"), ["br", "it", "ni", "ni", "te", "te"], "حالة 3")
تأكد_يساوي(ف("planet noon the light noon"), ["li", "no", "no", "pl"], "حالة 4")
تأكد_يساوي(ف("silver banana noon market code quick river stone rocket"), ["ba", "co", "ma", "no", "qu", "ri", "ro", "si", "st"], "حالة 5")
