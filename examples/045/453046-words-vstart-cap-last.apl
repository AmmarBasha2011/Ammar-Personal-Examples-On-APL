# مثال 453046 — جملة: ناخد الكلمات اللي تبدأ بحرف متحرك، نطبّق الحرف الأول كبير، ونطلع آخر عنصر (نسخة بقيم مختلفة)
# words filter vstart, map cap, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453046-words-vstart-cap-last.apl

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
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("light"), "", "حالة 2")
تأكد_يساوي(ف("yellow stone summer apple"), "Apple", "حالة 3")
تأكد_يساوي(ف("over winter apple level silver apple apple bridge"), "Apple", "حالة 4")
تأكد_يساوي(ف("market the radar orange summer planet item kayak"), "Item", "حالة 5")
