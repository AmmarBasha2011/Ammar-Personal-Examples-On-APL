# مثال 716132 — جملة: ناخد الكلمات اللي تبدأ بحرف متحرك، نطبّق أول حرف، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter vstart, map first, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716132-words-vstart-first-desc.apl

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
      r.أضف(w[0])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("garden apple loop"), ["a"], "حالة 2")
تأكد_يساوي(ف("stone forest kayak garden"), [], "حالة 3")
تأكد_يساوي(ف("apple level the tree jumps eye fox"), ["e", "a"], "حالة 4")
تأكد_يساوي(ف("dog forest purple garden river eye summer moon the"), ["e"], "حالة 5")
