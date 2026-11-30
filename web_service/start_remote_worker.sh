source ../flask-env/bin/activate .
rq worker --dequeue-strategy random --logging_level DEBUG  arhyas_queue --url redis://:krystar1@redis.peertalk.net:16384 &

