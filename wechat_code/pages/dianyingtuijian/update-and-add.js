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

dianyingmingcheng:"",
dianyingfengmian:"",
daoyan:"",
zhuyan:"",
shangyingshijian:"请选择日期",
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

if(o=='dianyingmingcheng'){
            this.setData({
                            dianyingmingcheng: obj[o],
        })
        ro.dianyingmingcheng = true;
    continue;
}else{
    }


if(o=='dianyingfengmian'){
            this.setData({
                dianyingfengmianPath :baseURL+ obj[o].split(",")[0],
        })

        ro.dianyingfengmian = true;
    continue;
}else{
    }


if(o=='daoyan'){
            this.setData({
                            daoyan: obj[o],
        })
        ro.daoyan = true;
    continue;
}else{
    }


if(o=='zhuyan'){
            this.setData({
                            zhuyan: obj[o],
        })
        ro.zhuyan = true;
    continue;
}else{
    }


if(o=='shangyingshijian'){
            this.setData({
                            shangyingshijian: obj[o],
        })
        ro.shangyingshijian = true;
    continue;
}else{
    }


if(o=='dianyingjianjie'){
            this.setData({
                            dianyingjianjie: obj[o],
        })
        ro.dianyingjianjie = true;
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


const url = wx.getStorageSync("baseURL") + "/"
const detailList = data
let  objtemp= {
detailList,
        dianyingmingcheng: data.dianyingmingcheng,
        dianyingfengmian:data?.dianyingfengmian?.split(',')[0],
        dianyingfengmianPath:baseURL+data?.dianyingfengmian?.split(',')[0],
        daoyan: data.daoyan,
        zhuyan: data.zhuyan,
        shangyingshijian: data.shangyingshijian,
        dianyingjianjie: data.dianyingjianjie,
        thumbsupnum: '0',

        crazilynum: '0',

}
this.data.editStatus? getApp().globalData.editorContent=data.dianyingjianjie:""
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








},





















uploaddianyingfengmian() {
wx.chooseImage({
count: 1,
sizeType: ['compressed'],
sourceType: ['album', 'camera'],
success: async (res) => {
const tempFilePaths = res.tempFilePaths;
// 本地临时图片的路径
this.setData({
        dianyingfengmianPath: tempFilePaths[0]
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
                    dianyingfengmian: 'file/' + result.file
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
























shangyingshijianChange(e) {
this.setData({
shangyingshijian: e.detail.value
})
},






























async submit() {
let that = this
var query = wx.createSelectorQuery();





if(this.data.shangyingshijian?.includes("请选择") || this.data.shangyingshijian==""){
wx.showToast({
icon: "none",
title: `上映时间不能为空`,
})
return
}










const baseURL = wx.getStorageSync('baseURL') + "/"
const regex = new RegExp(baseURL, "g");
const obj={
dianyingmingcheng: this.data. dianyingmingcheng,
dianyingfengmian:this.data.dianyingfengmian?.replace(regex, ""),
daoyan: this.data. daoyan,
zhuyan: this.data. zhuyan,
shangyingshijian: this.data. shangyingshijian,
dianyingjianjie: getApp().globalData.editorContent,
}
const detailId= getApp().globalData.detailId
const tableName= `dianyingtuijian`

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























































let dianyingjianjie=  getApp().globalData.editorContent
ruleForm['dianyingjianjie']=getApp().globalData.editorContent
if(dianyingjianjie==='' ){
wx.showToast({
icon: "none",
title: `电影简介不能为空`,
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
let corssRes = await list(`dianyingtuijian`, params)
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
await update(`dianyingtuijian`, ruleForm)
}
else {
await add(`dianyingtuijian`, ruleForm)
}
}


}
else {


//跨表计算
if (ruleForm.id || this.data.editStatus) {
this.data.editStatus?ruleForm['id']= getApp().globalData.detailId:""
await update(`dianyingtuijian`, ruleForm)
}
else {
await add(`dianyingtuijian`, ruleForm)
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