# مثال 453030 — جملة: ناخد الكلمات اللي تبدأ بحرف متحرك، نطبّق التحويل لكبير، ونطلع العدد (نسخة بقيم مختلفة)
# words filter vstart, map upper, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453030-words-vstart-upper-count.apl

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
      r.أضف(w.علوي())
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("orange dog"), 1, "حالة 2")
تأكد_يساوي(ف("market item purple purple moon over"), 2, "حالة 3")
تأكد_يساوي(ف("purple window the apple planet yellow garden"), 1, "حالة 4")
تأكد_يساوي(ف("tent tree dog dog winter planet window"), 0, "حالة 5")
