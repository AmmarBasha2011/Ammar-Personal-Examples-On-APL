# مثال 454968 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق أول حرف مع الطول، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter manyv, map tag, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454968-words-manyv-tag-desc.apl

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
      r.أضف(w[0] + str(طول(w)))
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("silver summer planet"), ["s6", "s6", "p6"], "حالة 2")
تأكد_يساوي(ف("bridge garden pencil night light river"), ["r5", "p6", "g6", "b6"], "حالة 3")
تأكد_يساوي(ف("silver orange code loop purple market moon jumps"), ["s6", "p6", "o6", "m6", "m4", "l4", "c4"], "حالة 4")
تأكد_يساوي(ف("quick brown list dog silver quick market yellow"), ["y6", "s6", "q5", "q5", "m6"], "حالة 5")
