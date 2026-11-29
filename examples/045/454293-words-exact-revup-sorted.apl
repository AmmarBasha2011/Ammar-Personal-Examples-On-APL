# مثال 454293 — جملة: ناخد الكلمات اللي طولها 5 بالظبط، نطبّق العكس بحروف كبيرة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter exact, map revup, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454293-words-exact-revup-sorted.apl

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
    لو طول(w) == 5:
      r.أضف(w[::-1].علوي())
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("fox"), [], "حالة 2")
تأكد_يساوي(ف("planet moon stone pencil apple jumps"), ["ELPPA", "ENOTS", "SPMUJ"], "حالة 3")
تأكد_يساوي(ف("silver night kayak river quick river star"), ["KAYAK", "KCIUQ", "REVIR", "REVIR", "THGIN"], "حالة 4")
تأكد_يساوي(ف("tree item river light quick window lazy summer summer"), ["KCIUQ", "REVIR", "THGIL"], "حالة 5")
