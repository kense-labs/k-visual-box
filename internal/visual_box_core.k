namespace visual_box_core;

fn whisker_margin(iqr: i64) -> i64 {
    return (iqr * 3) / 2; // 1.5 * IQR
}
