# مثال 716689 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق عكس الكلمة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter early, map rev, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716689-words-early-rev-sorted.apl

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
    لو w[0] < "m":
      r.أضف(w[::-1])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("banana"), ["ananab"], "حالة 2")
تأكد_يساوي(ف("star dog loop purple apple over"), ["elppa", "god", "pool"], "حالة 3")
تأكد_يساوي(ف("brown pencil fox jumps apple"), ["elppa", "nworb", "spmuj", "xof"], "حالة 4")
تأكد_يساوي(ف("summer garden over item data brown"), ["atad", "meti", "nedrag", "nworb"], "حالة 5")
