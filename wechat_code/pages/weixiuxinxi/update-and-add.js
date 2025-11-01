// pages/edit/edit.js
const {
detail,
option,
update,
add,
list,
follow,
faceMatch,
session,
rubbish,
baiduIdentify
} = require("../../api/index.js")

const des = require('../../utils/des.js')
const utils = require("../../utils/index.js")

Page({

/**
* 页面的初始数据
*/
data: {
    imgIcon: "../../static/upload.png",
editStatus: false,
baseURL:'',
sessionReadArr:[],

detailList: null,
id: "",
cross:"",
ruleForm:{},
userid:getApp().globalData.userInfo.id,
userInfo:getApp().globalData.userInfo,
ro:{
},

baoxiubiaoti:"",
baoxiushijian:"请选择时间",
showbaoxiushijian:false,
weixiushijian:"请选择时间",
showweixiushijian:false,
tupian:"",
    xingmingIndex: null,
    xingmingList: [],
zhanghao:"",
zhuzhi:"",
},


/**
* 生命周期函数--监听页面加载
*/
async onLoad(options) {
let userid
if (options.id) {
this.setData({
editStatus: true
})


}
if(!this.data.userid){
let nowTable = wx.getStorageSync("nowTable");
const res = await session(nowTable)
getApp().globalData.userInfo=res?.data
userid = res?.data.id
}
let baseURL =wx.getStorageSync('baseURL') + '/'
const id = getApp().globalData.detailId
this.setData({
userid,
refid:id,
baseURL
})
//人脸识别
const xingmingres = await option('yezhu/xingming')
    xingmingres.data.unshift('请选择姓名')
this.setData({
    xingmingList: xingmingres.data
})


let  ro=this.data.ro
if(options?.cross){
var obj = wx.getStorageSync('crossObj');

for (var o in obj){

if(o=='baoxiubiaoti'){
            this.setData({
                            baoxiubiaoti: obj[o],
        })
        ro.baoxiubiaoti = true;
    continue;
}else{
    }


if(o=='baoxiushijian'){
            this.setData({
                            baoxiushijian: obj[o],
        })
        ro.baoxiushijian = true;
    continue;
}else{
    }


if(o=='weixiushijian'){
            this.setData({
                            weixiushijian: obj[o],
        })
        ro.weixiushijian = true;
    continue;
}else{
    }


if(o=='tupian'){
            this.setData({
                tupianPath :baseURL+ obj[o].split(",")[0],
        })

        ro.tupian = true;
    continue;
}else{
    }


if(o=='xingming'){
            this.setData({
                            xingming: obj[o],
        })
        ro.xingming = true;
    continue;
}else{
    }


if(o=='zhanghao'){
            this.setData({
                            zhanghao: obj[o],
        })
        ro.zhanghao = true;
    continue;
}else{
    }


if(o=='zhuzhi'){
            this.setData({
                            zhuzhi: obj[o],
        })
        ro.zhuzhi = true;
    continue;
}else{
    }

}
let  statusColumnName=wx.getStorageSync('statusColumnName');
statusColumnName=statusColumnName.replace('[',"").replace(']',"");
this.setData({
ro,
cross:options?.cross,
statusColumnName
})
}

if(id){
// 如果上一级页面传递了id，获取改id数据信息
const   data=getApp().globalData.detailList
    xingmingres.data.map((item, index) => {
    if (item == data.xingming) {
        this.setData({
                xingmingIndex: index,
                xingming: item
        })
                                                                                                                                        this.getfollow("yezhu","xingming",item,"zhanghao")
                                                this.getfollow("yezhu","xingming",item,"zhuzhi")
                        }else if (this.data.xingmingList.length == 1) {
        this.setData({
                xingmingIndex: 0,
                xingming: v
        })
    }
})




const url = wx.getStorageSync("baseURL") + "/"
const detailList = data
let  objtemp= {
detailList,
        baoxiubiaoti: data.baoxiubiaoti,
        baoxiushijian:utils.getCurrentDate("yMDhms"),
        weixiushijian:utils.getCurrentDate("yMDhms"),
        tupian:data?.tupian?.split(',')[0],
        tupianPath:baseURL+data?.tupian?.split(',')[0],
        xingming: data.xingming,
}
this.setData(objtemp);

//ss读取
let c = this.data
this.setData({
});

}else {
this.setData({
})
}



// ss读取
let sessionReadArr=[]

this.setData({
cross:options?.cross,
ro,
id,
sessionReadArr

})



},

getUUID () {
return new Date().getTime();
},
onUnload: function () {
console.log('页面被卸载，执行销毁操作');
},
onShow() {







},





















onbaoxiushijianTap(){
this.setData({
showbaoxiushijian: true,
})
},
baoxiushijianTap(e) {
this.setData({
baoxiushijian: e.detail.data
})

},








onweixiushijianTap(){
this.setData({
showweixiushijian: true,
})
},
weixiushijianTap(e) {
this.setData({
weixiushijian: e.detail.data
})

},








uploadtupian() {
wx.chooseImage({
count: 1,
sizeType: ['compressed'],
sourceType: ['album', 'camera'],
success: async (res) => {
const tempFilePaths = res.tempFilePaths;
// 本地临时图片的路径
this.setData({
        tupianPath: tempFilePaths[0]
})
let _this = this;
// 上传网络图片
const baseURL = wx.getStorageSync('baseURL')
wx.uploadFile({
    url: `${baseURL}/file/upload`,
    filePath: res.tempFilePaths[0],
    name: 'file',
    header: {
        'Token': wx.getStorageSync('token')
    },
    success: (uploadFileRes) => {
        let result = JSON.parse(uploadFileRes.data);
        // result.file是上传成功为网络图片的名称
        if (result.code == 0) {
                        this.setData({
                    tupian: 'file/' + result.file
            })
        } else {
            wx.showToast({
                title: result.msg,
                icon: 'none',
                duration: 2000
            });
        }
    }
})

this.setData({
    face: tempFilePaths[0]
});

}
})
},








async getfollow(refTable, refColumn, refColumnValue, suiColumnName) {
const {
    data
} = await follow(`${refTable}/${refColumn}`, refColumnValue)
let tempObj = {};
tempObj[suiColumnName] = data[suiColumnName];
this.setData(tempObj);
},

async xingmingChange(e) {
const selectedIndex = e.detail.value;
let  xingming=this.data.xingmingList[selectedIndex]
this.setData({
    xingmingIndex: selectedIndex,
    xingming
});
const {
data
} = await follow('yezhu/xingming', xingming)
    if(data.zhanghao){
        this.setData({
                zhanghao:data.zhanghao
        })
    }
    if(data.zhuzhi){
        this.setData({
                zhuzhi:data.zhuzhi
        })
    }

},






















async submit() {
let that = this
var query = wx.createSelectorQuery();


if(this.data.baoxiushijian?.includes("请选择") || this.data.baoxiushijian==""){
wx.showToast({
icon: "none",
title: `报修时间不能为空`,
})
return
}

if(this.data.weixiushijian?.includes("请选择") || this.data.weixiushijian==""){
wx.showToast({
icon: "none",
title: `维修时间不能为空`,
})
return
}





const baseURL = wx.getStorageSync('baseURL') + "/"
const regex = new RegExp(baseURL, "g");
const obj={
baoxiubiaoti: this.data. baoxiubiaoti,
baoxiushijian: this.data. baoxiushijian,
weixiushijian: this.data. weixiushijian,
tupian:this.data.tupian?.replace(regex, ""),
xingming: this.data. xingming,
zhanghao: this.data. zhanghao,
zhuzhi: this.data. zhuzhi,
}
const detailId= getApp().globalData.detailId
const tableName= `weixiuxinxi`

//跨表计算判断
var obj2;
var  ruleForm=obj
obj2 = ruleForm
this.data.refid==""? ruleForm['refid']= getApp().globalData.detailId:""
ruleForm['userid']=getApp().globalData.userInfo.id
var userInfo=getApp().globalData.userInfo


const sessionReadArr=this.data.sessionReadArr
const phonePattern = /^\(?\d{3}\)?[-.\s]?\d{3}[-.\s]?\d{4}$/;
const mobilePattern = /^(?:\+?86)?1[3-9]\d{9}$/;
const emailPattern = /^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$/;
const idPattern = /^[1-9]\d{5}(18|19|20)\d{2}(0[1-9]|1[0-2])(0[1-9]|[1-2]\d|3[0-1])\d{3}[\dxX]$/;
const urlPattern = /^(http|https):\/\/[\w\-]+(\.[\w\-]+)+[/#?]?.*$/;










































if(this.data.xingmingList[this.data.xingmingIndex]==undefined ){
wx.showToast({
icon: "none",
title: `姓名不能为空`,
})
return
}

























//更新跨表属性
var crossuserid;
var crossrefid;
var crossoptnum;

if(this.data.cross) {
wx.setStorageSync('crossCleanType', true);
var statusColumnName = wx.getStorageSync('statusColumnName');
var statusColumnValue = wx.getStorageSync('statusColumnValue');
if (statusColumnName != '') {
obj2 = wx.getStorageSync('crossObj');
if (!statusColumnName.startsWith("[")) {
for (var o in obj2) {
if (statusColumnName.includes(o)){
    obj2[o] = statusColumnValue;
}

}
var table = wx.getStorageSync('crossTable');
await update(table, obj2)
} else {

crossuserid =getApp().globalData.userInfo.id
crossrefid =  this.data.id
crossoptnum = wx.getStorageSync('statusColumnName');
crossoptnum = crossoptnum.replace(/\[/, "").replace(/\]/, "");
}
}
}
this.data.cross ? (crossrefid = this.data.id, crossuserid =this.data.userid) : ""

if(crossrefid && crossuserid) {
ruleForm['crossuserid'] = this.data.userid
ruleForm['crossrefid'] =this.data.id

this.setData({
ruleForm
})
let params = {
page: 1,
limit: 10,
crossuserid: crossuserid,
crossrefid: crossrefid,
}
const tips = wx.getStorageSync('tips')
let corssRes = await list(`weixiuxinxi`, params)
crossoptnum = wx.getStorageSync('statusColumnName');
crossoptnum = crossoptnum.match(/\d+/g);
if (corssRes.data.total >= parseInt(crossoptnum)) {
wx.showToast({
icon: "none",
title: tips,
})
wx.removeStorageSync('crossCleanType');
return ;
}
else {


//跨表计算








if (ruleForm.id ) {
await update(`weixiuxinxi`, ruleForm)
}
else {
await add(`weixiuxinxi`, ruleForm)
}
}


}
else {


//跨表计算
if (ruleForm.id || this.data.editStatus) {
this.data.editStatus?ruleForm['id']= getApp().globalData.detailId:""
await update(`weixiuxinxi`, ruleForm)
}
else {
await add(`weixiuxinxi`, ruleForm)
}
}
getApp().globalData.editorContent=''
wx.showToast({
title: '提交成功',
icon: "none"
})
const preId = getApp().globalData.detailId

if(table){
let res = await detail(table, preId)
if(res.code==0){
getApp().globalData.detailList = res.data
}

}



wx.navigateBack({
delta: 1,
complete: () => {
// 触发事件通知，传递需要更新的数据
const pages = getCurrentPages();
if (pages.length >= 1) {
const prePage = pages[pages.length - 1];
prePage.onLoad(); //
}
}
})













},

onHide() {

},

/**
* 生命周期函数--监听页面卸载
*/
onUnload() {

},


/**
* 页面相关事件处理函数--监听用户下拉动作
*/
onPullDownRefresh() {

},

/**
* 页面上拉触底事件的处理函数
*/
onReachBottom() {

},

/**
* 用户点击右上角分享
*/
onShareAppMessage() {

}
})