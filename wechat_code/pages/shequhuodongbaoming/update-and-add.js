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
huodongshijian:"",
huodongdidian:"",
renshu:"",
jubanzhe:"",
zhanghao:"",
xingming:"",
shouji:"",
baomingshijian:"请选择时间",
showbaomingshijian:false,
qiandaozhuangtai: '未签到',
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
    qiandaozhuangtaiList:  "已签到,未签到".split(',')
})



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


if(o=='baomingshijian'){
            this.setData({
                            baomingshijian: obj[o],
        })
        ro.baomingshijian = true;
    continue;
}else{
    }


if(o=='qiandaozhuangtai'){
            this.setData({
                            qiandaozhuangtai: obj[o],
        })
        ro.qiandaozhuangtai = true;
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


if(o=='crossuserid'){
            this.setData({
                            crossuserid: obj[o],
        })
        ro.crossuserid = true;
    continue;
}else{
    }


if(o=='crossrefid'){
            this.setData({
                            crossrefid: obj[o],
        })
        ro.crossrefid = true;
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
const  def_10=  "未签到"  ;
this.data.qiandaozhuangtaiList.map((v, index) => {
    if (v == data.qiandaozhuangtai|| (v == def_10 && def_10 !=null)) {
        this.setData({
                qiandaozhuangtaiIndex: index,
                qiandaozhuangtai: v
        })
    }else if (this.data.qiandaozhuangtaiList.length == 1) {
        this.setData({
                qiandaozhuangtaiIndex: 0,
                qiandaozhuangtai: v,
                qiandaozhuangtaiList:[def_10]
        })
    }
})




const url = wx.getStorageSync("baseURL") + "/"
const detailList = data
let  objtemp= {
detailList,
        huodongbiaoti: data.huodongbiaoti,
        huodongshijian: data.huodongshijian,
        huodongdidian: data.huodongdidian,
        renshu: data.renshu,
        jubanzhe: data.jubanzhe,
        zhanghao: data.zhanghao,
        xingming: data.xingming,
        shouji: data.shouji,
        baomingshijian:utils.getCurrentDate("yMDhms"),
        tupian:data?.tupian?.split(',')[0],
        tupianPath:baseURL+data?.tupian?.split(',')[0],
        crossuserid: data.crossuserid,
        crossrefid: data.crossrefid,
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
ro.qiandaozhuangtai=true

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
    baomingshijian:utils.getCurrentDate("yMDhms")
})





},













































































onbaomingshijianTap(){
this.setData({
showbaomingshijian: true,
})
},
baomingshijianTap(e) {
this.setData({
baomingshijian: e.detail.data
})

},








async qiandaozhuangtaiChange(e) {
const selectedIndex = e.detail.value;
let  qiandaozhuangtai=this.data.qiandaozhuangtaiList[selectedIndex]
this.setData({
    qiandaozhuangtaiIndex: selectedIndex,
    qiandaozhuangtai
});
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









if(this.data.baomingshijian?.includes("请选择") || this.data.baomingshijian==""){
wx.showToast({
icon: "none",
title: `报名时间不能为空`,
})
return
}





const baseURL = wx.getStorageSync('baseURL') + "/"
const regex = new RegExp(baseURL, "g");
const obj={
huodongbiaoti: this.data. huodongbiaoti,
huodongshijian: this.data. huodongshijian,
huodongdidian: this.data. huodongdidian,
renshu: this.data. renshu,
jubanzhe: this.data. jubanzhe,
zhanghao: this.data. zhanghao,
xingming: this.data. xingming,
shouji: this.data. shouji,
baomingshijian: this.data. baomingshijian,
qiandaozhuangtai: this.data. qiandaozhuangtai,
tupian:this.data.tupian?.replace(regex, ""),
crossuserid: this.data. crossuserid,
crossrefid: this.data. crossrefid,
}
const detailId= getApp().globalData.detailId
const tableName= `shequhuodongbaoming`

//跨表计算判断
var obj2;
var  ruleForm=obj
obj2 = ruleForm
this.data.refid==""? ruleForm['refid']= getApp().globalData.detailId:""
ruleForm['userid']=getApp().globalData.userInfo.id
var userInfo=getApp().globalData.userInfo
obj2 = wx.getStorageSync('crossObj');
var table = wx.getStorageSync('crossTable');
const targetrenshu_4 = ruleForm.renshu ? ruleForm.renshu : this.data.renshu;
if((parseFloat(obj2[targetrenshu_4]) - parseFloat(ruleForm[targetrenshu_4])) < 0){
wx.showToast({
icon: "none",
title: '人数不足',
});
return;
}


const sessionReadArr=this.data.sessionReadArr
const phonePattern = /^\(?\d{3}\)?[-.\s]?\d{3}[-.\s]?\d{4}$/;
const mobilePattern = /^(?:\+?86)?1[3-9]\d{9}$/;
const emailPattern = /^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$/;
const idPattern = /^[1-9]\d{5}(18|19|20)\d{2}(0[1-9]|1[0-2])(0[1-9]|[1-2]\d|3[0-1])\d{3}[\dxX]$/;
const urlPattern = /^(http|https):\/\/[\w\-]+(\.[\w\-]+)+[/#?]?.*$/;























































































if(this.data.qiandaozhuangtaiList[this.data.qiandaozhuangtaiIndex]==undefined ){
wx.showToast({
icon: "none",
title: `签到状态不能为空`,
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
    obj2.renshu
    obj2.renshu - this.data.renshu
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
let corssRes = await list(`shequhuodongbaoming`, params)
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
obj2.renshu
obj2.renshu - this.data.renshu
await update(table, obj2)

if (ruleForm.id ) {
await update(`shequhuodongbaoming`, ruleForm)
}
else {
await add(`shequhuodongbaoming`, ruleForm)
}
}


}
else {


//跨表计算
obj2 = wx.getStorageSync('crossObj');
var table = wx.getStorageSync('crossTable');
obj2.renshu
obj2.renshu - this.data.renshu
await update(table, obj2)
if (ruleForm.id || this.data.editStatus) {
this.data.editStatus?ruleForm['id']= getApp().globalData.detailId:""
await update(`shequhuodongbaoming`, ruleForm)
}
else {
await add(`shequhuodongbaoming`, ruleForm)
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