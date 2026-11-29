# مثال 454880 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق أول حرف، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter manyv, map first, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454880-words-manyv-first-sorted.apl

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
    لو طول([c لكل c في w لو c في "aeiou"]) > 1:
      r.أضف(w[0])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("winter forest"), ["f", "w"], "حالة 2")
تأكد_يساوي(ف("loop stone moon ocean"), ["l", "m", "o", "s"], "حالة 3")
تأكد_يساوي(ف("yellow forest list radar loop item"), ["f", "i", "l", "r", "y"], "حالة 4")
تأكد_يساوي(ف("quick jumps stone orange silver kayak brown noon orange"), ["k", "n", "o", "o", "q", "s", "s"], "حالة 5")
