# مثال 453129 — جملة: ناخد الكلمات اللي تبدأ بحرف متحرك، نطبّق العكس بحروف كبيرة، ونطلع متوسط الطول (قسمة صحيحة) (نسخة بقيم مختلفة)
# words filter vstart, map revup, reduce avglen
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453129-words-vstart-revup-avglen.apl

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
  لو طول(r) == 0:
    ارجع 0
  ارجع sum([طول(y) لكل y في r]) // طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("forest"), 0, "حالة 2")
تأكد_يساوي(ف("data quick light orange brown"), 6, "حالة 3")
تأكد_يساوي(ف("window banana noon winter orange fox ocean star"), 5, "حالة 4")
تأكد_يساوي(ف("planet pencil purple quick planet kayak tent ocean brown"), 5, "حالة 5")
