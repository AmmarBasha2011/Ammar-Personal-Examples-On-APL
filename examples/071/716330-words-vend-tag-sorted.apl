# مثال 716330 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق أول حرف مع الطول، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter vend, map tag, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716330-words-vend-tag-sorted.apl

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
    لو w[-1] في "aeiou":
      r.أضف(w[0] + str(طول(w)))
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("silver tent apple"), ["a5"], "حالة 2")
تأكد_يساوي(ف("tree bridge river code"), ["b6", "c4", "t4"], "حالة 3")
تأكد_يساوي(ف("night cloud summer market apple ocean market cloud"), ["a5"], "حالة 4")
تأكد_يساوي(ف("night yellow rocket loop night silver kayak jumps"), [], "حالة 5")
