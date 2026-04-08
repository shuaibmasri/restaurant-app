<?php
header("Access-Control-Allow-Origin: *");
header("Content-Type: application/json; charset=UTF-8");

include_once "../../library/function.php";
if (
    isset($_GET["bill_id"])
    && is_numeric($_GET["bill_id"])
    && is_auth()
) {
    $bill_id = htmlspecialchars(strip_tags($_GET["bill_id"]));

    $deleteArray = array();
    array_push($deleteArray, $bill_id);
    $sql = "delete from bill where bill_id = ?";
    $result = dbExec($sql, $deleteArray);
	$sql = "delete from detail_bill where bill_id = ?";
    $result = dbExec($sql, $deleteArray);

    $resJson = array("result" => "success", "code" => "200", "message" => "done");
    echo json_encode($resJson, JSON_UNESCAPED_UNICODE);
} else {
    //bad request
    $resJson = array("result" => "fail", "code" => "400", "message" => "error");
    echo json_encode($resJson, JSON_UNESCAPED_UNICODE);
}
