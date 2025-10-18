<template>
	<div class="reports-container">
		<!-- Dashboard统计卡片 -->
		<div class="dashboard-section" style="padding: 20px;">
			<div class="stats-cards" style="display: flex; justify-content: space-between; margin-bottom: 20px; flex-wrap: wrap;">
				<el-card class="stat-card" style="flex: 1; margin-right: 15px; margin-bottom: 15px; min-width: 200px;">
					<div style="text-align: center;">
						<div style="font-size: 14px; color: #999; margin-bottom: 10px;">Today's Orders</div>
						<div style="font-size: 32px; font-weight: bold; color: #409EFF;">{{dashboardData.todayTotal || 0}}</div>
					</div>
				</el-card>
				<el-card class="stat-card" style="flex: 1; margin-right: 15px; margin-bottom: 15px; min-width: 200px;">
					<div style="text-align: center;">
						<div style="font-size: 14px; color: #999; margin-bottom: 10px;">Today's Pending</div>
						<div style="font-size: 32px; font-weight: bold; color: #E6A23C;">{{dashboardData.todayPending || 0}}</div>
					</div>
				</el-card>
				<el-card class="stat-card" style="flex: 1; margin-right: 15px; margin-bottom: 15px; min-width: 200px;">
					<div style="text-align: center;">
						<div style="font-size: 14px; color: #999; margin-bottom: 10px;">Today's Completed</div>
						<div style="font-size: 32px; font-weight: bold; color: #67C23A;">{{dashboardData.todayCompleted || 0}}</div>
					</div>
				</el-card>
				<el-card class="stat-card" style="flex: 1; margin-right: 15px; margin-bottom: 15px; min-width: 200px;">
					<div style="text-align: center;">
						<div style="font-size: 14px; color: #999; margin-bottom: 10px;">Today's Revenue</div>
						<div style="font-size: 32px; font-weight: bold; color: #F56C6C;">${{dashboardData.todayRevenue || '0.00'}}</div>
					</div>
				</el-card>
				<el-card class="stat-card" style="flex: 1; margin-right: 15px; margin-bottom: 15px; min-width: 200px;">
					<div style="text-align: center;">
						<div style="font-size: 14px; color: #999; margin-bottom: 10px;">Monthly Orders</div>
						<div style="font-size: 32px; font-weight: bold; color: #909399;">{{dashboardData.monthTotal || 0}}</div>
					</div>
				</el-card>
				<el-card class="stat-card" style="flex: 1; margin-bottom: 15px; min-width: 200px;">
					<div style="text-align: center;">
						<div style="font-size: 14px; color: #999; margin-bottom: 10px;">Monthly Revenue</div>
						<div style="font-size: 32px; font-weight: bold; color: #E6A23C;">${{dashboardData.monthRevenue || '0.00'}}</div>
					</div>
				</el-card>
			</div>

			<!-- 图表区域 -->
			<div style="display: flex; margin-bottom: 20px; flex-wrap: wrap;">
				<el-card style="flex: 2; margin-right: 15px; margin-bottom: 15px; min-width: 400px;">
					<div slot="header">
						<span>Order Trend (Last 7 Days)</span>
					</div>
					<div id="trendChart" style="width: 100%; height: 300px;"></div>
				</el-card>
				<el-card style="flex: 1; margin-bottom: 15px; min-width: 300px;">
					<div slot="header">Order Status Distribution</div>
					<div id="statusChart" style="width: 100%; height: 300px;"></div>
				</el-card>
			</div>

			<!-- Top 10热门商品 -->
			<el-card style="margin-bottom: 20px;">
				<div slot="header">Top 10 Best Selling Products</div>
				<el-table :data="topProducts" style="width: 100%;">
					<el-table-column type="index" label="Rank" width="80"></el-table-column>
					<el-table-column prop="goodname" label="Product Name"></el-table-column>
					<el-table-column prop="count" label="Sales Volume" width="150"></el-table-column>
					<el-table-column prop="revenue" label="Revenue" width="150">
						<template slot-scope="scope">${{scope.row.revenue}}</template>
					</el-table-column>
				</el-table>
			</el-card>

			<!-- 统计图表按钮区域 -->
			<el-card>
				<div slot="header">Detailed Statistics</div>
				<div style="display: flex; flex-wrap: wrap; gap: 10px;">
					<el-button type="warning" @click="dayNumberChartDialog()">Daily Sales</el-button>
					<el-button type="warning" @click="monthNumberChartDialog()">Monthly Sales</el-button>
					<el-button type="warning" @click="yearNumberChartDialog()">Annual Sales</el-button>
					<el-button type="warning" @click="goodnameNumberChartDialog()">Product Sales</el-button>
					<el-button type="warning" @click="goodtypeNumberChartDialog()">Category Sales</el-button>
					<el-button type="warning" @click="dayAmountChartDialog()">Daily Revenue</el-button>
					<el-button type="warning" @click="monthAmountChartDialog()">Monthly Revenue</el-button>
					<el-button type="warning" @click="yearAmountChartDialog()">Annual Revenue</el-button>
					<el-button type="warning" @click="goodnameAmountChartDialog()">Product Revenue</el-button>
					<el-button type="warning" @click="goodtypeAmountChartDialog()">Category Revenue</el-button>
				</div>
			</el-card>
		</div>

		<!-- 各种统计图表对话框 -->
		<el-dialog
		  title="Daily Sales"
		  :visible.sync="dayNumberChartVisiable"
		  width="800">
			<div id="dayNumberChart" style="width:100%;height:600px;"></div>
		  <span slot="footer" class="dialog-footer">
			<el-button @click="dayNumberChartDialog">Back</el-button>
		  </span>
		</el-dialog>

		<el-dialog
		  title="Monthly Sales"
		  :visible.sync="monthNumberChartVisiable"
		  width="800">
			<div id="monthNumberChart" style="width:100%;height:600px;"></div>
		  <span slot="footer" class="dialog-footer">
			<el-button @click="monthNumberChartDialog">Back</el-button>
		  </span>
		</el-dialog>

		<el-dialog
		  title="Annual Sales"
		  :visible.sync="yearNumberChartVisiable"
		  width="800">
			<div id="yearNumberChart" style="width:100%;height:600px;"></div>
		  <span slot="footer" class="dialog-footer">
			<el-button @click="yearNumberChartDialog">Back</el-button>
		  </span>
		</el-dialog>

		<el-dialog
		  title="Product Sales"
		  :visible.sync="goodnameNumberChartVisiable"
		  width="800">
			<div id="goodnameNumberChart" style="width:100%;height:600px;"></div>
		  <span slot="footer" class="dialog-footer">
			<el-button @click="goodnameNumberChartDialog">Back</el-button>
		  </span>
		</el-dialog>

		<el-dialog
		  title="Category Sales"
		  :visible.sync="goodtypeNumberChartVisiable"
		  width="800">
			<div id="goodtypeNumberChart" style="width:100%;height:600px;"></div>
		  <span slot="footer" class="dialog-footer">
			<el-button @click="goodtypeNumberChartDialog">Back</el-button>
		  </span>
		</el-dialog>

		<el-dialog
		  title="Daily Revenue"
		  :visible.sync="dayAmountChartVisiable"
		  width="800">
			<div id="dayAmountChart" style="width:100%;height:600px;"></div>
		  <span slot="footer" class="dialog-footer">
			<el-button @click="dayAmountChartDialog">Back</el-button>
		  </span>
		</el-dialog>

		<el-dialog
		  title="Monthly Revenue"
		  :visible.sync="monthAmountChartVisiable"
		  width="800">
			<div id="monthAmountChart" style="width:100%;height:600px;"></div>
		  <span slot="footer" class="dialog-footer">
			<el-button @click="monthAmountChartDialog">Back</el-button>
		  </span>
		</el-dialog>

		<el-dialog
		  title="Annual Revenue"
		  :visible.sync="yearAmountChartVisiable"
		  width="800">
			<div id="yearAmountChart" style="width:100%;height:600px;"></div>
		  <span slot="footer" class="dialog-footer">
			<el-button @click="yearAmountChartDialog">Back</el-button>
		  </span>
		</el-dialog>

		<el-dialog
		  title="Product Revenue"
		  :visible.sync="goodnameAmountChartVisiable"
		  width="800">
			<div id="goodnameAmountChart" style="width:100%;height:600px;"></div>
		  <span slot="footer" class="dialog-footer">
			<el-button @click="goodnameAmountChartDialog">Back</el-button>
		  </span>
		</el-dialog>

		<el-dialog
		  title="Category Revenue"
		  :visible.sync="goodtypeAmountChartVisiable"
		  width="800">
			<div id="goodtypeAmountChart" style="width:100%;height:600px;"></div>
		  <span slot="footer" class="dialog-footer">
			<el-button @click="goodtypeAmountChartDialog">Back</el-button>
		  </span>
		</el-dialog>
	</div>
</template>

<script>
import * as echarts from 'echarts'

export default {
  name: 'OrderReports',
  data() {
    return {
      dashboardData: {},
      topProducts: [],
      trendChart: null,
      statusChart: null,
      dayNumberChartVisiable: false,
      monthNumberChartVisiable: false,
      yearNumberChartVisiable: false,
      goodnameNumberChartVisiable: false,
      goodtypeNumberChartVisiable: false,
      dayAmountChartVisiable: false,
      monthAmountChartVisiable: false,
      yearAmountChartVisiable: false,
      goodnameAmountChartVisiable: false,
      goodtypeAmountChartVisiable: false,
    };
  },
  created() {
    this.loadDashboardData();
  },
  mounted() {
    this.$nextTick(() => {
      this.initCharts();
    });
  },
  methods: {
    loadDashboardData() {
      // 加载统计数据
      this.$http.get('orders/dashboard/statistics').then(res => {
        console.log('Dashboard API response:', res);
        if (res && res.data && res.data.code === 0) {
          this.dashboardData = res.data.data;
          console.log('dashboardData set to:', this.dashboardData);
        }
      }).catch(err => {
        console.error('Dashboard API error:', err);
      });

      // 加载热门商品
      this.$http.get('orders/dashboard/topProducts', {params: {limit: 10}}).then(res => {
        if (res && res.data && res.data.code === 0) {
          this.topProducts = res.data.data;
        }
      });
    },

    initCharts() {
      this.initTrendChart();
      this.initStatusChart();
    },

    initTrendChart() {
      this.$http.get('orders/dashboard/trend', {params: {days: 7}}).then(res => {
        if (res && res.data && res.data.code === 0) {
          const data = res.data.data;
          const dates = data.map(item => item.date);
          const totals = data.map(item => item.total);
          const completed = data.map(item => item.completed);
          const pending = data.map(item => item.pending);

          const chartDom = document.getElementById('trendChart');
          if (!chartDom) return;

          if (this.trendChart) {
            this.trendChart.dispose();
          }
          this.trendChart = echarts.init(chartDom);

          const option = {
            tooltip: {
              trigger: 'axis'
            },
            legend: {
              data: ['Total Orders', 'Completed', 'Pending']
            },
            xAxis: {
              type: 'category',
              data: dates
            },
            yAxis: {
              type: 'value'
            },
            series: [
              {
                name: 'Total Orders',
                type: 'line',
                data: totals,
                smooth: true,
                itemStyle: { color: '#409EFF' }
              },
              {
                name: 'Completed',
                type: 'line',
                data: completed,
                smooth: true,
                itemStyle: { color: '#67C23A' }
              },
              {
                name: 'Pending',
                type: 'line',
                data: pending,
                smooth: true,
                itemStyle: { color: '#E6A23C' }
              }
            ]
          };

          this.trendChart.setOption(option);
        }
      });
    },

    initStatusChart() {
      this.$http.get('orders/dashboard/statusDistribution').then(res => {
        if (res && res.data && res.data.code === 0) {
          const data = res.data.data.map(item => ({
            name: item.status,
            value: item.count
          }));

          const chartDom = document.getElementById('statusChart');
          if (!chartDom) return;

          if (this.statusChart) {
            this.statusChart.dispose();
          }
          this.statusChart = echarts.init(chartDom);

          const option = {
            tooltip: {
              trigger: 'item',
              formatter: '{a} <br/>{b}: {c} ({d}%)'
            },
            legend: {
              orient: 'vertical',
              left: 10,
              data: data.map(item => item.name)
            },
            series: [
              {
                name: 'Order Status',
                type: 'pie',
                radius: ['40%', '70%'],
                avoidLabelOverlap: false,
                label: {
                  show: false,
                  position: 'center'
                },
                emphasis: {
                  label: {
                    show: true,
                    fontSize: '20',
                    fontWeight: 'bold'
                  }
                },
                labelLine: {
                  show: false
                },
                data: data
              }
            ]
          };

          this.statusChart.setOption(option);
        }
      });
    },

    dayNumberChartDialog() {
      this.dayNumberChartVisiable = !this.dayNumberChartVisiable;
      this.$nextTick(()=>{
        var dayNumberChart = echarts.init(document.getElementById("dayNumberChart"),'macarons');
        this.$http({
            url: `orders/value/addtime/buynumber/日`,
            method: "get"
        }).then(({ data }) => {
            if (data && data.code === 0) {
                let res = data.data;
                let xAxis = [];
                let yAxis = [];
                let pArray = []
                for(let i=0;i<res.length;i++){
                    xAxis.push(res[i].addtime);
                    yAxis.push(parseFloat(res[i].total));
                    pArray.push({
                    value: parseFloat((res[i].total)),
                    name: res[i].addtime
                    })
                    var option = {};
                    option = {
                        tooltip: {
                          trigger: 'item',
                          formatter: '{b} : {c}'
                        },
                        title: {
                            text: 'Daily Sales',
                            left: 'center'
                        },
                        xAxis: {
                            type: 'category',
                            data: xAxis
                        },
                        yAxis: {
                            type: 'value'
                        },
                        series: [{
                            data: yAxis,
                            type: 'bar'
                        }]
                    };
                    dayNumberChart.setOption(option);
                    window.onresize = function() {
                        dayNumberChart.resize();
                    };
                }
            }
        });
      })
    },

    monthNumberChartDialog() {
      this.monthNumberChartVisiable = !this.monthNumberChartVisiable;
      this.$nextTick(()=>{
        var monthNumberChart = echarts.init(document.getElementById("monthNumberChart"),'macarons');
        this.$http({
            url: `orders/value/addtime/buynumber/月`,
            method: "get"
        }).then(({ data }) => {
            if (data && data.code === 0) {
                let res = data.data;
                let xAxis = [];
                let yAxis = [];
                let pArray = []
                for(let i=0;i<res.length;i++){
                    xAxis.push(res[i].addtime);
                    yAxis.push(parseFloat(res[i].total));
                    pArray.push({
                    value: parseFloat((res[i].total)),
                    name: res[i].addtime
                    })
                    var option = {};
                    option = {
                        tooltip: {
                          trigger: 'item',
                          formatter: '{b} : {c}'
                        },
                        title: {
                            text: 'Monthly Sales',
                            left: 'center'
                        },
                        xAxis: {
                            type: 'category',
                            data: xAxis
                        },
                        yAxis: {
                            type: 'value'
                        },
                        series: [{
                            data: yAxis,
                            type: 'bar'
                        }]
                    };
                    monthNumberChart.setOption(option);
                    window.onresize = function() {
                        monthNumberChart.resize();
                    };
                }
            }
        });
      })
    },

    yearNumberChartDialog() {
      this.yearNumberChartVisiable = !this.yearNumberChartVisiable;
      this.$nextTick(()=>{
        var yearNumberChart = echarts.init(document.getElementById("yearNumberChart"),'macarons');
        this.$http({
            url: `orders/value/addtime/buynumber/年`,
            method: "get"
        }).then(({ data }) => {
            if (data && data.code === 0) {
                let res = data.data;
                let xAxis = [];
                let yAxis = [];
                let pArray = []
                for(let i=0;i<res.length;i++){
                    xAxis.push(res[i].addtime);
                    yAxis.push(parseFloat(res[i].total));
                    pArray.push({
                    value: parseFloat((res[i].total)),
                    name: res[i].addtime
                    })
                    var option = {};
                    option = {
                        tooltip: {
                          trigger: 'item',
                          formatter: '{b} : {c}'
                        },
                        title: {
                            text: 'Annual Sales',
                            left: 'center'
                        },
                        xAxis: {
                            type: 'category',
                            data: xAxis
                        },
                        yAxis: {
                            type: 'value'
                        },
                        series: [{
                            data: yAxis,
                            type: 'bar'
                        }]
                    };
                    yearNumberChart.setOption(option);
                    window.onresize = function() {
                        yearNumberChart.resize();
                    };
                }
            }
        });
      })
    },

    goodnameNumberChartDialog() {
      this.goodnameNumberChartVisiable = !this.goodnameNumberChartVisiable;
      this.$nextTick(()=>{
        var goodnameNumberChart = echarts.init(document.getElementById("goodnameNumberChart"),'macarons');
        this.$http({
            url: `orders/value/goodname/buynumber`,
            method: "get"
        }).then(({ data }) => {
            if (data && data.code === 0) {
                let res = data.data;
                let xAxis = [];
                let yAxis = [];
                let pArray = []
                for(let i=0;i<res.length;i++){
                    xAxis.push(res[i].goodname);
                    yAxis.push(parseFloat(res[i].total));
                    pArray.push({
                    value: parseFloat((res[i].total)),
                    name: res[i].goodname
                    })
                    var option = {};
                    option = {
                        tooltip: {
                          trigger: 'item',
                          formatter: '{b} : {c}'
                        },
                        title: {
                            text: 'Product Sales',
                            left: 'center'
                        },
                        xAxis: {
                            type: 'category',
                            data: xAxis
                        },
                        yAxis: {
                            type: 'value'
                        },
                        series: [{
                            data: yAxis,
                            type: 'bar'
                        }]
                    };
                    goodnameNumberChart.setOption(option);
                    window.onresize = function() {
                        goodnameNumberChart.resize();
                    };
                }
            }
        });
      })
    },

    goodtypeNumberChartDialog() {
      this.goodtypeNumberChartVisiable = !this.goodtypeNumberChartVisiable;
      this.$nextTick(()=>{
        var goodtypeNumberChart = echarts.init(document.getElementById("goodtypeNumberChart"),'macarons');
        this.$http({
            url: `orders/value/goodtype/buynumber`,
            method: "get"
        }).then(({ data }) => {
            if (data && data.code === 0) {
                let res = data.data;
                let xAxis = [];
                let yAxis = [];
                let pArray = []
                for(let i=0;i<res.length;i++){
                    xAxis.push(res[i].goodtype);
                    yAxis.push(parseFloat(res[i].total));
                    pArray.push({
                    value: parseFloat((res[i].total)),
                    name: res[i].goodtype
                    })
                    var option = {};
                    option = {
                        tooltip: {
                          trigger: 'item',
                          formatter: '{b} : {c}'
                        },
                        title: {
                            text: 'Category Sales',
                            left: 'center'
                        },
                        xAxis: {
                            type: 'category',
                            data: xAxis
                        },
                        yAxis: {
                            type: 'value'
                        },
                        series: [{
                            data: yAxis,
                            type: 'bar'
                        }]
                    };
                    goodtypeNumberChart.setOption(option);
                    window.onresize = function() {
                        goodtypeNumberChart.resize();
                    };
                }
            }
        });
      })
    },

    dayAmountChartDialog() {
      this.dayAmountChartVisiable = !this.dayAmountChartVisiable;
      this.$nextTick(()=>{
        var dayAmountChart = echarts.init(document.getElementById("dayAmountChart"),'macarons');
        this.$http({
            url: `orders/value/addtime/total/日`,
            method: "get"
        }).then(({ data }) => {
            if (data && data.code === 0) {
                let res = data.data;
                let xAxis = [];
                let yAxis = [];
                let pArray = []
                for(let i=0;i<res.length;i++){
                    xAxis.push(res[i].addtime);
                    yAxis.push(parseFloat((res[i].total)).toFixed(2));
                    pArray.push({
                    value: parseFloat((res[i].total)),
                    name: res[i].addtime
                    })
                    var option = {};
                    option = {
                        tooltip: {
                          trigger: 'item',
                          formatter: '{b} : {c}'
                        },
                        title: {
                            text: 'Daily Revenue',
                            left: 'center'
                        },
                        xAxis: {
                            type: 'category',
                            data: xAxis
                        },
                        yAxis: {
                            type: 'value'
                        },
                        series: [{
                            data: yAxis,
                            type: 'bar'
                        }]
                    };
                    dayAmountChart.setOption(option);
                    window.onresize = function() {
                        dayAmountChart.resize();
                    };
                }
            }
        });
      })
    },

    monthAmountChartDialog() {
      this.monthAmountChartVisiable = !this.monthAmountChartVisiable;
      this.$nextTick(()=>{
        var monthAmountChart = echarts.init(document.getElementById("monthAmountChart"),'macarons');
        this.$http({
            url: `orders/value/addtime/total/月`,
            method: "get"
        }).then(({ data }) => {
            if (data && data.code === 0) {
                let res = data.data;
                let xAxis = [];
                let yAxis = [];
                let pArray = []
                for(let i=0;i<res.length;i++){
                    xAxis.push(res[i].addtime);
                    yAxis.push(parseFloat((res[i].total)).toFixed(2));
                    pArray.push({
                    value: parseFloat((res[i].total)),
                    name: res[i].addtime
                    })
                    var option = {};
                    option = {
                        tooltip: {
                          trigger: 'item',
                          formatter: '{b} : {c}'
                        },
                        title: {
                            text: 'Monthly Revenue',
                            left: 'center'
                        },
                        xAxis: {
                            type: 'category',
                            data: xAxis
                        },
                        yAxis: {
                            type: 'value'
                        },
                        series: [{
                            data: yAxis,
                            type: 'bar'
                        }]
                    };
                    monthAmountChart.setOption(option);
                    window.onresize = function() {
                        monthAmountChart.resize();
                    };
                }
            }
        });
      })
    },

    yearAmountChartDialog() {
      this.yearAmountChartVisiable = !this.yearAmountChartVisiable;
      this.$nextTick(()=>{
        var yearAmountChart = echarts.init(document.getElementById("yearAmountChart"),'macarons');
        this.$http({
            url: `orders/value/addtime/total/年`,
            method: "get"
        }).then(({ data }) => {
            if (data && data.code === 0) {
                let res = data.data;
                let xAxis = [];
                let yAxis = [];
                let pArray = []
                for(let i=0;i<res.length;i++){
                    xAxis.push(res[i].addtime);
                    yAxis.push(parseFloat((res[i].total)).toFixed(2));
                    pArray.push({
                    value: parseFloat((res[i].total)),
                    name: res[i].addtime
                    })
                    var option = {};
                    option = {
                        tooltip: {
                          trigger: 'item',
                          formatter: '{b} : {c}'
                        },
                        title: {
                            text: 'Annual Revenue',
                            left: 'center'
                        },
                        xAxis: {
                            type: 'category',
                            data: xAxis
                        },
                        yAxis: {
                            type: 'value'
                        },
                        series: [{
                            data: yAxis,
                            type: 'bar'
                        }]
                    };
                    yearAmountChart.setOption(option);
                    window.onresize = function() {
                        yearAmountChart.resize();
                    };
                }
            }
        });
      })
    },

    goodnameAmountChartDialog() {
      this.goodnameAmountChartVisiable = !this.goodnameAmountChartVisiable;
      this.$nextTick(()=>{
        var goodnameAmountChart = echarts.init(document.getElementById("goodnameAmountChart"),'macarons');
        this.$http({
            url: `orders/value/goodname/total`,
            method: "get"
        }).then(({ data }) => {
            if (data && data.code === 0) {
                let res = data.data;
                let xAxis = [];
                let yAxis = [];
                let pArray = []
                for(let i=0;i<res.length;i++){
                    xAxis.push(res[i].goodname);
                    yAxis.push(parseFloat((res[i].total)).toFixed(2));
                    pArray.push({
                    value: parseFloat((res[i].total)),
                    name: res[i].goodname
                    })
                    var option = {};
                    option = {
                        tooltip: {
                          trigger: 'item',
                          formatter: '{b} : {c}'
                        },
                        title: {
                            text: 'Product Revenue',
                            left: 'center'
                        },
                        xAxis: {
                            type: 'category',
                            data: xAxis
                        },
                        yAxis: {
                            type: 'value'
                        },
                        series: [{
                            data: yAxis,
                            type: 'bar'
                        }]
                    };
                    goodnameAmountChart.setOption(option);
                    window.onresize = function() {
                        goodnameAmountChart.resize();
                    };
                }
            }
        });
      })
    },

    goodtypeAmountChartDialog() {
      this.goodtypeAmountChartVisiable = !this.goodtypeAmountChartVisiable;
      this.$nextTick(()=>{
        var goodtypeAmountChart = echarts.init(document.getElementById("goodtypeAmountChart"),'macarons');
        this.$http({
            url: `orders/value/goodtype/total`,
            method: "get"
        }).then(({ data }) => {
            if (data && data.code === 0) {
                let res = data.data;
                let xAxis = [];
                let yAxis = [];
                let pArray = []
                for(let i=0;i<res.length;i++){
                    xAxis.push(res[i].goodtype);
                    yAxis.push(parseFloat((res[i].total)).toFixed(2));
                    pArray.push({
                    value: parseFloat((res[i].total)),
                    name: res[i].goodtype
                    })
                    var option = {};
                    option = {
                        tooltip: {
                          trigger: 'item',
                          formatter: '{b} : {c}'
                        },
                        title: {
                            text: 'Category Revenue',
                            left: 'center'
                        },
                        xAxis: {
                            type: 'category',
                            data: xAxis
                        },
                        yAxis: {
                            type: 'value'
                        },
                        series: [{
                            data: yAxis,
                            type: 'bar'
                        }]
                    };
                    goodtypeAmountChart.setOption(option);
                    window.onresize = function() {
                        goodtypeAmountChart.resize();
                    };
                }
            }
        });
      })
    },
  }
};
</script>

<style lang="scss" scoped>
.reports-container {
  padding: 20px;
  background: #f5f5f5;
  min-height: 100vh;
}

.stat-card {
  transition: all 0.3s;

  &:hover {
    transform: translateY(-5px);
    box-shadow: 0 4px 12px rgba(0,0,0,0.15);
  }
}
</style>
