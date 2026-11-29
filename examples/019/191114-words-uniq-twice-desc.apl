# مثال 191114 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق تكرار الكلمة، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter uniq, map twice, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191114-words-uniq-twice-desc.apl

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
      r.أضف(w + w)
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("the"), ["thethe"], "حالة 2")
تأكد_يساوي(ف("fox window over apple"), ["overover", "foxfox"], "حالة 3")
تأكد_يساوي(ف("stone code tent dog brown"), ["stonestone", "dogdog", "codecode", "brownbrown"], "حالة 4")
تأكد_يساوي(ف("banana banana loop bridge winter pencil"), ["winterwinter", "pencilpencil", "bridgebridge"], "حالة 5")
