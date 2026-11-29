# مثال 716910 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق آخر حرف، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter hasa, map last, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716910-words-hasa-last-sorted.apl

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
    لو "a" في w:
      r.أضف(w[-1])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("window pencil fox"), [], "حالة 2")
تأكد_يساوي(ف("bridge purple purple ocean ocean stone"), ["n", "n"], "حالة 3")
تأكد_يساوي(ف("dog item radar pencil fox stone ocean"), ["n", "r"], "حالة 4")
تأكد_يساوي(ف("lazy lazy tree item purple forest eye radar"), ["r", "y", "y"], "حالة 5")
