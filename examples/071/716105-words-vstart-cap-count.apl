# مثال 716105 — جملة: ناخد الكلمات اللي تبدأ بحرف متحرك، نطبّق الحرف الأول كبير، ونطلع العدد (نسخة بقيم مختلفة)
# words filter vstart, map cap, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716105-words-vstart-cap-count.apl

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
      r.أضف(w[0].علوي() + w[1:])
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("river yellow brown"), 0, "حالة 2")
تأكد_يساوي(ف("lazy market tent ocean"), 1, "حالة 3")
تأكد_يساوي(ف("planet orange the apple light market bridge list"), 2, "حالة 4")
تأكد_يساوي(ف("river quick rocket bridge level moon stone item"), 1, "حالة 5")
