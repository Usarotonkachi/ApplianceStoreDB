from pydantic_settings import BaseSettings


class Settings(BaseSettings):
    database_url: str = "postgresql://postgres:postgres@localhost:5432/test_itguru"
    app_name: str = "Order Service"

    class Config:
        env_file = ".env"
        env_file_encoding = "utf-8"


settings = Settings()
