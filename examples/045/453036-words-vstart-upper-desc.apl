# مثال 453036 — جملة: ناخد الكلمات اللي تبدأ بحرف متحرك، نطبّق التحويل لكبير، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter vstart, map upper, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453036-words-vstart-upper-desc.apl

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
      r.أضف(w.علوي())
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("apple cloud"), ["APPLE"], "حالة 2")
تأكد_يساوي(ف("silver jumps silver kayak planet"), [], "حالة 3")
تأكد_يساوي(ف("eye river market winter rocket data tree kayak"), ["EYE"], "حالة 4")
تأكد_يساوي(ف("loop rocket over the loop over tree apple"), ["OVER", "OVER", "APPLE"], "حالة 5")
