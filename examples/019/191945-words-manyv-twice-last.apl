# مثال 191945 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق تكرار الكلمة، ونطلع آخر عنصر (نسخة بقيم مختلفة)
# words filter manyv, map twice, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191945-words-manyv-twice-last.apl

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
      r.أضف(w + w)
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("star rocket tree"), "treetree", "حالة 2")
تأكد_يساوي(ف("bridge night ocean tent star purple"), "purplepurple", "حالة 3")
تأكد_يساوي(ف("rocket orange jumps forest ocean quick"), "quickquick", "حالة 4")
تأكد_يساوي(ف("rocket noon silver night jumps stone ocean"), "oceanocean", "حالة 5")
