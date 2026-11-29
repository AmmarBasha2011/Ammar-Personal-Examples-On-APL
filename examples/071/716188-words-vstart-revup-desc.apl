# مثال 716188 — جملة: ناخد الكلمات اللي تبدأ بحرف متحرك، نطبّق العكس بحروف كبيرة، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter vstart, map revup, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716188-words-vstart-revup-desc.apl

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
      r.أضف(w[::-1].علوي())
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("kayak"), [], "حالة 2")
تأكد_يساوي(ف("summer light loop eye dog forest"), ["EYE"], "حالة 3")
تأكد_يساوي(ف("planet light kayak tree quick"), [], "حالة 4")
تأكد_يساوي(ف("level garden light ocean rocket planet tent planet"), ["NAECO"], "حالة 5")
