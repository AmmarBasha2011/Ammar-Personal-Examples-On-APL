# مثال 454022 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق عكس الكلمة، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter uniq, map rev, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454022-words-uniq-rev-desc.apl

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
      r.أضف(w[::-1])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("moon ocean stone"), ["naeco", "enots"], "حالة 2")
تأكد_يساوي(ف("lazy eye pencil kayak star star"), ["yzal", "rats", "rats", "licnep"], "حالة 3")
تأكد_يساوي(ف("stone garden lazy yellow kayak apple"), ["yzal", "nedrag", "enots"], "حالة 4")
تأكد_يساوي(ف("apple light orange winter quick market item"), ["thgil", "tekram", "retniw", "meti", "kciuq", "egnaro"], "حالة 5")
