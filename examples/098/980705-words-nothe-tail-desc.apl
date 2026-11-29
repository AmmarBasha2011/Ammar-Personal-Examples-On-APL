# مثال 980705 — جملة: ناخد الكلمات غير the، نطبّق الكلمة بدون أول حرف، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter nothe, map tail, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980705-words-nothe-tail-desc.apl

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
      r.أضف(w[1:])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("loop"), ["oop"], "حالة 2")
تأكد_يساوي(ف("stone noon tree moon"), ["tone", "ree", "oon", "oon"], "حالة 3")
تأكد_يساوي(ف("orange tent quick jumps stone level"), ["umps", "uick", "tone", "range", "evel", "ent"], "حالة 4")
تأكد_يساوي(ف("night noon the tent item orange planet rocket"), ["tem", "range", "oon", "ocket", "lanet", "ight", "ent"], "حالة 5")
