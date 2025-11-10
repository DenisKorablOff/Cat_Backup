import requests

class YDConnector:
    base_url = 'https://cloud-api.yandex.net'

    def __init__(self, token):
        self.headers = {'Authorization': f'OAuth {token}'}

    def create_folder(self, folder_name):
        url = f'{self.base_url}/v1/disk/resources'
        params = {'path': folder_name}
        response = requests.put(url=url, headers=self.headers, params=params)
        return response.status_code == 201

    def upload_file(self, local_path, disk_path):
        # Получаем ссылку для загрузки
        url = f"{self.base_url}/v1/disk/resources/upload"
        params = {'path': disk_path, 'overwrite': 'true'}
        response = requests.get(url=url, headers=self.headers, params=params)
        if response.status_code != 200:
            return False
        upload_url = response.json()['href']

        # Загружаем файл
        with open(local_path, 'rb') as f:
            upload_response = requests.put(upload_url, files={'file': f})
        return upload_response.status_code == 201