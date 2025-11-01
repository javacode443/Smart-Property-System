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

huodongbiaoti:"",
huodongshijian:"请选择时间",
showhuodongshijian:false,
huodongdidian:"",
renshu:"",
jubanzhe:"",
baomingkaishishijian:"请选择时间",
showbaomingkaishishijian:false,
baomingjieshushijian:"请选择时间",
showbaomingjieshushijian:false,
quxiaoguize:"",
tupian:"",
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


let  ro=this.data.ro
if(options?.cross){
var obj = wx.getStorageSync('crossObj');

for (var o in obj){

if(o=='huodongbiaoti'){
            this.setData({
                            huodongbiaoti: obj[o],
        })
        ro.huodongbiaoti = true;
    continue;
}else{
    }


if(o=='shequhuodongmiaoshu'){
            this.setData({
                            shequhuodongmiaoshu: obj[o],
        })
        ro.shequhuodongmiaoshu = true;
    continue;
}else{
    }


if(o=='huodongshijian'){
            this.setData({
                            huodongshijian: obj[o],
        })
        ro.huodongshijian = true;
    continue;
}else{
    }


if(o=='huodongdidian'){
            this.setData({
                            huodongdidian: obj[o],
        })
        ro.huodongdidian = true;
    continue;
}else{
    }


if(o=='renshu'){
            this.setData({
                            renshu: obj[o],
        })
        ro.renshu = true;
    continue;
}else{
    }


if(o=='jubanzhe'){
            this.setData({
                            jubanzhe: obj[o],
        })
        ro.jubanzhe = true;
    continue;
}else{
    }


if(o=='baomingkaishishijian'){
            this.setData({
                            baomingkaishishijian: obj[o],
        })
        ro.baomingkaishishijian = true;
    continue;
}else{
    }


if(o=='baomingjieshushijian'){
            this.setData({
                            baomingjieshushijian: obj[o],
        })
        ro.baomingjieshushijian = true;
    continue;
}else{
    }


if(o=='quxiaoguize'){
            this.setData({
                            quxiaoguize: obj[o],
        })
        ro.quxiaoguize = true;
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


const url = wx.getStorageSync("baseURL") + "/"
const detailList = data
let  objtemp= {
detailList,
        huodongbiaoti: data.huodongbiaoti,
        shequhuodongmiaoshu: data.shequhuodongmiaoshu,
        huodongshijian:utils.getCurrentDate("yMDhms"),
        huodongdidian: data.huodongdidian,
        renshu: data.renshu,
        jubanzhe: data.jubanzhe,
        baomingkaishishijian:utils.getCurrentDate("yMDhms"),
        baomingjieshushijian:utils.getCurrentDate("yMDhms"),
        quxiaoguize: data.quxiaoguize,
        tupian:data?.tupian?.split(',')[0],
        tupianPath:baseURL+data?.tupian?.split(',')[0],
}
this.data.editStatus? getApp().globalData.editorContent=data.shequhuodongmiaoshu:""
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





























onhuodongshijianTap(){
this.setData({
showhuodongshijian: true,
})
},
huodongshijianTap(e) {
this.setData({
huodongshijian: e.detail.data
})

},
































onbaomingkaishishijianTap(){
this.setData({
showbaomingkaishishijian: true,
})
},
baomingkaishishijianTap(e) {
this.setData({
baomingkaishishijian: e.detail.data
})

},








onbaomingjieshushijianTap(){
this.setData({
showbaomingjieshushijian: true,
})
},
baomingjieshushijianTap(e) {
this.setData({
baomingjieshushijian: e.detail.data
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






async submit() {
let that = this
var query = wx.createSelectorQuery();



if(this.data.huodongshijian?.includes("请选择") || this.data.huodongshijian==""){
wx.showToast({
icon: "none",
title: `活动时间不能为空`,
})
return
}




if(this.data.baomingkaishishijian?.includes("请选择") || this.data.baomingkaishishijian==""){
wx.showToast({
icon: "none",
title: `报名开始时间不能为空`,
})
return
}

if(this.data.baomingjieshushijian?.includes("请选择") || this.data.baomingjieshushijian==""){
wx.showToast({
icon: "none",
title: `报名结束时间不能为空`,
})
return
}



const baseURL = wx.getStorageSync('baseURL') + "/"
const regex = new RegExp(baseURL, "g");
const obj={
huodongbiaoti: this.data. huodongbiaoti,
shequhuodongmiaoshu: getApp().globalData.editorContent,
huodongshijian: this.data. huodongshijian,
huodongdidian: this.data. huodongdidian,
renshu: this.data. renshu,
jubanzhe: this.data. jubanzhe,
baomingkaishishijian: this.data. baomingkaishishijian,
baomingjieshushijian: this.data. baomingjieshushijian,
quxiaoguize: this.data. quxiaoguize,
tupian:this.data.tupian?.replace(regex, ""),
}
const detailId= getApp().globalData.detailId
const tableName= `shequhuodong`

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



















let shequhuodongmiaoshu=  getApp().globalData.editorContent
ruleForm['shequhuodongmiaoshu']=getApp().globalData.editorContent
if(shequhuodongmiaoshu==='' ){
wx.showToast({
icon: "none",
title: `社区活动描述不能为空`,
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
let corssRes = await list(`shequhuodong`, params)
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
await update(`shequhuodong`, ruleForm)
}
else {
await add(`shequhuodong`, ruleForm)
}
}


}
else {


//跨表计算
if (ruleForm.id || this.data.editStatus) {
this.data.editStatus?ruleForm['id']= getApp().globalData.detailId:""
await update(`shequhuodong`, ruleForm)
}
else {
await add(`shequhuodong`, ruleForm)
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