# مثال 453071 — جملة: ناخد الكلمات اللي تبدأ بحرف متحرك، نطبّق آخر حرف، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter vstart, map last, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453071-words-vstart-last-join.apl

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
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("noon stone"), "", "حالة 2")
تأكد_يساوي(ف("star item window market loop forest"), "m", "حالة 3")
تأكد_يساوي(ف("dog eye summer winter garden rocket star planet"), "e", "حالة 4")
تأكد_يساوي(ف("star market item tree lazy tent"), "m", "حالة 5")
