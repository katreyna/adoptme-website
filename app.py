from flask import Flask, render_template, request, jsonify
from flask_sqlalchemy import SQLAlchemy
from sqlalchemy.sql import text

import os


db = SQLAlchemy()

app = Flask(__name__)

username = 'root'
password = ''
server  = 'localhost'
dbname   = 'pets'

app.config['SQLALCHEMY_DATABASE_URI'] = f'mysql+pymysql://{username}:{password}@{server}/{dbname}'

app.config['SQLALCHEMY_TRACK_MODIFICATIONS'] = False

db.init_app(app)

class Pet(db.Model):
    __tablename__ = 'pets'
    pet_id = db.Column(db.Integer, primary_key=True)
    name = db.Column(db.String(20), nullable=False)
    location = db.Column(db.String(255), nullable=False)
    age = db.Column(db.Integer, nullable=False)
    pet_type = db.Column(db.String(20), nullable=False)
    url = db.Column(db.String(255), nullable=False)

    def __repr__(self):
        return f'<Pet {self.name} ({self.pet_type})>'

class Message(db.Model):
    __tablename__ = 'messages'
    id = db.Column(db.Integer, primary_key=True)
    user = db.Column(db.String(50), nullable=False)
    content = db.Column(db.Text, nullable=False)

@app.route('/')
def index():
    return render_template('index.html')

@app.route('/dog')
def dog():
    return render_template('dog.html')

@app.route('/cat')
def cat():
    return render_template('cat.html')

@app.route('/ferret')
def ferret():
    return render_template('ferret.html')

@app.route('/bunny')
def bunny():
    return render_template('bunny.html')
    
@app.route('/pets/<pet_type>')
def get_data(pet_type):
    pets = Pet.query.filter_by(pet_type=pet_type).all()
    if pets:
        return jsonify([
            { 'name': p.name,
              'age': p.age,
              'location': p.location,
              'image': p.url
            } for p in pets
        ])
    else:
        return jsonify({'error': 'Pet not found'}), 404