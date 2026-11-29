# مثال 979406 — جملة: ناخد الكلمات اللي تبدأ بحرف متحرك، نطبّق أول حرف مع الطول، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter vstart, map tag, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979406-words-vstart-tag-sorted.apl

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
    لو w[0] في "aeiou":
      r.أضف(w[0] + str(طول(w)))
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("winter window"), [], "حالة 2")
تأكد_يساوي(ف("yellow ocean ocean bridge bridge radar"), ["o5", "o5"], "حالة 3")
تأكد_يساوي(ف("cloud fox night window the item night silver"), ["i4"], "حالة 4")
تأكد_يساوي(ف("summer loop stone winter banana level stone noon"), [], "حالة 5")
