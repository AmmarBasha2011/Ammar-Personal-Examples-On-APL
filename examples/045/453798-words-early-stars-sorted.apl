# مثال 453798 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق الكلمة بين نجمتين، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter early, map stars, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453798-words-early-stars-sorted.apl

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
    لو w[0] < "m":
      r.أضف("*" + w + "*")
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("garden market light"), ["*garden*", "*light*"], "حالة 2")
تأكد_يساوي(ف("forest code tent purple jumps"), ["*code*", "*forest*", "*jumps*"], "حالة 3")
تأكد_يساوي(ف("ocean quick jumps jumps data summer code"), ["*code*", "*data*", "*jumps*", "*jumps*"], "حالة 4")
تأكد_يساوي(ف("jumps banana market ocean fox bridge"), ["*banana*", "*bridge*", "*fox*", "*jumps*"], "حالة 5")
