<!DOCTYPE html>
<html>

<head>
    <meta charset="utf-8">
    <title>members</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link rel="preconnect" href="https://fonts.gstatic.com" />
    <link rel="preconnect" href="https://firebasestorage.googleapis.com" />
    <link
        href="https://fonts.googleapis.com/css2?family=Bodoni+Moda:ital,wght@0,400;0,500;0,600;0,700;0,800;0,900;1,400;1,500;1,600;1,700;1,800;1,900&display=swap"
        rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@100;200;300;400;500;600;700;800;900&display=swap"
        rel="stylesheet">
    <link href="../css/aspect-elements.css" rel="stylesheet" />
    <link href="css/aspect-style.css" rel="stylesheet" />
</head>

<body id="root-container" style="margin: 0;" onload="initAspectJS()">



    <div id="content-container">
        <div id="section-id-138-" data-element-type="section">
            <div id="container-id-128-" data-element-type="container"><a id="image-id-136-"
                    data-element-type="image"><img id="element-id-137-" src="../img/-project-image-1.png"></a>
                <p id="text-id-226-" data-element-type="text">Member<br>information</p>
                <div data-element-behavior="form" id="form-id-144-" data-element-type="section">
                    <form action="../server.php" method="post" id="container-id-139-" data-element-type="container">
                        <input id="input-id-140-" data-element-type="input" name="Member_ID"
                            required="true" placeholder="Member ID"><input id="input-id-141-" data-element-type="input" name="Member_Name"
                            type="text" required="true" placeholder="Member Name"><input id="input-id-154-" name="F_Name"
                            data-element-type="input" placeholder="Father Name"><input id="input-id-155-" name="M_Name"
                            data-element-type="input" placeholder="Mother Name"><input id="input-id-156-" name="NID"
                            data-element-type="input" placeholder="NID"><input id="input-id-153-" name="contact_info"
                            data-element-type="input" placeholder="contact"><input id="input-id-152-" name="membership_status"
                            data-element-type="input" placeholder="membership status"><input id="input-id-151-" name="Reg_date"
                            data-element-type="input" placeholder="reg_date"><input id="input-id-150-" name="Pres_add_appt_no"
                            data-element-type="input" placeholder="present address appt no"><input id="input-id-149-" name="Pres_add_street"
                            data-element-type="input" placeholder="present addresss street"><input id="input-id-148-" name="Pres_add_city"
                            data-element-type="input" placeholder="present address city"><input id="input-id-147-" name="Per_add_appt_no"
                            data-element-type="input" placeholder="permanent address appt no"><input id="input-id-146-" name="Per_add_street"
                            data-element-type="input" placeholder="permanent address street"><input id="input-id-145-" name="Per_add_city"
                            data-element-type="input" placeholder="permanent address city"><button id="button-id-142-"
                            data-element-type="button" type="submit"><span id="element-id-143-">Submit</span></button>
                
                            <input type="hidden" name= "called_from" value = "member" >
                    </form>
                </div>
            </div>
        </div>
    </div>

    <script src="script.js"></script>
</body>

</html>