# مثال 717184 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق العكس بحروف كبيرة، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter uniq, map revup, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717184-words-uniq-revup-desc.apl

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
    لو طول(set(w)) == طول(w):
      r.أضف(w[::-1].علوي())
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("noon tent"), [], "حالة 2")
تأكد_يساوي(ف("ocean loop silver orange lazy"), ["YZAL", "REVLIS", "NAECO", "EGNARO"], "حالة 3")
تأكد_يساوي(ف("lazy level silver kayak quick fox"), ["YZAL", "XOF", "REVLIS", "KCIUQ"], "حالة 4")
تأكد_يساوي(ف("bridge kayak dog radar item window"), ["METI", "GOD", "EGDIRB"], "حالة 5")
