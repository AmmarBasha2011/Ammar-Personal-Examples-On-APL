# مثال 190121 — جملة: ناخد الكلمات اللي تبدأ بحرف متحرك، نطبّق آخر حرف، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter vstart, map last, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190121-words-vstart-last-sorted.apl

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
      r.أضف(w[-1])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("tent"), [], "حالة 2")
تأكد_يساوي(ف("tree over bridge cloud rocket lazy"), ["r"], "حالة 3")
تأكد_يساوي(ف("quick ocean item over purple"), ["m", "n", "r"], "حالة 4")
تأكد_يساوي(ف("dog banana lazy cloud fox rocket quick orange code"), ["e"], "حالة 5")
