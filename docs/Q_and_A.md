# Q&A: Возможные вопросы на защите и ответы (Russian & English)

Этот документ содержит самые вероятные вопросы от преподавателей (как по технической, так и по бизнес-части) и варианты грамотных, уверенных ответов.

---

## 🇷🇺 ВЕРСИЯ НА РУССКОМ ЯЗЫКЕ

### Технические вопросы

**Вопрос 1: Почему вы не использовали базу данных (SQL/PostgreSQL)? Разве это не делает проект неполноценным?**
**Ответ:** Мы намеренно отказались от традиционной БД в пользу In-Memory хранилища (оперативной памяти) для стадии прототипа (MVP). Это сделало проект невероятно быстрым и независимым от окружения для демонстрации. Однако, наш бэкенд построен по принципам "Чистой Архитектуры" (Clean Architecture). Логика хранения вынесена в отдельный файл `storage.py`. Если завтра нам понадобится PostgreSQL, мы перепишем только этот один файл, не трогая логику ИИ.

**Вопрос 2: Почему для фронтенда выбран «голый» (Vanilla) JavaScript и HTML, а не современные фреймворки вроде React или Vue?**
**Ответ:** Выбор Vanilla JS — это осознанное архитектурное решение. Во-первых, это позволило сделать "Zero-config" клиент — он работает из коробки без сборщиков (Webpack/Vite) и папки node_modules. Во-вторых, это демонстрирует наше глубокое понимание работы с DOM (Document Object Model) и браузерными API напрямую, без «магии» фреймворков. При этом мы сохранили современный дизайн благодаря Tailwind CSS.

**Вопрос 3: Как именно ИИ понимает, что он должен играть роль официанта или доктора, а не просто быть чат-ботом?**
**Ответ:** Мы используем технику "Промпт-инжиниринга" (Prompt Engineering). В файле `prompts.py` мы динамически подставляем сценарий пользователя в жесткую инструкцию для модели Llama 3.3. Мы даем ей команду "STRICT ROLEPLAY", запрещаем выходить из роли и требуем возвращать результат строго в формате JSON, где отдельно лежит реплика персонажа и отдельно — разбор грамматики пользователя.

**Вопрос 4: Как работает озвучка? Почему вы не использовали стандартный голос браузера?**
**Ответ:** Стандартные голоса браузера (Web Speech API) звучат роботизированно и зависят от операционной системы пользователя. Чтобы создать эффект присутствия, мы интегрировали премиальную модель NVIDIA Magpie-TTS. Наш бэкенд отправляет текст на серверы NVIDIA и получает аудио высокого качества. Затем мы программно оборачиваем сырые аудио-байты (PCM) в WAV-контейнер, чтобы любой браузер мог их проиграть.

### Бизнес и Маркетинг

**Вопрос 5: Duolingo — огромная корпорация. Как вы планируете конкурировать с ними?**
**Ответ:** Мы не конкурируем с Duolingo «в лоб». Duolingo отлично подходит для новичков, чтобы выучить алфавит и базовые слова через геймификацию. Наш продукт — для следующего этапа. Мы решаем проблему "языкового барьера", предоставляя не скриптованные тесты, а свободный, живой диалог. Это другой сегмент рынка.

**Вопрос 6: На чем именно вы собираетесь зарабатывать в модели Freemium?**
**Ответ:** Генерация ИИ-контента (особенно аудио и картинок) стоит денег за API. Поэтому бесплатный тариф (Free tier) будет строго ограничен — например, 1 сценарий или 15 минут общения в день. Этого достаточно, чтобы пользователь понял ценность продукта. Хочешь готовиться к интервью 2 часа подряд без ограничений — покупаешь подписку (Premium).

========================================================================

## 🇬🇧 ENGLISH VERSION

### Technical Questions

**Question 1: Why didn't you use a database (SQL/PostgreSQL)? Doesn't that make the project incomplete?**
**Answer:** We intentionally chose In-Memory storage over a traditional database for the prototype stage (MVP). This made the project incredibly fast and easy to deploy for demonstration. However, our backend follows 'Clean Architecture' principles. The storage logic is isolated in a separate `storage.py` file. If we need PostgreSQL tomorrow, we only rewrite that single file without touching the AI logic.

**Question 2: Why did you choose pure Vanilla JavaScript and HTML for the frontend instead of modern frameworks like React or Vue?**
**Answer:** Choosing Vanilla JS was a deliberate architectural decision. First, it allowed us to create a "Zero-config" client — it works out of the box without bundlers (Webpack/Vite) and `node_modules`. Second, it demonstrates our deep understanding of direct DOM manipulation and browser APIs. At the same time, we achieved a modern design using Tailwind CSS via CDN.

**Question 3: How exactly does the AI understand that it should play the role of a waiter or doctor, rather than just being a chatbot?**
**Answer:** We use Prompt Engineering techniques. In our `prompts.py` file, we dynamically inject the user's scenario into a strict instruction for the Llama 3.3 model. We give it a "STRICT ROLEPLAY" command, forbid it from breaking character, and force it to return a JSON object separating the character's line from the grammar analysis.

**Question 4: How does the voice generation work? Why not use standard browser voices?**
**Answer:** Standard browser voices (Web Speech API) sound robotic and depend on the user's OS. To create true immersion, we integrated the premium NVIDIA Magpie-TTS model. Our backend sends text to NVIDIA servers and receives high-fidelity audio. We then programmatically wrap the raw audio bytes (PCM) into a WAV container so any browser can play them perfectly.

### Business & Marketing Questions

**Question 5: Duolingo is a massive corporation. How do you plan to compete with them?**
**Answer:** We are not competing directly with Duolingo. Duolingo is great for beginners to learn basic words through gamification. Our product is for the next stage. We solve the "language barrier" problem by providing free-flowing, live dialogue rather than scripted tests. It's a different market segment.

**Question 6: How exactly will you make money with the Freemium model?**
**Answer:** Generating AI content (especially audio and images) incurs API costs. Therefore, the Free tier will be strictly limited — for example, 1 scenario or 15 minutes of speaking per day. This is enough for the user to see the value. If they want to practice for an interview for 2 hours straight, they buy a Premium subscription.
