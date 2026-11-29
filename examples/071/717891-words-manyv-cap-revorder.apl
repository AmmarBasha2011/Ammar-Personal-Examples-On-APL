# مثال 717891 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق الحرف الأول كبير، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter manyv, map cap, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717891-words-manyv-cap-revorder.apl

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
      r.أضف(w[0].علوي() + w[1:])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("pencil"), ["Pencil"], "حالة 2")
تأكد_يساوي(ف("apple jumps orange tree moon"), ["Moon", "Tree", "Orange", "Apple"], "حالة 3")
تأكد_يساوي(ف("river tree eye summer garden winter over purple"), ["Purple", "Over", "Winter", "Garden", "Summer", "Eye", "Tree", "River"], "حالة 4")
تأكد_يساوي(ف("garden kayak code dog tree silver banana winter"), ["Winter", "Banana", "Silver", "Tree", "Code", "Kayak", "Garden"], "حالة 5")
