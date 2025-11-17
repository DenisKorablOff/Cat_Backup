import requests

class CatAPI:
    @staticmethod
    def get_cat_with_text(text):
        url = f"https://cataas.com/cat/cute/says/{text}?size=50&color=white"
        response = requests.get(url)
        if response.status_code == 200:
            return response.content
        return None