# مثال 453087 — جملة: ناخد الكلمات اللي تبدأ بحرف متحرك، نطبّق تكرار الكلمة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter vstart, map twice, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453087-words-vstart-twice-sorted.apl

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
      r.أضف(w + w)
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("window winter tree"), [], "حالة 2")
تأكد_يساوي(ف("orange dog quick tree forest forest"), ["orangeorange"], "حالة 3")
تأكد_يساوي(ف("pencil jumps orange item item"), ["itemitem", "itemitem", "orangeorange"], "حالة 4")
تأكد_يساوي(ف("silver loop apple jumps dog planet cloud"), ["appleapple"], "حالة 5")
