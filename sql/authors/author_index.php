<!DOCTYPE html>
<html>

<head>
    <meta charset="utf-8">
    <title>authors</title>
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
        <div id="section-id-298-" data-element-type="section">
            <div id="container-id-275-" data-element-type="container"><a id="image-id-276-"
                    data-element-type="image"><img id="element-id-277-" src="../img/-project-image-1.png"></a>
                <p id="text-id-278-" data-element-type="text">Author<br id="element-id-279-">information</p>
                <div data-element-behavior="form" id="form-id-280-" data-element-type="section">
                    <form action="../server.php" method="post" id="container-id-281-" data-element-type="container"
                        data-uid="h4mdwFGjSFX7dvcRMY8QfB8eck22"><input id="input-id-282-" data-element-type="input" name = "Author_ID"
                            required="true" placeholder="Author ID"><input id="input-id-283-" data-element-type="input" name = "Author_Name"
                            type="text" required="true" placeholder="Author Name"><input id="input-id-284-" name = "Nationality"
                            data-element-type="input" placeholder="Nationality"><input id="input-id-285-" name = "Auth_bio"
                            data-element-type="input" placeholder="Author biography"><button id="button-id-296-"
                            data-element-type="button" type="submit"><span id="element-id-297-">Submit</span></button>
                            <input type="hidden" name= "called_from" value = "author" >
                    </form>
                </div>
            </div>
        </div>
    </div>

    <script src="script.js"></script>
</body>

</html>