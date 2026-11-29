# مثال 979343 — جملة: ناخد الكلمات اللي تبدأ بحرف متحرك، نطبّق عكس الكلمة، ونطلع مجموع الأطوال (نسخة بقيم مختلفة)
# words filter vstart, map rev, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979343-words-vstart-rev-chars.apl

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
      r.أضف(w[::-1])
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("garden tree"), 0, "حالة 2")
تأكد_يساوي(ف("lazy fox banana noon fox night"), 0, "حالة 3")
تأكد_يساوي(ف("bridge forest noon summer jumps level code apple"), 5, "حالة 4")
تأكد_يساوي(ف("brown radar data river moon item winter silver noon"), 4, "حالة 5")
