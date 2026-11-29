# مثال 190329 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق أول حرف مع الطول، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter vend, map tag, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190329-words-vend-tag-desc.apl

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
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("the lazy planet"), ["t3"], "حالة 2")
تأكد_يساوي(ف("yellow cloud yellow the ocean tent"), ["t3"], "حالة 3")
تأكد_يساوي(ف("brown tent banana window over pencil moon radar"), ["b6"], "حالة 4")
تأكد_يساوي(ف("silver noon river ocean planet orange tent data"), ["o6", "d4"], "حالة 5")
