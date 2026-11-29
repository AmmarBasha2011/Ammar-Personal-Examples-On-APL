# مثال 453433 — جملة: ناخد الكلمات طولها زوجي، نطبّق التحويل لكبير، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter evlen, map upper, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453433-words-evlen-upper-sorted.apl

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
      r.أضف(w.علوي())
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("quick list bridge"), ["BRIDGE", "LIST"], "حالة 2")
تأكد_يساوي(ف("star star dog night banana"), ["BANANA", "STAR", "STAR"], "حالة 3")
تأكد_يساوي(ف("purple window winter brown quick"), ["PURPLE", "WINDOW", "WINTER"], "حالة 4")
تأكد_يساوي(ف("over jumps purple item over kayak forest cloud stone"), ["FOREST", "ITEM", "OVER", "OVER", "PURPLE"], "حالة 5")
