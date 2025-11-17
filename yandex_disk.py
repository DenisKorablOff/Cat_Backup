import requests

class YandexDisk:
    def __init__(self, token):
        self.token = token
        self.base_url = 'https://cloud-api.yandex.net'

    def _get_headers(self):
        return {'Authorization': f'OAuth {self.token}'}

    def create_folder(self, folder_name):
        url = f"{self.base_url}/v1/disk/resources"
        params = {'path': folder_name}
        response = requests.put(url, headers=self._get_headers(), params=params)
        return response.status_code == 201

    def upload_file(self, local_path, disk_path):
        url = f"{self.base_url}/v1/disk/resources/upload"
        params = {'path': disk_path, 'overwrite': 'true'}
        response = requests.get(url, headers=self._get_headers(), params=params)
        if response.status_code != 200:
            return False
        upload_url = response.json()['href']
        with open(local_path, 'rb') as f:
            r = requests.put(upload_url, files={'file': f})
        return r.status_code == 201