require 'faker/japanese'

User.create!(name:  "Example User",
             email: "example@railstutorial.org",
             password:              "foobar",
             password_confirmation: "foobar",
             admin: true,
             activated: true,
             activated_at: Time.zone.now)


99.times do |n|
  name  = Faker::Japanese::Name.name
  email = "example-#{n+1}@railstutorial.org"
  password = "password"
  User.create!(name:  name,
               email: email,
               password:              password,
               password_confirmation: password,
               activated: true,
               activated_at: Time.zone.now)
end

users = User.order(:created_at).take(6)

japanese_quotes = [
  "今日はいい天気かもね。",
  "コーヒーは飲みすぎない方がいい。",
  "歩くのが好きな人もいるらしい。",
  "猫を見ると癒される気がする。",
  "一度寝ると起きるのが大変。",
  "笑う門には福来るかもね。",
  "明日も何とかなるさ。",
  "迷ったらとりあえず深呼吸。",
  "やる気は気分次第かもしれない。",
  "今日のランチは美味しいかも。",
  "新しい靴を買うと気分が変わる。",
  "傘を忘れると困ることもある。",
  "本を読むと少し頭が良くなった気がする。",
  "散歩すると意外と発見がある。",
  "好きな音楽を聴く時間は大切。",
  "朝食を抜くとお腹がすく。",
  "靴下は左右そろえて履くと気持ちいい。",
  "空を見上げると少し元気が出る。",
  "コーヒーと紅茶、どちらが好き？",
  "友達と話すと元気が出る。",
  "少し早めに起きると得した気分。",
  "道に迷うのも悪くない。",
  "好きな色を着ると気分が上がる。",
  "運動した後は少し気持ちいい。",
  "小さなことに感謝すると穏やかになれる。"
]

50.times do
  users.each do |user|
    content = japanese_quotes.sample
    user.microposts.create!(content: content) if user.respond_to?(:microposts)
  end
end

users = User.all
user  = users.first
following = users[2..50]
followers = users[3..40]
following.each { |followed| user.follow(followed) }
followers.each { |follower| follower.follow(user) }


