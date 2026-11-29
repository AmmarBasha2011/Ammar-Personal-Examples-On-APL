# مثال 979349 — جملة: ناخد الكلمات اللي تبدأ بحرف متحرك، نطبّق طول الكلمة كنص، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter vstart, map len, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979349-words-vstart-len-sorted.apl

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
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("item apple"), ["4", "5"], "حالة 2")
تأكد_يساوي(ف("river river star tree jumps eye"), ["3"], "حالة 3")
تأكد_يساوي(ف("data yellow brown cloud bridge planet code"), [], "حالة 4")
تأكد_يساوي(ف("the quick radar yellow level loop window"), [], "حالة 5")
