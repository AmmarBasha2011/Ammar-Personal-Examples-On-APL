# مثال 980855 — جملة: ناخد الكلمات اللي فيها حرفين متتاليين متشابهين، نطبّق الكلمة بدون أول حرف، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter hasoo, map tail, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980855-words-hasoo-tail-sorted.apl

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
    لو any([w[i] == w[i + 1] لكل i في range(طول(w) - 1)]):
      r.أضف(w[1:])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("eye eye tree"), ["ree"], "حالة 2")
تأكد_يساوي(ف("market eye summer fox pencil level"), ["ummer"], "حالة 3")
تأكد_يساوي(ف("silver summer purple jumps moon river data list"), ["oon", "ummer"], "حالة 4")
تأكد_يساوي(ف("winter lazy ocean summer tree window"), ["ree", "ummer"], "حالة 5")
