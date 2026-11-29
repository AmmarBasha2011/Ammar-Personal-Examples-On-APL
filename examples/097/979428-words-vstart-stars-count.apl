# مثال 979428 — جملة: ناخد الكلمات اللي تبدأ بحرف متحرك، نطبّق الكلمة بين نجمتين، ونطلع العدد (نسخة بقيم مختلفة)
# words filter vstart, map stars, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979428-words-vstart-stars-count.apl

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
      r.أضف("*" + w + "*")
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("window"), 0, "حالة 2")
تأكد_يساوي(ف("dog moon bridge dog river orange"), 1, "حالة 3")
تأكد_يساوي(ف("fox jumps purple ocean bridge radar item"), 2, "حالة 4")
تأكد_يساوي(ف("winter tent garden star tree pencil apple apple brown"), 2, "حالة 5")
