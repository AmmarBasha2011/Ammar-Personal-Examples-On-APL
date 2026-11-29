# مثال 190798 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق العكس بحروف كبيرة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter early, map revup, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190798-words-early-revup-sorted.apl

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
      r.أضف(w[::-1].علوي())
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("quick"), [], "حالة 2")
تأكد_يساوي(ف("market tree night night tent"), [], "حالة 3")
تأكد_يساوي(ف("orange light level fox yellow"), ["LEVEL", "THGIL", "XOF"], "حالة 4")
تأكد_يساوي(ف("star rocket kayak tent jumps data brown dog"), ["ATAD", "GOD", "KAYAK", "NWORB", "SPMUJ"], "حالة 5")
