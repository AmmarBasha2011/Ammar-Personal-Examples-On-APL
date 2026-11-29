# مثال 979805 — جملة: ناخد الكلمات طولها زوجي، نطبّق تكرار الكلمة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter evlen, map twice, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979805-words-evlen-twice-sorted.apl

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
    لو طول(w) % 2 == 0:
      r.أضف(w + w)
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("tent"), ["tenttent"], "حالة 2")
تأكد_يساوي(ف("tent cloud apple tent rocket forest"), ["forestforest", "rocketrocket", "tenttent", "tenttent"], "حالة 3")
تأكد_يساوي(ف("level purple forest brown noon night"), ["forestforest", "noonnoon", "purplepurple"], "حالة 4")
تأكد_يساوي(ف("cloud fox moon noon noon jumps tent radar"), ["moonmoon", "noonnoon", "noonnoon", "tenttent"], "حالة 5")
