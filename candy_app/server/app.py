from flask import Flask, jsonify, request
from flask_cors import CORS
import pymysql
import os
from dotenv import load_dotenv

# Load environment variables from .env file
load_dotenv()

app = Flask(__name__)
CORS(app)

# Database Connection Function
def get_db_connection():
    return pymysql.connect(
        host=os.getenv('DB_HOST', 'localhost'),
        user=os.getenv('DB_USER', 'root'),
        password=os.getenv('DB_PASS', 'Chocolate#1'),
        database=os.getenv('DB_NAME', 'tracker')
    )

@app.route('/')
def index():
    return 'Hello Cruel World'

@app.route('/resetdb', methods=['GET'])
def reset():
    conn = get_db_connection()
    cursor = conn.cursor()

    try:
        cursor.execute('DROP TABLE IF EXISTS `tracker`.`login`;')
        cursor.execute('DROP TABLE IF EXISTS `tracker`.`user`;')
        cursor.execute('''
            CREATE TABLE `tracker`.`user` (
                `id` INT NOT NULL AUTO_INCREMENT,
                `login` VARCHAR(255) NOT NULL UNIQUE,
                PRIMARY KEY (`id`)
            );
        ''')
        cursor.execute('''
            CREATE TABLE `tracker`.`login` (
                `id` INT NOT NULL AUTO_INCREMENT,
                `userid` INT NOT NULL,
                `date` DATETIME DEFAULT CURRENT_TIMESTAMP,
                PRIMARY KEY (`id`),
                FOREIGN KEY (`userid`) REFERENCES `user`(`id`)
            );
        ''')
        conn.commit()
        return jsonify({'message': 'Reset Successful'})
    except Exception as e:
        return jsonify({'error': str(e)})
    finally:
        cursor.close()
        conn.close()

@app.route('/login', methods=['POST'])
def login():
    conn = get_db_connection()
    cursor = conn.cursor()

    try:
        json_data = request.get_json()
        username = json_data.get('user')

        if not username:
            return jsonify({'error': 'Username is required'}), 400

        # Check if user exists
        cursor.execute('SELECT id FROM user WHERE login = %s', (username,))
        result = cursor.fetchone()

        if result is None:
            cursor.execute('INSERT INTO user (login) VALUES (%s)', (username,))
            conn.commit()
            cursor.execute('SELECT id FROM user WHERE login = %s', (username,))
            result = cursor.fetchone()

        user_id = result[0]

        # Log login event
        cursor.execute('INSERT INTO login (userid) VALUES (%s)', (user_id,))
        conn.commit()

        # Get login counts
        cursor.execute('SELECT COUNT(*) FROM login WHERE userid = %s', (user_id,))
        user_count = cursor.fetchone()[0]

        cursor.execute('SELECT COUNT(*) FROM login')
        total_count = cursor.fetchone()[0]

        return jsonify({
            'user': username,
            'user_count': user_count,
            'total_count': total_count
        })
    except Exception as e:
        return jsonify({'error': str(e)})
    finally:
        cursor.close()
        conn.close()

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=5000, debug=True)
