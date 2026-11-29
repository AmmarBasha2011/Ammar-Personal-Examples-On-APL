# مثال 717877 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق التحويل لكبير، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter manyv, map upper, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717877-words-manyv-upper-revorder.apl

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
      r.أضف(w.علوي())
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("list"), [], "حالة 2")
تأكد_يساوي(ف("dog list window river data"), ["DATA", "RIVER", "WINDOW"], "حالة 3")
تأكد_يساوي(ف("eye moon garden yellow moon apple"), ["APPLE", "MOON", "YELLOW", "GARDEN", "MOON", "EYE"], "حالة 4")
تأكد_يساوي(ف("moon noon level tree eye item loop summer"), ["SUMMER", "LOOP", "ITEM", "EYE", "TREE", "LEVEL", "NOON", "MOON"], "حالة 5")
