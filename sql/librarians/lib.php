<!DOCTYPE html>
<html>

<head>
    <meta charset="utf-8">
    <title>librarians</title>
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
        <div id="section-id-322-" data-element-type="section">
            <div id="container-id-299-" data-element-type="container"><a id="image-id-300-"
                    data-element-type="image"><img id="element-id-301-" src="../img/-project-image-1.png"></a>
                <p id="text-id-302-" data-element-type="text">Librarians<br id="element-id-303-">information</p>
                <div data-element-behavior="form" id="form-id-304-" data-element-type="section">
                    <form action="../server.php" method="post" id="container-id-305-" data-element-type="container"
                        data-uid="h4mdwFGjSFX7dvcRMY8QfB8eck22"><input id="input-id-306-" data-element-type="input" name ="Library_ID"
                            required="true" placeholder="Library_ID"><input id="input-id-307-" name ="Librarian_Name"
                            data-element-type="input" type="text" placeholder="Librarian Name"><input id="input-id-308-" name ="contact"
                            data-element-type="input" placeholder="contact info"><input id="input-id-309-" name ="job_role"
                            data-element-type="input" placeholder="job role"><input id="input-id-310-" name ="salary"
                            data-element-type="input" placeholder="salary"><input id="input-id-311-" name ="work_hour"
                            data-element-type="input" placeholder="work hour"><input id="input-id-312-" name ="branch_ID"
                            data-element-type="input" placeholder="branch ID"><button id="button-id-320-" 
                            data-element-type="button" type="submit"><span id="element-id-321-">Submit</span></button>
                            <input type="hidden" name= "called_from" value = "lib" >
                    </form>
                </div>
            </div>
        </div>
    </div>

    <script src="script.js"></script>
</body>

</html>