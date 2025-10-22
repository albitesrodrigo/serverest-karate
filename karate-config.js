function fn() {
  var config = {
    baseUrl: "https://serverest.dev",
  };
  karate.configure("connectTimeout", 15000);
  karate.configure("readTimeout", 20000);
  karate.configure("logPrettyResponse", true);
  karate.configure("report", { showLog: true, showAllSteps: true });

  return config;
}
