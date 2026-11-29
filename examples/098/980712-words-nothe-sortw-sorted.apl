# مثال 980712 — جملة: ناخد الكلمات غير the، نطبّق حروف الكلمة مرتبة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter nothe, map sortw, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980712-words-nothe-sortw-sorted.apl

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
تأكد_يساوي(ف("tree dog banana"), ["aaabnn", "dgo", "eert"], "حالة 2")
تأكد_يساوي(ف("rocket data lazy night winter"), ["aadt", "alyz", "cekort", "einrtw", "ghint"], "حالة 3")
تأكد_يساوي(ف("rocket the list apple level list"), ["aelpp", "cekort", "eellv", "ilst", "ilst"], "حالة 4")
تأكد_يساوي(ف("loop tent garden lazy orange over level rocket orange"), ["adegnr", "aegnor", "aegnor", "alyz", "cekort", "eellv", "entt", "eorv", "loop"], "حالة 5")
