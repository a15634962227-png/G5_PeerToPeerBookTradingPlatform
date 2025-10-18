const base = {
    get() {
        return {
            url : "http://localhost:8080/springbooti5j6h/",
            name: "springbooti5j6h",
            // 退出到首页链接
            indexUrl: 'http://localhost:8080/springbooti5j6h/front/dist/index.html'
        };
    },
    getProjectName(){
        return {
            projectName: "Second-hand Book Trading System"
        } 
    }
}
export default base
