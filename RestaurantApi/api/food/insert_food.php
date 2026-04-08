<?php
header("Access-Control-Allow-Origin: *");
header("Content-Type: application/json; charset=UTF-8");

include_once "../../library/function.php";
include_once "../../library/create_image.php";

if (isset($_POST["food_name"])
    && isset($_POST["food_name_en"])
    && isset($_POST["food_price"])
	&& isset($_POST["food_info"])
	&& isset($_POST["food_info_en"])
	&& is_auth()
  
) {
  	$cat_id = $_POST["cat_id"];
     $food_name = $_POST["food_name"];
    $food_name_en = $_POST["food_name_en"];
	$food_price = $_POST["food_price"];
	$food_offer = $_POST["food_offer"] == null ? "" : $_POST["food_offer"]  ;
    $food_info = $_POST["food_info"];
	$food_info_en = $_POST["food_info_en"] == null ?"" : $_POST["food_info_en"] ;
	if (!empty($_FILES["file"]['name']) )
	{
		$images = uploadImage("file" , '../../images/food/' , 200 , 600);
		$img_image = $images["image"];
		$img_thumbnail = $images["thumbnail"];
    
	}
	else
	{
		$img_image = "";
		$img_thumbnail = "";
	}


    $insertArray = array();
	array_push($insertArray, htmlspecialchars(strip_tags($cat_id)));
    array_push($insertArray, htmlspecialchars(strip_tags($food_name)));
    array_push($insertArray, htmlspecialchars(strip_tags($food_name_en)));
	array_push($insertArray, htmlspecialchars(strip_tags($food_price)));
    array_push($insertArray, htmlspecialchars(strip_tags($food_offer)));
	array_push($insertArray, htmlspecialchars(strip_tags($food_info)));
    array_push($insertArray, htmlspecialchars(strip_tags($food_info_en)));
	
	  array_push($insertArray, htmlspecialchars(strip_tags($img_image)));
    array_push($insertArray, htmlspecialchars(strip_tags($img_thumbnail)));


    $sql = "insert into food
        (cat_id,food_name , food_name_en ,
		food_price ,food_offer ,
		food_info ,food_info_en ,		
		food_image , food_thumbnail
		, food_regdate )
            values(?,? , ? ,
			? , ? ,
			? , ? ,
			? , ? ,
			 now())";
    $result = dbExec($sql, $insertArray);


    $resJson = array("result" => "success", "code" => "200", "message" => "done");
    echo json_encode($resJson, JSON_UNESCAPED_UNICODE);
} else {
    //bad request
    $resJson = array("result" => "fail", "code" => "400", "message" => "error");
    echo json_encode($resJson, JSON_UNESCAPED_UNICODE);
}
