# مثال 191032 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق الحرف الأول كبير، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter uniq, map cap, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191032-words-uniq-cap-revorder.apl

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
      r.أضف(w[0].علوي() + w[1:])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("orange quick jumps"), ["Jumps", "Quick", "Orange"], "حالة 2")
تأكد_يساوي(ف("over yellow eye banana cloud night"), ["Night", "Cloud", "Over"], "حالة 3")
تأكد_يساوي(ف("market silver garden radar stone garden garden"), ["Garden", "Garden", "Stone", "Garden", "Silver", "Market"], "حالة 4")
تأكد_يساوي(ف("silver brown pencil purple fox the"), ["The", "Fox", "Pencil", "Brown", "Silver"], "حالة 5")
