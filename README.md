Here is a clean, professional `README.md` file you can add to the root of your project. It covers all the setup instructions, the tech stack, and documentation for the APIs you built, which will make a great impression on your reviewer.

Create a file named `README.md` in your `crypto_exchange` folder and paste this in:

```markdown
# Mini Crypto Exchange API 🚀

This is a backend hands-on assignment for a mini crypto exchange system. It provides a set of RESTful APIs to manage cryptocurrency instruments, track pricing, and manage market orders. 

## 🛠 Tech Stack

* **Ruby:** 3.3.1
* **Ruby on Rails:** 8.1.3 (API-only mode)
* **Database:** SQLite3 (Local development)
* **Testing:** RSpec, FactoryBot, Faker
* **Environment Management:** dotenv-rails

## ⚙️ Local Setup Instructions

Follow these steps to get the application running on your local machine.

**1. Clone the repository**
```bash
git clone <your-repository-url>
cd coindcx-backend-assignment

```

**2. Install dependencies**

```bash
bundle install

```

**3. Setup the database**
This will create the database, run the migrations, and seed the initial data (BTC-USDT, ETH-USDT, XRP-USDT pairs along with baseline prices).

```bash
rails db:create
rails db:migrate
rails db:seed

```

**4. Start the server**

```bash
rails server

```

The application will be running at `http://localhost:3000`.

## 🧪 Running the Tests

The application uses RSpec for unit and request testing. To run the test suite and verify everything is working:

```bash
bundle exec rspec

```

---

## 📚 API Documentation

### 1. Instruments

Manage the available cryptocurrency trading pairs.

* **List all instruments:** `GET /instruments`
* **Get single instrument:** `GET /instruments/:id`
* **Create instrument:** `POST /instruments`
* Body: `{"instrument": {"name": "DOGE-USDT"}}`


* **Update instrument:** `PATCH /instruments/:id`
* Body: `{"instrument": {"name": "NEW-NAME"}}`


* **Delete instrument:** `DELETE /instruments/:id`

### 2. Crypto Prices

View and update the pricing for specific pairs.

* **Get Latest Price:** `GET /crypto_prices/latest?pair=BTC-USDT`
* *Response:* Returns the most recent price and timestamp for the requested pair.


* **Update Random Price:** `POST /crypto_prices/update_random?pair=BTC-USDT`
* *Response:* Simulates market fluctuation by creating a new price entry (+/- 5% of the last known price) and returns the new value.



### 3. Orders

Manage user trading orders.

* **Place an Order:** `POST /orders`
* Body: `{"instrument_name": "BTC-USDT", "quantity": 1.5}`
* *Note:* Order type defaults to `market` and initial status defaults to `open`.


* **List Open Orders:** `GET /orders/open`
* *Response:* Returns an array of all orders currently in the `open` status.


* **View Order Details:** `GET /orders/:id`
* *Response:* Returns full details for a specific order.


* **Update Order Status (Back-office):** `PATCH /orders/:id`
* Body: `{"status": "accepted"}`
* *Valid statuses:* `open`, `accepted`, `rejected`.



```

Once you save this, you can commit it to Git (`git add README.md` -> `git commit -m "docs: add comprehensive README"`) and push it up alongside the rest of your code!

```
