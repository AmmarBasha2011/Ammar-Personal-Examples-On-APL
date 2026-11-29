# مثال 716127 — جملة: ناخد الكلمات اللي تبدأ بحرف متحرك، نطبّق طول الكلمة كنص، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter vstart, map len, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716127-words-vstart-len-desc.apl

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
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("stone lazy"), [], "حالة 2")
تأكد_يساوي(ف("ocean stone market lazy bridge radar"), ["5"], "حالة 3")
تأكد_يساوي(ف("moon star level noon rocket kayak apple"), ["5"], "حالة 4")
تأكد_يساوي(ف("quick the eye the noon loop garden garden"), ["3"], "حالة 5")
