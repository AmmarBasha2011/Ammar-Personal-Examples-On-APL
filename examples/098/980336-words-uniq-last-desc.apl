# مثال 980336 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق آخر حرف، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter uniq, map last, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980336-words-uniq-last-desc.apl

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
      r.أضف(w[-1])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("window night"), ["t"], "حالة 2")
تأكد_يساوي(ف("light eye tent market jumps jumps"), ["t", "t", "s", "s"], "حالة 3")
تأكد_يساوي(ف("level orange loop list silver apple"), ["t", "r", "e"], "حالة 4")
تأكد_يساوي(ف("yellow window loop item the radar pencil forest quick"), ["t", "m", "l", "k", "e"], "حالة 5")
