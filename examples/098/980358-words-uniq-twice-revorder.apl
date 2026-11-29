# مثال 980358 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق تكرار الكلمة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter uniq, map twice, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980358-words-uniq-twice-revorder.apl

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
      r.أضف(w + w)
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("item"), ["itemitem"], "حالة 2")
تأكد_يساوي(ف("item tree moon kayak"), ["itemitem"], "حالة 3")
تأكد_يساوي(ف("rocket dog garden orange item"), ["itemitem", "orangeorange", "gardengarden", "dogdog", "rocketrocket"], "حالة 4")
تأكد_يساوي(ف("the radar quick moon quick apple"), ["quickquick", "quickquick", "thethe"], "حالة 5")
