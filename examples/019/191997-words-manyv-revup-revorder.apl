# مثال 191997 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق العكس بحروف كبيرة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter manyv, map revup, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191997-words-manyv-revup-revorder.apl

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
      r.أضف(w[::-1].علوي())
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("tent dog"), [], "حالة 2")
تأكد_يساوي(ف("eye fox ocean noon market garden"), ["NEDRAG", "TEKRAM", "NOON", "NAECO", "EYE"], "حالة 3")
تأكد_يساوي(ف("fox light window the dog dog code"), ["EDOC", "WODNIW"], "حالة 4")
تأكد_يساوي(ف("the banana rocket level window level fox"), ["LEVEL", "WODNIW", "LEVEL", "TEKCOR", "ANANAB"], "حالة 5")
