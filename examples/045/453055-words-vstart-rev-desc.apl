# مثال 453055 — جملة: ناخد الكلمات اللي تبدأ بحرف متحرك، نطبّق عكس الكلمة، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter vstart, map rev, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453055-words-vstart-rev-desc.apl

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
    لو w[0] في "aeiou":
      r.أضف(w[::-1])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("bridge list banana"), [], "حالة 2")
تأكد_يساوي(ف("pencil market star dog ocean"), ["naeco"], "حالة 3")
تأكد_يساوي(ف("level river window item loop"), ["meti"], "حالة 4")
تأكد_يساوي(ف("eye market bridge cloud noon code winter apple"), ["eye", "elppa"], "حالة 5")
