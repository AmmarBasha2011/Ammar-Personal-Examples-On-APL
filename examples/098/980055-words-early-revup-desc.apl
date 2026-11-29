# مثال 980055 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق العكس بحروف كبيرة، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter early, map revup, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980055-words-early-revup-desc.apl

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
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("radar"), [], "حالة 2")
تأكد_يساوي(ف("list moon stone item level ocean"), ["TSIL", "METI", "LEVEL"], "حالة 3")
تأكد_يساوي(ف("noon banana rocket apple level loop"), ["POOL", "LEVEL", "ELPPA", "ANANAB"], "حالة 4")
تأكد_يساوي(ف("radar purple jumps winter dog garden"), ["SPMUJ", "NEDRAG", "GOD"], "حالة 5")
