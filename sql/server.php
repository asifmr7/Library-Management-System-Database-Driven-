<?php

$db = mysqli_connect('localhost', 'root', '', 'folder') or die("kill mysql");
if($_POST["called_from"]=="member"){
$Member_ID = "";
$Member_Name = "";
$F_Name = "";
$Mother_Name = "";
$NID="";
$contact    = "";
$membership_status="";
$reg_date="";
$present_address_appt_no = "";
$present_addresss_street = "";
$present_address_city= "";
$permanent_address_appt_no = "";
$permanent_address_street= "";
$permanent_address_city = "";
$errors = array(); 


// REGISTER USER

  // receive all input values from the form
  $Member_ID  = mysqli_real_escape_string($db, $_POST['Member_ID']);
  $Member_Name= mysqli_real_escape_string($db, $_POST['Member_Name']);
  $F_Name  = mysqli_real_escape_string($db, $_POST['F_Name']);
  $M_Name  = mysqli_real_escape_string($db, $_POST['M_Name']);
  $NID = mysqli_real_escape_string($db, $_POST['NID']);
  $contact = mysqli_real_escape_string($db, $_POST['contact_info']);
  $membership_status = mysqli_real_escape_string($db, $_POST['membership_status']);
  $reg_date = mysqli_real_escape_string($db, $_POST['Reg_date']);
  $present_address_appt_no= mysqli_real_escape_string($db, $_POST['Pres_add_appt_no']);
  $present_addresss_street= mysqli_real_escape_string($db, $_POST['Pres_add_street']);
  $present_address_city = mysqli_real_escape_string($db, $_POST['Pres_add_city']);
  $permanent_address_appt_no = mysqli_real_escape_string($db, $_POST['Per_add_appt_no']);
  $permanent_address_street = mysqli_real_escape_string($db, $_POST['Per_add_street']);
  $permanent_address_city = mysqli_real_escape_string($db, $_POST['Per_add_city']);

  $sql = "INSERT INTO members (Member_ID, Member_Name, F_Name,M_Name, NID, contact_info,membership_status, Reg_date, Pres_add_appt_no,Pres_add_street, Pres_add_city, Per_add_appt_no,Per_add_street,Per_add_city)
VALUES ('$Member_ID','$Member_Name','$F_Name','$M_Name','$NID','$contact','$membership_status','$reg_date','$present_address_appt_no','$present_addresss_street','$present_address_city','$$permanent_address_appt_no','$permanent_address_street','$permanent_address_city')";

// for testing 

if (mysqli_query($db, $sql)) {
  echo "New record created successfully";
} else {
  echo "Error: " . $sql . "<br>" . mysqli_error($db);
}

}
else if($_POST["called_from"]=="lib") {
	$Lib_ID = "";
$Lib_Name = "";
$contact  = "";
$job_role ="";
$salary = "";
$work_hour ="";
$branch_ID ="";
$errors = array(); 


// REGISTER USER

  // receive all input values from the form
  $Lib_ID  = mysqli_real_escape_string($db, $_POST['Library_ID']);
  $Lib_Name = mysqli_real_escape_string($db, $_POST['Librarian_Name']);
  $contact  = mysqli_real_escape_string($db, $_POST['contact']);
  $job_role = mysqli_real_escape_string($db, $_POST['job_role']);
  $salary = mysqli_real_escape_string($db, $_POST['salary']);
  $work_hour = mysqli_real_escape_string($db, $_POST['work_hour']);
  $branch_ID = mysqli_real_escape_string($db, $_POST['branch_ID']);

  $sql = "INSERT INTO librarians (Librarian_ID, Librarian_Name, contact_info,job_role, salary, work_hour,branch_ID)
VALUES ('$Lib_ID','$Lib_Name','$contact','$job_role','$salary','$work_hour','$branch_ID')";

if (mysqli_query($db, $sql)) {
  echo "New record created successfully";
} else {
  echo "Error: " . $sql . "<br>" . mysqli_error($db);
}


}

else if($_POST["called_from"]=="author"){
	$Auth_ID = "";
$Auth_Name = "";
$Nationality  = "";
$Auth_bio ="";
$errors = array(); 


// REGISTER USER

  // receive all input values from the form
  $Auth_ID = mysqli_real_escape_string($db, $_POST['Author_ID']);
  $Auth_Name = mysqli_real_escape_string($db, $_POST['Author_Name']);
  $Nationality  = mysqli_real_escape_string($db, $_POST['Nationality']);
  $Auth_bio = mysqli_real_escape_string($db, $_POST['Auth_bio']);

  $sql = "INSERT INTO authors (Author_ID, Author_Name, Nationality,Author_biography)
VALUES ('$Auth_ID','$Auth_Name','$Nationality','$Auth_bio')";

if (mysqli_query($db, $sql)) {
  echo "New record created successfully";
} else {
  echo "Error: " . $sql . "<br>" . mysqli_error($db);
}
  

}
else{
	echo("error");
}

header("Location: index.php");


  //form validation: ensure that the form is correctly filled ...
  //by adding (array_push()) corresponding error unto $errors array
  if (empty($Member_ID)) { array_push($errors, "Userid is required"); }
  if (empty($Member_Name)) { array_push($errors, "First name is required"); }
  if (empty($email)) { array_push($errors, "Email is required"); }
  if (empty($password)) { array_push($errors, "Password is required"); }
  

  // first check the database to make sure 
  // a user does not already exist with the same userid and/or email
  $user_check_query = "SELECT * FROM registration WHERE userid='$userid' OR email='$email' OR mobile='$mobile' LIMIT 1";
  $result = mysqli_query($db, $user_check_query);
  $user = mysqli_fetch_assoc($result);
  
  if ($user) { // if user exists
    if ($user['userid'] === $userid) {
      array_push($errors, "Userid already exists");
    }

    if ($user['email'] === $email) {
      array_push($errors, "email already exists");
    }
	
	if ($user['mobile'] === $mobile) {
      array_push($errors, "Mobile number already exists");
    }
  } 
  

  
  
  

  // Finally, register user if there are no errors in the form
 // if (count($errors) == 0) {
  //	$password = md5($password);//encrypt the password before saving in the database

  //	$query1 = "INSERT INTO registration(userid,password,first_name,last_name,dob,user_type,email,mobile) 
  			//  VALUES('$userid', '$password', '$first_name','$last_name','$dob' ,'$user_type','$email','$mobile')";
			  
			  
			
    // form validation: ensure that the form is correctly filled ...
    // by adding (array_push()) corresponding error unto $errors array
    // if (empty($userid)) { array_push($errors, "Userid is required"); }
    // if (empty($first_name)) { array_push($errors, "First name is required"); }
   // if (empty($email)) { array_push($errors, "Email is required"); }
  //  if (empty($password)) { array_push($errors, "Password is required"); }
    
  
    // first check the database to make sure 
    // a user does not already exist with the same userid and/or email
   // $user_check_query = "SELECT * FROM registration WHERE userid='$userid' OR email='$email' OR mobile='$mobile' LIMIT 1";
   // $result = mysqli_query($db, $user_check_query);
   // $user = mysqli_fetch_assoc($result);
    
   /* if ($user) { // if user exists
      if ($user['userid'] === $userid) {
        array_push($errors, "Userid already exists");
      }
  
      if ($user['email'] === $email) {
        array_push($errors, "email already exists");
      }
    
    if ($user['mobile'] === $mobile) {
        array_push($errors, "Mobile number already exists");
      }
    } */
    
  
    
    
    
  
    // Finally, register user if there are no errors in the form
   // if (count($errors) == 0) {
    //	$password = md5($password);//encrypt the password before saving in the database
  
    //	$query1 = "INSERT INTO registration(userid,password,first_name,last_name,dob,user_type,email,mobile) 
          //  VALUES('$userid', '$password', '$first_name','$last_name','$dob' ,'$user_type','$email','$mobile')";
       
  
  
  
          //END HERE 
         
         
         //iGNORE THIS CODE....
         //....
         //...
         
         
         /* if($user_type=='client'){
            $query2 = "INSERT INTO client(client_id, userid)
            VALUES('','$userid')";
          }else if($user_type=='manager'){
            $query2 = "INSERT INTO manager(manager_id, userid) VALUES('','$userid')";
          }
          $query=$query1 . ";" . $query2 ;
  
           $db->multi_query($query);
      
      $_SESSION['userid'] = $userid;
      $_SESSION['success'] = "You are now logged in";
      header('location: homepage.php');  */
    
  
  
  
  
  
  //signup2 
  
  // LOGIN USER
  if (isset($_POST['login_user'])) {
    $email = mysqli_real_escape_string($db, $_POST['email']);
    $password = mysqli_real_escape_string($db, $_POST['password']);
  
    if (empty($email)) {
      array_push($errors, "Userid is required");
    }
    if (empty($password)) {
      array_push($errors, "Password is required");
    }
  
    if (count($errors) == 0) {
      $password = md5($password);
      $query = "SELECT user_type FROM registration WHERE email='$email' AND password='$password'";
    //$user_type = mysqli_fetch_assoc($query);
     
     $results = mysqli_query($db, $query);
     $user_type = mysqli_fetch_assoc($results);
    if ($user_type['user_type'] === 'client') {
       //array_push($errors, "Userid already exists");
     //$results = mysqli_query($db, $query);
     
      if (mysqli_num_rows($results) == 1) {
        $_SESSION['email'] = $email;
        $_SESSION['success'] = "You are now logged in";
      //  header('location:homepage-loggedin.php');
      }else {
        array_push($errors, "Wrong userid/password combination");
      }
      } else if ($user_type['user_type'] === 'manager') {
       //array_push($errors, "Userid already exists");
     //$results = mysqli_query($db, $query);
      if (mysqli_num_rows($results) == 1) {
        $_SESSION['email'] = $email;
        $_SESSION['success'] = "You are now logged in";
        // header('location:homepage-manager.php');
      }else {
        array_push($errors, "Wrong userid/password combination");
      }
      } else if ($user_type['user_type'] === 'admin') {
       //array_push($errors, "Userid already exists");
     //$results = mysqli_query($db, $query);
      if (mysqli_num_rows($results) == 1) {
        $_SESSION['email'] = $email;

        $_SESSION['success'] = "You are now logged in";
     //   header('location:homepage-admin.php');
      }else {
        array_push($errors, "Wrong userid/password combination");
      }
      }
     
      /* $results = mysqli_query($db, $query);
      if (mysqli_num_rows($results) == 1) {
        $_SESSION['email'] = $email;
        $_SESSION['success'] = "You are now logged in";
       // header('location:homepage-loggedin.php');
      }else {
        array_push($errors, "Wrong userid/password combination");
      }*/
    }
  }
  
?>
