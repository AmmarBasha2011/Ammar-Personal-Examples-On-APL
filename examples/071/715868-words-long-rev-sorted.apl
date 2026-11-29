# مثال 715868 — جملة: ناخد الكلمات الكلمات الأطول من 3 حروف، نطبّق عكس الكلمة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter long, map rev, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/715868-words-long-rev-sorted.apl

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
      r.أضف(w[::-1])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("fox purple stone"), ["elprup", "enots"], "حالة 2")
تأكد_يساوي(ف("banana star star list planet"), ["ananab", "rats", "rats", "tenalp", "tsil"], "حالة 3")
تأكد_يساوي(ف("bridge data data winter noon window jumps"), ["atad", "atad", "egdirb", "noon", "retniw", "spmuj", "wodniw"], "حالة 4")
تأكد_يساوي(ف("bridge dog ocean noon stone fox orange"), ["egdirb", "egnaro", "enots", "naeco", "noon"], "حالة 5")
