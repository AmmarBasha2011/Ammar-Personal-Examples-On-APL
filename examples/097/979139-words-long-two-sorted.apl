# مثال 979139 — جملة: ناخد الكلمات الكلمات الأطول من 4 حروف، نطبّق أول حرفين، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter long, map two, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979139-words-long-two-sorted.apl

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
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("banana pencil"), ["ba", "pe"], "حالة 2")
تأكد_يساوي(ف("pencil market light yellow river lazy"), ["li", "ma", "pe", "ri", "ye"], "حالة 3")
تأكد_يساوي(ف("silver tent ocean river over bridge"), ["br", "oc", "ri", "si"], "حالة 4")
تأكد_يساوي(ف("tree radar night lazy banana radar data yellow stone"), ["ba", "ni", "ra", "ra", "st", "ye"], "حالة 5")
