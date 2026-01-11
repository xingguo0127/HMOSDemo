// 图标数据模型
interface GridItemData {
    icon: Resource
    row: number
    col: number
    rowSpan?: number
    colSpan?: number
    radius: number
}

// 应用图标组件 (56x56 图标在 64x64 单元格中居中，padding 4)
@Component
struct AppIcon {
    @Prop icon: Resource
    @Prop iconSize: number = 56
    @Prop radius: number = 16

    build() {
        Image(this.icon)
            .width(this.iconSize)
            .height(this.iconSize)
            .borderRadius(this.radius)
            .objectFit(ImageFit.Cover)
    }
}

// 小组件组件
@Component
struct Widget {
    @Prop icon: Resource
    @Prop radius: number = 24

    build() {
        Image(this.icon)
            .width('100%')
            .height('100%')
            .borderRadius(this.radius)
            .objectFit(ImageFit.Cover)
    }
}

// 页面指示器组件
@Component
struct PageIndicator {
    @Prop total: number = 5
    @Prop current: number = 2

    build() {
        Row({ space: 10 }) {
            ForEach(Array.from({ length: this.total }), (_: undefined, index: number) => {
                if (index === this.current) {
                    Row()
                        .width(12)
                        .height(8)
                        .borderRadius(4)
                        .backgroundColor(Color.White)
                } else {
                    Circle()
                        .width(8)
                        .height(8)
                        .fill(Color.White)
                        .opacity(0.4)
                }
            })
        }
    }
}

@Entry
@Component
struct Index {
    // 主网格数据 (4列 x 6行)
    // 单元格 64x56，列间距 20，行间距 36
    // Grid 宽度: 64*4 + 20*3 = 316
    // Grid 高度: 56*6 + 36*5 = 516
    private gridItems: GridItemData[] = [
        // 2*4 日历小组件 (跨2行4列)
        { icon: $r('app.media.widget_2x4'), row: 0, col: 0, rowSpan: 2, colSpan: 4, radius: 24 },
        // 1*1 应用图标
        { icon: $r('app.media.icon_iot'), row: 2, col: 0, radius: 16 },
        { icon: $r('app.media.icon_wallet'), row: 2, col: 1, radius: 16 },
        { icon: $r('app.media.icon_mall'), row: 3, col: 0, radius: 16 },
        { icon: $r('app.media.icon_game'), row: 3, col: 1, radius: 16 },
        { icon: $r('app.media.icon_clock'), row: 4, col: 0, radius: 16 },
        { icon: $r('app.media.icon_note'), row: 4, col: 1, radius: 16 },
        // 2*2 小组件 (跨2行2列)
        { icon: $r('app.media.widget_2x2'), row: 2, col: 2, rowSpan: 2, colSpan: 2, radius: 24 },
        // 1*2 小组件 (跨1行2列)
        { icon: $r('app.media.widget_1x2'), row: 5, col: 2, colSpan: 2, radius: 20 },
    ]

    // Dock 图标数据
    private dockIcons: Resource[] = [
        $r('app.media.docker_call'),
        $r('app.media.docker_message'),
        $r('app.media.docker_browser'),
        $r('app.media.docker_camera'),
    ]

    build() {
        Stack() {
            // 背景图片
            Image($r('app.media.phone_bg'))
                .width('100%')
                .height('100%')
                .objectFit(ImageFit.Cover)

            Column() {
                // 主网格 (4列 x 5行)
                // 单元格 64x64，间距 20
                Grid() {
                    ForEach(this.gridItems, (item: GridItemData) => {
                        GridItem() {
                            if (item.rowSpan || item.colSpan) {
                                Widget({ icon: item.icon, radius: item.radius })
                            } else {
                                AppIcon({ icon: item.icon, radius: item.radius })
                            }
                        }
                        .rowStart(item.row)
                        .rowEnd(item.rowSpan ? item.row + item.rowSpan - 1 : item.row)
                        .columnStart(item.col)
                        .columnEnd(item.colSpan ? item.col + item.colSpan - 1 : item.col)
                    })
                }
                .columnsTemplate('1fr 1fr 1fr 1fr')
                .rowsTemplate('1fr 1fr 1fr 1fr 1fr 1fr')
                .columnsGap(20)
                .rowsGap(36)
                .width(316)
                .height(516)

                // 页面指示器
                PageIndicator({ total: 5, current: 2 })
                    .margin({ top: 38 })

                // 底部 Dock 栏
                Grid() {
                    ForEach(this.dockIcons, (icon: Resource) => {
                        GridItem() {
                            AppIcon({ icon: icon, radius: 16 })
                        }
                    })
                }
                .columnsTemplate('1fr 1fr 1fr 1fr')
                .rowsTemplate('1fr')
                .columnsGap(28)
                .width(308)
                .height(56)
                .margin({ top: 18 })

                // 底部导航条
                Row()
                    .width(108)
                    .height(6)
                    .borderRadius(4)
                    .backgroundColor('rgba(255, 255, 255, 0.6)')
                    .backdropBlur(40)
                    .margin({ top: 40 })
            }
            .width('100%')
            .height('100%')
            .padding({ top: 80 })
            .alignItems(HorizontalAlign.Center)
            .expandSafeArea([SafeAreaType.SYSTEM], [SafeAreaEdge.TOP, SafeAreaEdge.BOTTOM])
        }
        .width('100%')
        .height('100%')
    }
}
