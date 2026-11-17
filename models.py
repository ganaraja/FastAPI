
from pydantic import BaseModel, field_validator
from pydantic import BaseModel, ValidationError, validator
from datetime import date


class User(BaseModel):
    name: str
    age: int


class Company(BaseModel):
    name: str

class Person(BaseModel):
    first_name: str
    last_name: str
    birthdate: date

    @field_validator("birthdate")
    def valid_birthdate(cls, v: date):
        delta = date.today() - v
        age = delta.days / 365
        if age > 120:
            raise ValueError("You seem a bit too old!")
