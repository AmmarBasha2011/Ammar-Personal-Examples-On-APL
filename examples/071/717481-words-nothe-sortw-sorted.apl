# مثال 717481 — جملة: ناخد الكلمات غير the، نطبّق حروف الكلمة مرتبة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter nothe, map sortw, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717481-words-nothe-sortw-sorted.apl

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
      r.أضف("".ضم(sorted(w)))
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("quick orange garden"), ["adegnr", "aegnor", "cikqu"], "حالة 2")
تأكد_يساوي(ف("stone lazy yellow summer eye lazy"), ["alyz", "alyz", "eey", "ellowy", "emmrsu", "enost"], "حالة 3")
تأكد_يساوي(ف("dog market data stone list"), ["aadt", "aekmrt", "dgo", "enost", "ilst"], "حالة 4")
تأكد_يساوي(ف("stone list window river apple tree lazy tent brown"), ["aelpp", "alyz", "bnorw", "dinoww", "eert", "eirrv", "enost", "entt", "ilst"], "حالة 5")
