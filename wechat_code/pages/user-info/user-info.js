const dateUtils = require('../../utils/defautils')
const menuData=require('../../utils/menu.js')
const {
SendverificationCode,
option,
follow,wxbind,wxunbind
} = require('../../api/login.js')
const {
levelOption,
sheng,
update,
session
} = require('../../api/index.js')
const utils = require("../../utils/index.js")
Page({
data: {
code:'',
openid:'',
tableName:"",
ro:{
},
zhanghao:'',
mima:'',
xingming:'',
shouji:'',
xingbieList:"男,女".split(','),
xingbieIndex:null,

touxiang:'../../static/upload.png',
tempPathtouxiang:'../../static/upload.png',
zhuzhi:'',
shenfenzheng:'',
fangchanzheng:'../../static/upload.png',
tempPathfangchanzheng:'../../static/upload.png',
pquestion:'',
panswer:'',

registerContainerClass: "",
role:""

},

async onLoad() {

wx.login({
provider: 'weixin',
success: function (res) {
let code = res.code;
if (code) {
this.setData({
code
});
}
}.bind(this)
});
let tableName = wx.getStorageSync("nowTable");
const menu = menuData.default.list()
const name = wx.getStorageSync("role")
let role
menu.map(obj => {
if (name == obj.roleName) {
role = obj.tableName
}
})
this.setData({
role,
tableName
})
const  userInfo  = getApp().globalData.userInfo
const   baseURL= wx.getStorageSync('baseURL')+"/"
    let userInfoObj={}
    userInfoObj["zhanghao"]= userInfo.zhanghao==null?"":userInfo.zhanghao
    userInfoObj["mima"]= userInfo.mima==null?"":userInfo.mima
    userInfoObj["xingming"]= userInfo.xingming==null?"":userInfo.xingming
this.setData({
shouji: userInfo.shouji,
})
this.data.xingbieList?.map((v, index) => {
if (v ==  userInfo.xingbie) {
this.setData({
xingbieIndex: index
})
}
})

userInfo['touxiang']=userInfo?.touxiang?.replace('upload','file')
this.setData({
touxiang:baseURL+userInfo.touxiang,
tempPathtouxiang:baseURL+userInfo.touxiang,
})
    userInfoObj["zhuzhi"]= userInfo.zhuzhi==null?"":userInfo.zhuzhi
    userInfoObj["shenfenzheng"]= userInfo.shenfenzheng==null?"":userInfo.shenfenzheng
userInfo['fangchanzheng']=userInfo?.fangchanzheng?.replace('upload','file')
this.setData({
fangchanzheng:baseURL+userInfo.fangchanzheng,
tempPathfangchanzheng:baseURL+userInfo.fangchanzheng,
})
    userInfoObj["pquestion"]= userInfo.pquestion==null?"":userInfo.pquestion
    userInfoObj["panswer"]= userInfo.panswer==null?"":userInfo.panswer
    userInfoObj["sfsh"]= userInfo.sfsh==null?"":userInfo.sfsh
    userInfoObj["shhf"]= userInfo.shhf==null?"":userInfo.shhf
    this.setData(
        userInfoObj
    )
//ss读取

},
async onShow() {
},
async sendCodeHandler() {
if (!this.data.canSendCode) {
return;
}
if (this.data.shouji == "") {
wx.showToast({
title: '请输入手机',
icon: 'none'
})
return;
} else {
if (validatePhoneNumber(this.data.shouji) == false) {
wx.showToast({
title: '请输入有效手机',
icon: 'none'
})
return;
} else {
const res = await SendverificationCode("${tableName}", 'sendsms','shouji',  this.data.shouji)
this.setData({
smscode: res.data
})
}
}
this.setData({
canSendCode: false,
});
let time = this.data.countdown;
let timer = setInterval(() => {
time--;
this.setData({
countdown: time, // 更新倒计时的时间
});
if (time <= 0) {
clearInterval(timer); // 倒计时结束，清除定时器
this.setData({
buttonText: '发送验证码',
canSendCode: true,
countdown: 60
});
}
}, 1000);

},
xingbieChange(e) {
const selectedIndex = e.detail.value;
this.setData({
xingbieIndex: selectedIndex,
});
},
touxiangTap() {
wx.chooseImage({
count: 1,
sizeType: ['compressed'],
sourceType: ['album', 'camera'],
success: async (res) => {
const tempFilePaths = res.tempFilePaths;
// 本地临时图片的路径
this.setData({
tempPathtouxiang: tempFilePaths[0]
})
// 上传网络图片
const  baseURL=  wx.getStorageSync("baseURL")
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
        touxiang: 'file/' + result.file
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



}
})
},
fangchanzhengTap() {
wx.chooseImage({
count: 1,
sizeType: ['compressed'],
sourceType: ['album', 'camera'],
success: async (res) => {
const tempFilePaths = res.tempFilePaths;
// 本地临时图片的路径
this.setData({
tempPathfangchanzheng: tempFilePaths[0]
})
// 上传网络图片
const  baseURL=  wx.getStorageSync("baseURL")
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
        fangchanzheng: 'file/' + result.file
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



}
})
},
quitTap(){
let saveBaseURL = wx.getStorageSync('baseURL')

wx.clearStorageSync();
wx.setStorageSync('baseURL', saveBaseURL)
wx.reLaunch({
url: "/pages/login/login"
});
},
async  saveTap(){


const baseURL = wx.getStorageSync('baseURL') + "/"
const regex = new RegExp(baseURL, "g");
const resultObj={
zhanghao:this.data.zhanghao,
mima:this.data.mima,
mima2:this.data.mima2,
xingming:this.data.xingming,
shouji:this.data.shouji,
xingbie:this.data.xingbieIndex ? this.data.xingbieList[this.data.xingbieIndex] : "",
touxiang:this.data.touxiang.replace(regex, ""),
zhuzhi:this.data.zhuzhi,
shenfenzheng:this.data.shenfenzheng,
fangchanzheng:this.data.fangchanzheng.replace(regex, ""),
pquestion:this.data.pquestion,
panswer:this.data.panswer,
shhf:this.data.shhf,
id:getApp().globalData.userInfo.id

}
const res = await update(this.data.role, resultObj)
if (res.code == 0) {
const userInfoRes = await session(this.data.role)
if (userInfoRes.code == 0) {
getApp().globalData.userInfo = userInfoRes.data
wx.reLaunch({
url: '/pages/center/center',
})
}
} else {
wx.showToast({
title: res.msg,
icon: "none"
})
}

},
async   getSession(){
let res = await session(this.data.role)
getApp().globalData.userInfo=res.data
this.setData({
openid:res.data.openid
})
}
});