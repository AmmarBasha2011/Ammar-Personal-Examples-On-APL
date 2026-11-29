# مثال 981163 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق أول حرف، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter manyv, map first, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/981163-words-manyv-first-desc.apl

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
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("over bridge"), ["o", "b"], "حالة 2")
تأكد_يساوي(ف("jumps yellow kayak banana river eye"), ["y", "r", "k", "e", "b"], "حالة 3")
تأكد_يساوي(ف("over code rocket stone level tree"), ["t", "s", "r", "o", "l", "c"], "حالة 4")
تأكد_يساوي(ف("window item noon stone bridge yellow river bridge"), ["y", "w", "s", "r", "n", "i", "b", "b"], "حالة 5")
