const base = {
    get() {
        return {
            url : "http://localhost:8080/springbooti5j6h/",
            name: "springbooti5j6h",
            // exit到Homepage链接
            indexUrl: 'http://localhost:8080/springbooti5j6h/front/dist/index.html'
        };
    },
    getProjectName(){
        return {
            projectName: "P2P Book Trading Platform"
        } 
    }
}
export default base
