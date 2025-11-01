
const dateUtils = require('../../utils/defautils')
const utils = require("../../utils/index.js")
const {
SendverificationCode,
register,
option,
    smscode,
follow
} = require('../../api/login.js')
const {
    levelOption,
    sheng,
} = require('../../api/index.js')
Page({
data: {
     zhanghao:'',
     mima:'',
     xingming:'',
     shouji:'',
xingbieList:"男,女".split(','),
xingbieIndex:0,
    touxiang:'',
    tempPathtouxiang:'../../static/upload.png',
     zhuzhi:'',
     shenfenzheng:'',
    fangchanzheng:'',
    tempPathfangchanzheng:'../../static/upload.png',
     pquestion:'',
     panswer:'',
     shhf:'',

    registerContainerClass: "",

},

async onLoad() {
















},
onUnload() {
},
async onShow() {





    this.setData({
            xingbieList:  "男,女".split(',')
    })











},







zhanghaoInput(e) {
this.setData({
    zhanghao: e.detail.value
})
},

mimaInput(e) {
this.setData({
    mima: e.detail.value
})
},

xingmingInput(e) {
this.setData({
    xingming: e.detail.value
})
},

shoujiInput(e) {
this.setData({
    shouji: e.detail.value
})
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
let tempPathtouxiang= tempFilePaths[0]
// 本地临时图片的路径
this.setData({
    tempPathtouxiang,
})
// 上传网络图片
const  baseURL= wx.getStorageSync('baseURL')
    if(baseURL){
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



}
})
},

zhuzhiInput(e) {
this.setData({
    zhuzhi: e.detail.value
})
},

shenfenzhengInput(e) {
this.setData({
    shenfenzheng: e.detail.value
})
},


fangchanzhengTap() {
wx.chooseImage({
count: 1,
sizeType: ['compressed'],
sourceType: ['album', 'camera'],
success: async (res) => {
const tempFilePaths = res.tempFilePaths;
let tempPathfangchanzheng= tempFilePaths[0]
// 本地临时图片的路径
this.setData({
    tempPathfangchanzheng,
})
// 上传网络图片
const  baseURL= wx.getStorageSync('baseURL')
    if(baseURL){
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



}
})
},

pquestionInput(e) {
this.setData({
    pquestion: e.detail.value
})
},

panswerInput(e) {
this.setData({
    panswer: e.detail.value
})
},

sfshInput(e) {
this.setData({
    sfsh: e.detail.value
})
},

shhfInput(e) {
this.setData({
    shhf: e.detail.value
})
},

async  register(){
if (this.data.zhanghao == "") {
wx.showToast({
title: '请输入账号',
icon: "none"
})
return;
}
if (this.data.mima == "") {
wx.showToast({
title: '请输入密码',
icon: "none"
})
return;
}
if (this.data.mima2=="") {
wx.showToast({
title: '请输入确认密码',
icon: "none"
})
return;
}
if (this.data.mima !== this.data.mima2) {
wx.showToast({
title: '密码与确认密码不一致!!',
icon: "none"
})
return;
}
    const myid = this.data.shenfenzheng.replace(/\s/g, '')
  if (myid== "") {
            }else if (!utils.validateIDCard(myid) ) {
wx.showToast({
title: '请输入有效身份证',
icon: 'none'
})
return;
}
    if (this.data.pquestion == "") {
        wx.showToast({
            title: '请输入密保问题',
            icon: "none"
        })
        return;
    }
    if (this.data.panswer == "") {
        wx.showToast({
            title: '请输入密保答案',
            icon: "none"
        })
        return;
    }















    const regex = new RegExp(wx.getStorageSync("baseURL"), "g");
  const resultObj={
        zhanghao:this.data.zhanghao,
        mima:this.data.mima,
        mima2:this.data.mima2,
        xingming:this.data.xingming,
        shouji:this.data.shouji,
        xingbie: this.data.xingbieList?.length ? this.data.xingbieList[this.data.xingbieIndex] : "",
        touxiang:this.data.touxiang.replace(regex, ""),
        zhuzhi:this.data.zhuzhi,
        shenfenzheng:this.data.shenfenzheng,
        fangchanzheng:this.data.fangchanzheng.replace(regex, ""),
        pquestion:this.data.pquestion,
        panswer:this.data.panswer,
        shhf:this.data.shhf,
  }
    const name="zhanghao"
    const password="mima"
    const res = await register("yezhu", name, this.data[name],password , this.data[password], resultObj)
if (res.code == 0) {
wx.navigateTo({
url: '../login/login',
})
} else {
wx.showToast({
title: res.msg,
icon: "none"
})
}

}



});