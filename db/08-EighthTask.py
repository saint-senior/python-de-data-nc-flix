from pg8000.native import Connection, identifier, literal
from dotenv import load_dotenv
import os

load_dotenv()

# Define a function that create a database connection object
def create_connection():
    return Connection(
        user=os.getenv("PG_USER"),
        password=os.getenv("PG_PASSWORD"),
        database=os.getenv("PG_DATABASE"),
        host=os.getenv("PG_HOST"),
        port=int(os.getenv("PG_PORT"))
    )

def format_response(conn, response, label):
    columns = [col['name'] for col in conn.columns]
    if len(response) > 1:
        formatted = [dict(zip(columns,row)) for row in response]
    else:
        formatted = dict(zip(columns,response[0]))
    return {label: formatted}

def select_movies(sort_by="title", order = "ASC", min_rating=0, location=None):
    con = create_connection()
    if location:
        response = con.run(f"""
                SELECT movies.movie_id, movies.title, movies.release_date, movies.rating, movies.classification, stores.city FROM movies 
                JOIN stock ON stock.movie_id = movies.movie_id
                JOIN stores ON stores.store_id = stock.store_id
                WHERE rating > {min_rating} AND stores.city = {literal(location)}
                ORDER BY {identifier(sort_by)} {identifier(order)}
                            
            """)
    else:
         response = con.run(f"""
                SELECT * FROM movies 
                WHERE rating > {min_rating} 
                ORDER BY {identifier(sort_by)} {identifier(order)}
                            
            """)
    
    print(format_response(con, response, "movies"))
    
    con.close() 

select_movies("rating", order = "DESC", location="Leeds")

