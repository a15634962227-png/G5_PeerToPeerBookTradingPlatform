const menu = {
    list() {
        return [
            {
                "backMenu": [
                    {
                        "child": [
                            {
                                "appFrontIcon": "cuIcon-attentionfavor",
                                "buttons": ["Add", "View", "Edit", "Delete"],
                                "menu": "User",
                                "menuJump": "List",
                                "tableName": "user"
                            }
                        ],
                        "menu": "User Management"
                    },
                    {
                        "child": [
                            {
                                "appFrontIcon": "cuIcon-full",
                                "buttons": ["Add", "View", "Edit", "Delete"],
                                "menu": "Merchant",
                                "menuJump": "List",
                                "tableName": "merchant"
                            }
                        ],
                        "menu": "Merchant Management"
                    },
                    {
                        "child": [
                            {
                                "appFrontIcon": "cuIcon-goods",
                                "buttons": ["Add", "View", "Edit", "Delete"],
                                "menu": "Book Category",
                                "menuJump": "List",
                                "tableName": "book-category"
                            }
                        ],
                        "menu": "Category Management"
                    },
                    {
                        "child": [
                            {
                                "appFrontIcon": "cuIcon-pic",
                                "buttons": ["Add", "View", "modify", "Delete"],
                                "menu": "Second-hand Books",
                                "menuJump": "List",
                                "tableName": "second-hand-book"
                            },
                            {
                                "appFrontIcon": "cuIcon-message",
                                "buttons": ["View", "Edit", "Delete"],
                                "menu": "Book Comments",
                                "menuJump": "List",
                                "tableName": "second-hand-book-comment"
                            }
                        ],
                        "menu": "Book Management"
                    },
                    {
                        "child": [
                            {
                                "appFrontIcon": "cuIcon-camera",
                                "buttons": ["View", "Edit"],
                                "menu": "About Us",
                                "tableName": "aboutus"
                            },
                            {
                                "appFrontIcon": "cuIcon-goodsnew",
                                "buttons": ["View", "Edit"],
                                "menu": "System Introduction",
                                "tableName": "systemintro"
                            },
                            {
                                "appFrontIcon": "cuIcon-phone",
                                "buttons": ["View", "Edit", "Delete"],
                                "menu": "Banner Management",
                                "tableName": "config"
                            },
                            {
                                "appFrontIcon": "cuIcon-news",
                                "buttons": ["Add", "View", "Edit", "Delete"],
                                "menu": "Announcements",
                                "tableName": "news"
                            }
                        ],
                        "menu": "System Management"
                    },
                    {
                        "child": [
                            {
                                "appFrontIcon": "cuIcon-send",
                                "buttons": ["View", "Edit", "Delete"],
                                "menu": "Completed Orders",
                                "tableName": "orders/Completed"
                            },
                            {
                                "appFrontIcon": "cuIcon-camera",
                                "buttons": ["View", "Edit", "Delete"],
                                "menu": "Cancelled Orders",
                                "tableName": "orders/Cancelled"
                            },
                            {
                                "appFrontIcon": "cuIcon-phone",
                                "buttons": ["View", "Edit", "Delete"],
                                "menu": "Refunded Orders",
                                "tableName": "orders/Refunded"
                            },
                            {
                                "appFrontIcon": "cuIcon-copy",
                                "buttons": ["View", "Edit", "Delete"],
                                "menu": "Unpaid Orders",
                                "tableName": "orders/Unpaid"
                            },
                            {
                                "appFrontIcon": "cuIcon-rank",
                                "buttons": ["View", "Edit", "Delete"],
                                "menu": "Shipped Orders",
                                "tableName": "orders/Shipped"
                            },
                            {
                                "appFrontIcon": "cuIcon-vipcard",
                                "buttons": ["View", "Edit", "Delete"],
                                "menu": "Paid Orders",
                                "tableName": "orders/Paid"
                            },
                            {
                                "appFrontIcon": "cuIcon-form",
                                "buttons": ["View"],
                                "menu": "Order Reports",
                                "tableName": "order-reports"
                            }
                        ],
                        "menu": "Order Management"
                    }
                ],
                "frontMenu": [
                    {
                        "child": [
                            {
                                "appFrontIcon": "cuIcon-pic",
                                "buttons": ["View"],
                                "menu": "Second-hand Book List",
                                "menuJump": "List",
                                "tableName": "second-hand-book"
                            }
                        ],
                        "menu": "Second-hand Book Module"
                    }
                ],
                "hasBackLogin": "Yes",
                "hasBackRegister": "No",
                "hasFrontLogin": "No",
                "hasFrontRegister": "No",
                "roleName": "Administrator",
                "tableName": "users"
            },
            {
                "backMenu": [],
                "frontMenu": [
                    {
                        "child": [
                            {
                                "appFrontIcon": "cuIcon-pic",
                                "buttons": ["View"],
                                "menu": "Second-hand Book List",
                                "menuJump": "List",
                                "tableName": "second-hand-book"
                            }
                        ],
                        "menu": "Second-hand Book Module"
                    }
                ],
                "hasBackLogin": "Yes",
                "hasBackRegister": "No",
                "hasFrontLogin": "Yes",
                "hasFrontRegister": "Yes",
                "roleName": "User",
                "tableName": "user"
            },
            {
                "backMenu": [
                    {
                        "child": [
                            {
                                "appFrontIcon": "cuIcon-pic",
                                "buttons": ["Add", "View", "modify", "Delete", "View Comments"],
                                "menu": "Second-hand Books",
                                "menuJump": "List",
                                "tableName": "second-hand-book"
                            }
                        ],
                        "menu": "Book Management"
                    },
                    {
                        "child": [
                            {
                                "appFrontIcon": "cuIcon-send",
                                "buttons": ["View", "Edit", "Delete"],
                                "menu": "Completed Orders",
                                "tableName": "orders/Completed"
                            },
                            {
                                "appFrontIcon": "cuIcon-camera",
                                "buttons": ["View", "Edit", "Delete"],
                                "menu": "Cancelled Orders",
                                "tableName": "orders/Cancelled"
                            },
                            {
                                "appFrontIcon": "cuIcon-phone",
                                "buttons": ["View", "Edit", "Delete"],
                                "menu": "Refunded Orders",
                                "tableName": "orders/Refunded"
                            },
                            {
                                "appFrontIcon": "cuIcon-copy",
                                "buttons": ["View", "Edit", "Delete"],
                                "menu": "Unpaid Orders",
                                "tableName": "orders/Unpaid"
                            },
                            {
                                "appFrontIcon": "cuIcon-rank",
                                "buttons": ["View", "Edit", "Delete"],
                                "menu": "Shipped Orders",
                                "tableName": "orders/Shipped"
                            },
                            {
                                "appFrontIcon": "cuIcon-vipcard",
                                "buttons": ["View", "Edit", "Delete", "Ship"],
                                "menu": "Paid Orders",
                                "tableName": "orders/Paid"
                            },
                            {
                                "appFrontIcon": "cuIcon-form",
                                "buttons": ["View"],
                                "menu": "Order Reports",
                                "tableName": "order-reports"
                            }
                        ],
                        "menu": "Order Management"
                    }
                ],
                "frontMenu": [
                    {
                        "child": [
                            {
                                "appFrontIcon": "cuIcon-pic",
                                "buttons": ["View"],
                                "menu": "Second-hand Book List",
                                "menuJump": "List",
                                "tableName": "second-hand-book"
                            }
                        ],
                        "menu": "Second-hand Book Module"
                    }
                ],
                "hasBackLogin": "Yes",
                "hasBackRegister": "Yes",
                "hasFrontLogin": "No",
                "hasFrontRegister": "No",
                "roleName": "Merchant",
                "tableName": "merchant"
            }
        ]
    }
}
export default menu;