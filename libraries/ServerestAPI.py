import random
import string


class ServerestAPI:
    def generate_random_email(self):
        """Generate a random email for testing"""
        random_string = "".join(random.choices(string.ascii_lowercase, k=8))
        return f"{random_string}@qa.com"

    def generate_random_product_name(self):
        """Generate a random product name"""
        random_string = "".join(random.choices(string.ascii_letters, k=5))
        return f"Produto {random_string}"
