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

biaoti:"",
fengmian:"",
    neirongleixingList:"${column.customize}".split(','),
    neirongleixingIndex:null,
xuanchuanshipin:"",
shangchuanshijian:"请选择时间",
showshangchuanshijian:false,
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
const neirongleixingres = await option('neirongleixing/neirongleixing')
    neirongleixingres.data.unshift('请选择内容类型')
this.setData({
    neirongleixingList: neirongleixingres.data
})


let  ro=this.data.ro
if(options?.cross){
var obj = wx.getStorageSync('crossObj');

for (var o in obj){

if(o=='biaoti'){
            this.setData({
                            biaoti: obj[o],
        })
        ro.biaoti = true;
    continue;
}else{
    }


if(o=='fengmian'){
            this.setData({
                fengmianPath :baseURL+ obj[o].split(",")[0],
        })

        ro.fengmian = true;
    continue;
}else{
    }


if(o=='neirongleixing'){
            this.setData({
                            neirongleixing: obj[o],
        })
        ro.neirongleixing = true;
    continue;
}else{
    }


if(o=='xuanchuanshipin'){
            this.setData({
                            xuanchuanshipin: obj[o],
        })
        ro.xuanchuanshipin = true;
    continue;
}else{
    }


if(o=='shangchuanshijian'){
            this.setData({
                            shangchuanshijian: obj[o],
        })
        ro.shangchuanshijian = true;
    continue;
}else{
    }


if(o=='thumbsupnum'){
            this.setData({
                            thumbsupnum: obj[o],
        })
        ro.thumbsupnum = true;
    continue;
}else{
    }


if(o=='crazilynum'){
            this.setData({
                            crazilynum: obj[o],
        })
        ro.crazilynum = true;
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
    neirongleixingres.data.map((item, index) => {
    if (item == data.neirongleixing) {
        this.setData({
                neirongleixingIndex: index,
                neirongleixing: item
        })
                                                                                                                                                        }else if (this.data.neirongleixingList.length == 1) {
        this.setData({
                neirongleixingIndex: 0,
                neirongleixing: v
        })
    }
})




const url = wx.getStorageSync("baseURL") + "/"
const detailList = data
let  objtemp= {
detailList,
        biaoti: data.biaoti,
        fengmian:data?.fengmian?.split(',')[0],
        fengmianPath:baseURL+data?.fengmian?.split(',')[0],
        xuanchuanshipin: data.xuanchuanshipin,
        shangchuanshijian:utils.getCurrentDate("yMDhms"),
        thumbsupnum: '0',

        crazilynum: '0',

}
this.setData(objtemp);

//ss读取
        let h = this.data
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





this.setData({
    shangchuanshijian:utils.getCurrentDate("yMDhms")
})



},





















uploadfengmian() {
wx.chooseImage({
count: 1,
sizeType: ['compressed'],
sourceType: ['album', 'camera'],
success: async (res) => {
const tempFilePaths = res.tempFilePaths;
// 本地临时图片的路径
this.setData({
        fengmianPath: tempFilePaths[0]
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
                    fengmian: 'file/' + result.file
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








async neirongleixingChange(e) {
const selectedIndex = e.detail.value;
let  neirongleixing=this.data.neirongleixingList[selectedIndex]
this.setData({
    neirongleixingIndex: selectedIndex,
    neirongleixing
});
},








uploadxuanchuanshipin() {
wx.chooseImage({
count: 1,
sizeType: ['compressed'],
sourceType: ['album', 'camera'],
success: async (res) => {
const tempFilePaths = res.tempFilePaths;
// 本地临时图片的路径
this.setData({
        xuanchuanshipinPath: tempFilePaths[0]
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
                    xuanchuanshipin: 'file/' + result.file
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








onshangchuanshijianTap(){
this.setData({
showshangchuanshijian: true,
})

},
shangchuanshijianTap(e) {
 this.setData({
 shangchuanshijian: e.detail.data
 })

        let c = this.data;
        let h = this.data;


},






















async submit() {
let that = this
var query = wx.createSelectorQuery();





if(this.data.shangchuanshijian?.includes("请选择") || this.data.shangchuanshijian==""){
wx.showToast({
icon: "none",
title: `上传时间不能为空`,
})
return
}









const baseURL = wx.getStorageSync('baseURL') + "/"
const regex = new RegExp(baseURL, "g");
const obj={
biaoti: this.data. biaoti,
fengmian:this.data.fengmian?.replace(regex, ""),
neirongleixing: this.data. neirongleixing,
xuanchuanshipin: this.data. xuanchuanshipin,
shangchuanshijian: this.data. shangchuanshijian,
}
const detailId= getApp().globalData.detailId
const tableName= `xuanchuanshipin`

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
























if(this.data.neirongleixingList[this.data.neirongleixingIndex]==undefined ){
wx.showToast({
icon: "none",
title: `内容类型不能为空`,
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
let corssRes = await list(`xuanchuanshipin`, params)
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
await update(`xuanchuanshipin`, ruleForm)
}
else {
await add(`xuanchuanshipin`, ruleForm)
}
}


}
else {


//跨表计算
if (ruleForm.id || this.data.editStatus) {
this.data.editStatus?ruleForm['id']= getApp().globalData.detailId:""
await update(`xuanchuanshipin`, ruleForm)
}
else {
await add(`xuanchuanshipin`, ruleForm)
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