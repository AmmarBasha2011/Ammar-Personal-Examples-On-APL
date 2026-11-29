# مثال 191943 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق تكرار الكلمة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter manyv, map twice, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191943-words-manyv-twice-revorder.apl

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
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("dog"), [], "حالة 2")
تأكد_يساوي(ف("light planet garden stone list"), ["stonestone", "gardengarden", "planetplanet"], "حالة 3")
تأكد_يساوي(ف("summer planet cloud pencil jumps silver pencil"), ["pencilpencil", "silversilver", "pencilpencil", "cloudcloud", "planetplanet", "summersummer"], "حالة 4")
تأكد_يساوي(ف("dog data market eye silver cloud eye cloud"), ["cloudcloud", "eyeeye", "cloudcloud", "silversilver", "eyeeye", "marketmarket", "datadata"], "حالة 5")
