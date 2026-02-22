-- Keep a log of any SQL queries you execute as you solve the mystery.

-- First step
SELECT year, month, day, street, description FROM crime_scene_reports WHERE street LIKE '%Humphrey%';
-- Theft of the CS50 duck took place at 10:15am at the Humphrey Street bakery. Interviews were conducted today with three witnesses who were present at the time – each of their interview transcripts mentions the bakery.

-- See transcript of interviews to glean more info
SELECT transcript FROM interviews WHERE year = 2024 AND month = 7 and day = 28;                                                                                                                                                                                    |                                                                                                                  |
-- Sometime within ten minutes of the theft, I saw the thief get into a car in the bakery parking lot and drive away. If you have security footage from the bakery parking lot, you might want to look for cars that left the parking lot in that time frame.                                                          |
-- I don't know the thief's name, but it was someone I recognized. Earlier this morning, before I arrived at Emma's bakery, I was walking by the ATM on Leggett Street and saw the thief there withdrawing some money.                                                                                                 |
-- As the thief was leaving the bakery, they called someone who talked to them for less than a minute. In the call, I heard the thief say that they were planning to take the earliest flight out of Fiftyville tomorrow. The thief then asked the person on the other end of the phone to purchase the flight ticket. |

-- license plates of cars that left within 10 minutes of the theft
SELECT id, minute, license_plate FROM bakery_security_logs WHERE year = 2024 AND month = 7 AND day = 28 AND hour = 10 AND activity = 'exit';
+-----+--------+---------------+
| id  | minute | license_plate |
+-----+--------+---------------+
| 260 | 16     | 5P2BI95       |
| 261 | 18     | 94KL13X       |
| 262 | 18     | 6P58WS2       |
| 263 | 19     | 4328GD8       |
| 264 | 20     | G412CB7       |
| 265 | 21     | L93JTIZ       |
| 266 | 23     | 322W7JE       |
| 267 | 23     | 0NTHK55       |
+-----+--------+---------------+


-- identify phone numbers of people who called for less than a minute
select id, caller, receiver, duration FROM phone_calls WHERE year = 2024 AND month = 7 AND day = 28 ORDER BY duration ASC;
+-----+----------------+----------------+----------+
| id  |     caller     |    receiver    | duration |
+-----+----------------+----------------+----------+
| 224 | (499) 555-9472 | (892) 555-8872 | 36       |
| 261 | (031) 555-6622 | (910) 555-3251 | 38       |
| 254 | (286) 555-6063 | (676) 555-6554 | 43       |
| 233 | (367) 555-5533 | (375) 555-8161 | 45       |
| 255 | (770) 555-1861 | (725) 555-3243 | 49       |
| 251 | (499) 555-9472 | (717) 555-1342 | 50       |
| 221 | (130) 555-0289 | (996) 555-8899 | 51       |
| 281 | (338) 555-6650 | (704) 555-2131 | 54       |
| 279 | (826) 555-1652 | (066) 555-9701 | 55       |

--atm transactions
+-----+----------------+--------+
| id  | account_number | amount |
+-----+----------------+--------+
| 245 | 90209473       | 45     |
| 246 | 28500762       | 48     |
| 247 | 41935128       | 15     |
| 250 | 45468795       | 15     |
| 251 | 57029719       | 80     |
| 253 | 66454844       | 60     |
| 254 | 16113845       | 55     |
| 255 | 66344537       | 55     |
| 256 | 97773635       | 85     |
| 258 | 92647903       | 5      |
| 260 | 99835463       | 40     |
| 261 | 67735369       | 20     |
| 262 | 40665580       | 35     |
| 263 | 19531272       | 55     |
| 264 | 28296815       | 20     |
| 265 | 96336648       | 20     |
| 266 | 76054385       | 60     |
| 267 | 49610011       | 50     |
| 268 | 92206742       | 30     |
| 269 | 16153065       | 80     |
| 271 | 20774848       | 40     |
| 272 | 21656307       | 10     |
| 273 | 69638157       | 20     |
| 276 | 13156006       | 15     |
| 277 | 89843009       | 40     |
| 278 | 69278040       | 45     |
| 280 | 92647903       | 40     |
| 281 | 57022441       | 55     |
| 283 | 75571594       | 40     |
| 286 | 16654966       | 100    |
| 288 | 25506511       | 20     |
| 289 | 62690806       | 45     |
| 290 | 79165736       | 5      |
| 291 | 76849114       | 10     |
| 294 | 66254725       | 70     |
| 295 | 74812642       | 60     |
| 298 | 70992522       | 25     |
| 300 | 66344537       | 60     |
| 301 | 55656186       | 95     |
| 302 | 50380485       | 100    |
| 305 | 93401152       | 65     |
| 309 | 46222318       | 60     |
| 310 | 58673910       | 10     |
| 312 | 93903397       | 35     |
| 313 | 81061156       | 30     |
| 315 | 79127781       | 65     |
| 316 | 95773068       | 45     |
| 319 | 57022441       | 85     |
| 320 | 15452229       | 25     |
| 321 | 40231842       | 5      |
| 322 | 26797365       | 35     |
| 325 | 87859883       | 5      |
| 327 | 40665580       | 65     |
| 328 | 47306903       | 90     |
| 329 | 34939061       | 100    |
| 330 | 26191313       | 90     |
| 331 | 59116006       | 40     |
| 333 | 65190958       | 50     |
| 334 | 99031604       | 20     |
| 336 | 26013199       | 35     |
| 337 | 58552019       | 30     |
| 338 | 17171330       | 15     |
| 339 | 14180174       | 95     |
| 341 | 97338436       | 60     |
| 342 | 55322348       | 5      |
+-----+----------------+--------+

-- flights on day after crime
SELECT origin_airport_id, destination_airport_id, hour, minute FROM flights WHERE year = 2024 AND month = 7 AND day = 29
+-------------------+------------------------+------+--------+
| origin_airport_id | destination_airport_id | hour | minute |
+-------------------+------------------------+------+--------+
| 8                 | 6                      | 16   | 0      |
| 8                 | 11                     | 12   | 15     |
| 8                 | 4                      | 8    | 20     |
| 8                 | 1                      | 9    | 30     |
| 8                 | 9                      | 15   | 20     |
+-------------------+------------------------+------+--------+
-- earliest flight is no. 3 (flight id 36) at 0820. destination_airport_id is 4.

SELECT abbreviation, full_name, city FROM airports WHERE id = 4;
+--------------+-------------------+---------------+
| abbreviation |     full_name     |     city      |
+--------------+-------------------+---------------+
| LGA          | LaGuardia Airport | New York City |
+--------------+-------------------+---------------+
-- city the thief escaped to is NYC

-- narrow down the list of suspects
SELECT name
FROM people
WHERE license_plate IN (
    '5P2BI95',
    '94KL13X',
    '6P58WS2',
    '4328GD8',
    'G412CB7',
    'L93JTIZ',
    '322W7JE',
    '0NTHK55'
)
AND phone_number IN (
    '(499) 555-9472',
    '(031) 555-6622',
    '(286) 555-6063',
    '(367) 555-5533',
    '(770) 555-1861',
    '(130) 555-0289',
    '(338) 555-6650',
    '(826) 555-1652'
);
+--------+
|  name  |
+--------+
| Sofia  |
| Diana  |
| Kelsey |
| Bruce  |
+--------+

-- passport numbers of the people above
SELECT name, passport_number FROM people WHERE name IN ('Sofia', 'Diana', 'Kelsey', 'Bruce');
+--------+-----------------+
|  name  | passport_number |
+--------+-----------------+
| Sofia  | 1695452385      |
| Diana  | 3592750733      |
| Kelsey | 8294398571      |
| Bruce  | 5773159633      |
+--------+-----------------

SELECT person_id, name FROM bank_accounts JOIN people ON bank_accounts.person_id = people.id WHERE name IN ('Sofia', 'Diana', 'Kelsey', 'Bruce');
+-----------+-------+
| person_id | name  |
+-----------+-------+
| 686048    | Bruce |
| 514354    | Diana |
+-----------+-------+

SELECT account_number, person_id FROM bank_accounts WHERE person_id IN (686048, 514354);
+----------------+-----------+
| account_number | person_id |
+----------------+-----------+
| 49610011       | 686048    |
| 26013199       | 514354    |
+----------------+-----------+

+----------------+----------------+------------------+
| account_number |  atm_location  | transaction_type |
+----------------+----------------+------------------+
| 26013199       | Leggett Street | deposit          |
| 49610011       | Leggett Street | withdraw         |
| 49610011       | Leggett Street | withdraw         |
| 26013199       | Leggett Street | withdraw         |
+----------------+----------------+------------------+
-- Thief only withdrew THEREFORE thief has account number 49610011 i.e. Bruce.

-- Bruce's number
SELECT phone_number FROM people WHERE name = 'Bruce';
+----------------+
|  phone_number  |
+----------------+
| (367) 555-5533 |
+----------------+

Accomplice's number:
(375) 555-8161

SELECT name
   ...> FROM people
   ...> WHERE phone_number = '(375) 555-8161';
+-------+
| name  |
+-------+
| Robin |
+-------+
-- accomplice is Robin
