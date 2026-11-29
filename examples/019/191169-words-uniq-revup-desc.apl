# مثال 191169 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق العكس بحروف كبيرة، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter uniq, map revup, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191169-words-uniq-revup-desc.apl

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
تأكد_يساوي(ف("moon yellow data"), [], "حالة 2")
تأكد_يساوي(ف("moon tent winter bridge star data"), ["RETNIW", "RATS", "EGDIRB"], "حالة 3")
تأكد_يساوي(ف("code banana market garden yellow moon forest"), ["TSEROF", "TEKRAM", "NEDRAG", "EDOC"], "حالة 4")
تأكد_يساوي(ف("code brown rocket star banana apple noon planet planet"), ["TENALP", "TENALP", "TEKCOR", "RATS", "NWORB", "EDOC"], "حالة 5")
