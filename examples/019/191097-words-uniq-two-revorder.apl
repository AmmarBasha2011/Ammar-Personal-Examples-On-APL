# مثال 191097 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق أول حرفين، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter uniq, map two, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191097-words-uniq-two-revorder.apl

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
    لو طول(set(w)) == طول(w):
      r.أضف(w[:2])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("light over"), ["ov", "li"], "حالة 2")
تأكد_يساوي(ف("moon light window banana river kayak"), ["li"], "حالة 3")
تأكد_يساوي(ف("stone forest eye jumps winter code cloud level"), ["cl", "co", "wi", "ju", "fo", "st"], "حالة 4")
تأكد_يساوي(ف("kayak tent radar winter planet pencil data loop"), ["pe", "pl", "wi"], "حالة 5")
