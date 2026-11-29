# مثال 979392 — جملة: ناخد الكلمات اللي تبدأ بحرف متحرك، نطبّق الكلمة بدون أول حرف، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter vstart, map tail, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979392-words-vstart-tail-desc.apl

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
      r.أضف(w[1:])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("data eye"), ["ye"], "حالة 2")
تأكد_يساوي(ف("tree stone the silver purple"), [], "حالة 3")
تأكد_يساوي(ف("eye pencil lazy item river forest"), ["ye", "tem"], "حالة 4")
تأكد_يساوي(ف("apple over list night rocket window cloud dog"), ["ver", "pple"], "حالة 5")
