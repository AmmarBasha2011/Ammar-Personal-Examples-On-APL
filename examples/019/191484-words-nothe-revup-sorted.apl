# مثال 191484 — جملة: ناخد الكلمات غير the، نطبّق العكس بحروف كبيرة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter nothe, map revup, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191484-words-nothe-revup-sorted.apl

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
      r.أضف(w[::-1].علوي())
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("brown orange"), ["EGNARO", "NWORB"], "حالة 2")
تأكد_يساوي(ف("silver orange moon fox data banana"), ["ANANAB", "ATAD", "EGNARO", "NOOM", "REVLIS", "XOF"], "حالة 3")
تأكد_يساوي(ف("pencil dog jumps over radar"), ["GOD", "LICNEP", "RADAR", "REVO", "SPMUJ"], "حالة 4")
تأكد_يساوي(ف("bridge garden river garden brown pencil winter"), ["EGDIRB", "LICNEP", "NEDRAG", "NEDRAG", "NWORB", "RETNIW", "REVIR"], "حالة 5")
