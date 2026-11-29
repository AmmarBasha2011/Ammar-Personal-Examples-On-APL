# مثال 454906 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق أول حرفين، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter manyv, map two, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454906-words-manyv-two-sorted.apl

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
      r.أضف(w[:2])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("orange"), ["or"], "حالة 2")
تأكد_يساوي(ف("star purple light banana cloud brown"), ["ba", "cl", "pu"], "حالة 3")
تأكد_يساوي(ف("night eye rocket yellow radar code window silver"), ["co", "ey", "ra", "ro", "si", "wi", "ye"], "حالة 4")
تأكد_يساوي(ف("noon radar code jumps jumps pencil moon ocean"), ["co", "mo", "no", "oc", "pe", "ra"], "حالة 5")
