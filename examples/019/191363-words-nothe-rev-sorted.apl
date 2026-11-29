# مثال 191363 — جملة: ناخد الكلمات غير the، نطبّق عكس الكلمة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter nothe, map rev, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191363-words-nothe-rev-sorted.apl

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
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("light market ocean"), ["naeco", "tekram", "thgil"], "حالة 2")
تأكد_يساوي(ف("orange orange the forest cloud"), ["duolc", "egnaro", "egnaro", "tserof"], "حالة 3")
تأكد_يساوي(ف("kayak item kayak orange list stone"), ["egnaro", "enots", "kayak", "kayak", "meti", "tsil"], "حالة 4")
تأكد_يساوي(ف("silver jumps level yellow level brown"), ["level", "level", "nworb", "revlis", "spmuj", "wolley"], "حالة 5")
