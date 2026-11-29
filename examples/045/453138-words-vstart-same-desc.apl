# مثال 453138 — جملة: ناخد الكلمات اللي تبدأ بحرف متحرك، نطبّق الكلمة كما هي، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter vstart, map same, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453138-words-vstart-same-desc.apl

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
      r.أضف(w)
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("apple"), ["apple"], "حالة 2")
تأكد_يساوي(ف("eye moon ocean moon garden"), ["ocean", "eye"], "حالة 3")
تأكد_يساوي(ف("brown moon lazy window jumps lazy kayak yellow"), [], "حالة 4")
تأكد_يساوي(ف("summer tent pencil noon market quick moon apple data"), ["apple"], "حالة 5")
