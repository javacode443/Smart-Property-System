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

toupiaobiaoti:"",
kaishishijian:"请选择时间",
showkaishishijian:false,
jieshushijian:"请选择时间",
showjieshushijian:false,
zhanghao:"",
xingming:"",
shouji:"",
toupiaoshu: '1',
toupiaoshijian:"请选择时间",
showtoupiaoshijian:false,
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
this.setData({
    toupiaoshuList:  "1".split(',')
})



let  ro=this.data.ro
if(options?.cross){
var obj = wx.getStorageSync('crossObj');

for (var o in obj){

if(o=='toupiaobiaoti'){
            this.setData({
                            toupiaobiaoti: obj[o],
        })
        ro.toupiaobiaoti = true;
    continue;
}else{
    }


if(o=='toupiaomiaoshu'){
            this.setData({
                            toupiaomiaoshu: obj[o],
        })
        ro.toupiaomiaoshu = true;
    continue;
}else{
    }


if(o=='kaishishijian'){
            this.setData({
                            kaishishijian: obj[o],
        })
        ro.kaishishijian = true;
    continue;
}else{
    }


if(o=='jieshushijian'){
            this.setData({
                            jieshushijian: obj[o],
        })
        ro.jieshushijian = true;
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


if(o=='xingming'){
            this.setData({
                            xingming: obj[o],
        })
        ro.xingming = true;
    continue;
}else{
    }


if(o=='shouji'){
            this.setData({
                            shouji: obj[o],
        })
        ro.shouji = true;
    continue;
}else{
    }


if(o=='toupiaoshu'){
            this.setData({
                            toupiaoshu: obj[o],
        })
        ro.toupiaoshu = true;
    continue;
}else{
    }


if(o=='toupiaoshijian'){
            this.setData({
                            toupiaoshijian: obj[o],
        })
        ro.toupiaoshijian = true;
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
const  def_8=  "1"  ;
this.data.toupiaoshuList.map((v, index) => {
    if (v == data.toupiaoshu|| (v == def_8 && def_8 !=null)) {
        this.setData({
                toupiaoshuIndex: index,
                toupiaoshu: v
        })
    }else if (this.data.toupiaoshuList.length == 1) {
        this.setData({
                toupiaoshuIndex: 0,
                toupiaoshu: v,
                toupiaoshuList:[def_8]
        })
    }
})




const url = wx.getStorageSync("baseURL") + "/"
const detailList = data
let  objtemp= {
detailList,
        toupiaobiaoti: data.toupiaobiaoti,
        toupiaomiaoshu: data.toupiaomiaoshu,
        kaishishijian:utils.getCurrentDate("yMDhms"),
        jieshushijian:utils.getCurrentDate("yMDhms"),
        zhanghao: data.zhanghao,
        xingming: data.xingming,
        shouji: data.shouji,
        toupiaoshijian:utils.getCurrentDate("yMDhms"),
        tupian:data?.tupian?.split(',')[0],
        tupianPath:baseURL+data?.tupian?.split(',')[0],
}
this.data.editStatus? getApp().globalData.editorContent=data.toupiaomiaoshu:""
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
let zhanghao= getApp().globalData.userInfo.zhanghao
ro.zhanghao=true
this.setData({
        zhanghao,
})
sessionReadArr.push('zhanghao')
let xingming= getApp().globalData.userInfo.xingming
ro.xingming=true
this.setData({
        xingming,
})
sessionReadArr.push('xingming')
let shouji= getApp().globalData.userInfo.shouji
ro.shouji=true
this.setData({
        shouji,
})
sessionReadArr.push('shouji')
ro.toupiaoshu=true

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









this.setData({
    toupiaoshijian:utils.getCurrentDate("yMDhms")
})


},





























onkaishishijianTap(){
this.setData({
showkaishishijian: true,
})
},
kaishishijianTap(e) {
this.setData({
kaishishijian: e.detail.data
})

},








onjieshushijianTap(){
this.setData({
showjieshushijian: true,
})
},
jieshushijianTap(e) {
this.setData({
jieshushijian: e.detail.data
})

},
































async toupiaoshuChange(e) {
const selectedIndex = e.detail.value;
let  toupiaoshu=this.data.toupiaoshuList[selectedIndex]
this.setData({
    toupiaoshuIndex: selectedIndex,
    toupiaoshu
});
},








ontoupiaoshijianTap(){
this.setData({
showtoupiaoshijian: true,
})
},
toupiaoshijianTap(e) {
this.setData({
toupiaoshijian: e.detail.data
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



if(this.data.kaishishijian?.includes("请选择") || this.data.kaishishijian==""){
wx.showToast({
icon: "none",
title: `开始时间不能为空`,
})
return
}

if(this.data.jieshushijian?.includes("请选择") || this.data.jieshushijian==""){
wx.showToast({
icon: "none",
title: `结束时间不能为空`,
})
return
}





if(this.data.toupiaoshijian?.includes("请选择") || this.data.toupiaoshijian==""){
wx.showToast({
icon: "none",
title: `投票时间不能为空`,
})
return
}


const baseURL = wx.getStorageSync('baseURL') + "/"
const regex = new RegExp(baseURL, "g");
const obj={
toupiaobiaoti: this.data. toupiaobiaoti,
toupiaomiaoshu: getApp().globalData.editorContent,
kaishishijian: this.data. kaishishijian,
jieshushijian: this.data. jieshushijian,
zhanghao: this.data. zhanghao,
xingming: this.data. xingming,
shouji: this.data. shouji,
toupiaoshu: this.data. toupiaoshu,
toupiaoshijian: this.data. toupiaoshijian,
tupian:this.data.tupian?.replace(regex, ""),
}
const detailId= getApp().globalData.detailId
const tableName= `wodetoupiao`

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



















let toupiaomiaoshu=  getApp().globalData.editorContent
ruleForm['toupiaomiaoshu']=getApp().globalData.editorContent
if(toupiaomiaoshu==='' ){
wx.showToast({
icon: "none",
title: `投票描述不能为空`,
})
return
}


















































if(this.data.toupiaoshuList[this.data.toupiaoshuIndex]==undefined ){
wx.showToast({
icon: "none",
title: `投票数不能为空`,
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
    obj2.toupiaoshu = parseFloat(obj2.toupiaoshu) + parseFloat(this.data.toupiaoshu)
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
let corssRes = await list(`wodetoupiao`, params)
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










obj2 = wx.getStorageSync('crossObj');
var table = wx.getStorageSync('crossTable');
obj2.toupiaoshu = parseFloat(obj2.toupiaoshu) + parseFloat(this.data.toupiaoshu)
ruleForm.toupiaoshu=obj2.toupiaoshu
await update(table, obj2)

if (ruleForm.id ) {
await update(`wodetoupiao`, ruleForm)
}
else {
await add(`wodetoupiao`, ruleForm)
}
}


}
else {


//跨表计算
obj2 = wx.getStorageSync('crossObj');
var table = wx.getStorageSync('crossTable');
obj2.toupiaoshu = parseFloat(obj2.toupiaoshu) + parseFloat(this.data.toupiaoshu)
ruleForm.toupiaoshu=obj2.toupiaoshu
await update(table, obj2)
if (ruleForm.id || this.data.editStatus) {
this.data.editStatus?ruleForm['id']= getApp().globalData.detailId:""
await update(`wodetoupiao`, ruleForm)
}
else {
await add(`wodetoupiao`, ruleForm)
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