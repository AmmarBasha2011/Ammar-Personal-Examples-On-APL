# مثال 452895 — جملة: ناخد الكلمات الكلمات الأطول من 3 حروف، نطبّق العكس بحروف كبيرة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter long, map revup, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/452895-words-long-revup-sorted.apl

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
      r.أضف(w[::-1].علوي())
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("planet winter ocean"), ["NAECO", "RETNIW", "TENALP"], "حالة 2")
تأكد_يساوي(ف("code over purple moon lazy item"), ["EDOC", "ELPRUP", "METI", "NOOM", "REVO", "YZAL"], "حالة 3")
تأكد_يساوي(ف("tent data silver over window code"), ["ATAD", "EDOC", "REVLIS", "REVO", "TNET", "WODNIW"], "حالة 4")
تأكد_يساوي(ف("quick kayak fox item jumps market planet"), ["KAYAK", "KCIUQ", "METI", "SPMUJ", "TEKRAM", "TENALP"], "حالة 5")
