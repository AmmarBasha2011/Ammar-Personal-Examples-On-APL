# مثال 979380 — جملة: ناخد الكلمات اللي تبدأ بحرف متحرك، نطبّق تكرار الكلمة، ونطلع مجموع الأطوال (نسخة بقيم مختلفة)
# words filter vstart, map twice, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979380-words-vstart-twice-chars.apl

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
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("bridge"), 0, "حالة 2")
تأكد_يساوي(ف("apple item tree loop the window"), 18, "حالة 3")
تأكد_يساوي(ف("yellow brown planet orange winter"), 12, "حالة 4")
تأكد_يساوي(ف("star star ocean silver silver tree garden orange"), 22, "حالة 5")
