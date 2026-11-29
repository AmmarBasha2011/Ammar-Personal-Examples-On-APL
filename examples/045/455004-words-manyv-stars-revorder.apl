# مثال 455004 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق الكلمة بين نجمتين، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter manyv, map stars, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/455004-words-manyv-stars-revorder.apl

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
      r.أضف("*" + w + "*")
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("jumps river"), ["*river*"], "حالة 2")
تأكد_يساوي(ف("orange silver window tree lazy forest"), ["*forest*", "*tree*", "*window*", "*silver*", "*orange*"], "حالة 3")
تأكد_يساوي(ف("level code stone market code cloud stone"), ["*stone*", "*cloud*", "*code*", "*market*", "*stone*", "*code*", "*level*"], "حالة 4")
تأكد_يساوي(ف("over purple apple kayak pencil forest banana ocean"), ["*ocean*", "*banana*", "*forest*", "*pencil*", "*kayak*", "*apple*", "*purple*", "*over*"], "حالة 5")
