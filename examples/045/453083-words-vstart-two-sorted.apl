# مثال 453083 — جملة: ناخد الكلمات اللي تبدأ بحرف متحرك، نطبّق أول حرفين، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter vstart, map two, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453083-words-vstart-two-sorted.apl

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
      r.أضف(w[:2])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("over"), ["ov"], "حالة 2")
تأكد_يساوي(ف("star star summer loop pencil"), [], "حالة 3")
تأكد_يساوي(ف("moon jumps stone market jumps item"), ["it"], "حالة 4")
تأكد_يساوي(ف("purple kayak tree apple list pencil orange list river"), ["ap", "or"], "حالة 5")
