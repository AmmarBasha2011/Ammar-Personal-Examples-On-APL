# مثال 453059 — جملة: ناخد الكلمات اللي تبدأ بحرف متحرك، نطبّق طول الكلمة كنص، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter vstart, map len, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453059-words-vstart-len-distinct.apl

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
      r.أضف(str(طول(w)))
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("garden forest"), 0, "حالة 2")
تأكد_يساوي(ف("pencil the level summer winter"), 0, "حالة 3")
تأكد_يساوي(ف("tent list bridge forest eye moon data"), 1, "حالة 4")
تأكد_يساوي(ف("list window window market kayak lazy level item apple"), 2, "حالة 5")
