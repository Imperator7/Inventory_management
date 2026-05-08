from sqlalchemy import create_engine
from dotenv import load_dotenv
import os 

load_dotenv()

db_url = os.getenv("DB_URL")

engine = create_engine(db_url)

def get_db():
  with engine.connect() as conn:
    try:
      yield conn
      conn.commit()
    except Exception:
      conn.rollback()
      raise 
    finally:
      conn.close()