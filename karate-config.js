function fn() {
    var config = {
        apiUrl: 'https://opensource-demo.orangehrmlive.com/web/index.php/api/v2'
    };
    karate.configure('connectTimeout', 30000);
    karate.configure('readTimeout', 30000);

    return config;
}