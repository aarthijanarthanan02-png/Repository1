<%@ Page Language="C#" AutoEventWireup="true" CodeFile="HomePage.aspx.cs" Inherits="HomePage" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
   <title>Lost & Found</title> 
    <link href="css/HomePage.css" rel="stylesheet" type="text/css" />
    <link href="css/StyleSheet2.css" rel="stylesheet" type="text/css" />
    <link href="css/social.css" rel="stylesheet" type="text/css" />
   <!-- Owl Carousel CSS -->
  
   <style>
        /* Reset some default styles */
        body, h1, h2, h3, p {
            margin: 0;
            padding: 0;
            background-color: #E9EDE4;
            font-family: Arial, sans-serif;#FFFDD0
        }

        /* Header styles */
        .header {
          /*  background-color:#2E5A88;*/
          background-color:#A1A29F;
            color: #fff;
            padding: 10px 0;
        }

        .logo_container {
            display: flex;
            align-items: center;
        }

        .logo img {
            max-width: 100%;
            height: 74px;
           width: 85px;
       }

       .main_menu {
            margin-top: 20px;
        }

        .main_menu_list {
            list-style: none;
            display: flex;
        }

        .main_menu_list li {
            margin-right: 20px;
        }

        .main_menu_list a {
            text-decoration: none;
            color: #fff;
            font-weight: bold;
        }
        .main_menu_list a:hover {
    font-size: 22px;
    /* Set link text color on hover */
    color: #ffcc00;
     }

        /* Slider styles */
        .home_slider {
            position: relative;
            overflow: hidden;
            height: 500px; /* Set your preferred height */
        }

.owl-item {
    position: relative;
}

.slider_background {
    position: relative;
    height: 100%;
}
.slider_background img {
    width: 100%;
    height: 100%;
    object-fit: cover; /* Cover the entire container with the image */
}

.home_slider_content {
    position: absolute;
    top: 20%;
    left: 50%;
    transform: translate(-50%, -50%);
    text-align: center;
    width: 100%;
}

.home_slider_content h1 {
    background-color: transparent; /* Set the background of h1 to transparent */
    color:Black; /* Set the text color */
    margin-bottom: 10px; /* Add some spacing below the h1 if needed */
}

.link_button {
    display: inline-block;
    background-color: #161616;
    color: #fff;
    padding: 10px 20px;
    text-decoration: none;
    border-radius: 5px;
    transition: background-color 0.3s ease;
}

.link_button:hover {
    background-color: #161616;
}  

        .home_slider_text {
            font-size: 1.2em;
            margin-bottom: 20px;
        }

        .home_slider_button a {
            padding: 10px 20px;
            background-color: Gray;
            color: #333;
            text-decoration: none;
            font-weight: bold;
        }
         .home_slider_button a:hover {
    font-size: 22px;
    /* Set link text color on hover */
    color: #ffcc00;
     }

        /* Intro styles */
        .intro {
            padding: 50px 0;
        }

        .intro_image img {
             
            height: 114px;
            width: 111px;
        }

        .intro_content {
            text-align: center;
        }

        .intro_title {
            font-size: 2em;
            margin-top: 20px;
            margin-bottom: 10px;
        }

        .intro_text {
            font-size: 1.1em;
            margin-bottom: 30px;
        }

        .intro_button a {
            padding: 10px 20px;
            background-color: #333;
            color: #fff;
            text-decoration: none;
            font-weight: bold;
        }

        /* Services styles */
        .services {
            padding: 50px 0;
        }

        .services_slider {
            display: flex;
            justify-content: center;
        }

        .services_item {
            text-align: center;
            padding: 20px;
            background-color: #f0f0f0;
            margin: 0 10px;
        }

        .services_icon img {
            max-width: 100%;
            height: auto;
            margin-bottom: 10px;
        }

        .services_title {
            font-size: 1.5em;
            margin-bottom: 10px;
        }

        .services_text {
            font-size: 1em;
            margin-bottom: 20px;
        }

        .services_link a {
            padding: 10px 20px;
            background-color: #333;
            color: #fff;
            text-decoration: none;
            font-weight: bold;
        }

        /* Footer styles */
        .footer {
            background-color: #333;
            color: #fff;
            padding: 50px 0;
        }

        .footer_links ul {
            list-style: none;
            padding: 0;
        }

        .footer_links li {
            margin-bottom: 10px;
        }

        .footer_links a {
            text-decoration: none;
            color: #fff;
        }

        .footer_social ul {
            list-style: none;
            padding: 0;
            display: flex;
        }

        .footer_social li {
            margin-right: 10px;
        }

        .footer_social a {
            text-decoration: none;
            color: #fff;
        }
        
        .footer_about_text {
    font-size: 14px;
    color: #fff; /* Set your desired text color */
    line-height: 1.5; /* Adjust line height for better readability */
    margin-bottom: 15px; /* Add some space below the paragraph if needed */
}


ul {
        list-style: none;
        padding: 0;
        text-align: right;
    }

    li {
        display: inline;
        margin-left: 10px; /* Adjust the spacing between items if needed */
    }
    
     li a {
            text-decoration: none;
            color: #fff;
            font-weight: bold;
        }
     li a:hover {
    font-size: 22px;
    /* Set link text color on hover */
    color: #ffcc00;
     }
    
    

        /* Add any additional styles as needed */
    </style>
</head>
<body>
 <!-- Header -->
    <header class="header">
        <div class="container">
            <div class="logo_container">
                <div class="logo">
                    <a href="Home.aspx">
                     <div class="logo_img" style="color: #fff; font-size: xx-large"><img src="home/1logo.png" />
                     <span style="color: #0000; font-size: xx-large;">
                      <strong><em style="font-size: 60px; color: #000000;">Lost & Found </em>
                         </strong> 
                         </span><br /><span style="font-size: medium"> <em>By Aarthi</em></span>
                        </div>
                       
                    </a>
                </div>
            </div>
         <div class="main_menu">
    <ul class="main_menu_list">
       <li><a href="Admin.aspx">Admin</a></li>
         <li><a href="itemsreportlostfound.aspx">Lost|Found</a></li> 
         <li><a href="ItemListinorSearc.aspx">Filter Items</a></li>
     <li><a href="ZpicINdatalist.aspx">Claims</a></li> 
      <li><a href="ZCONTACTTRY.aspx"> Contact</a></li>
       <li><a href="ViewAllComplaints.aspx">Report to Admin</a> </li>
        <li><a href="Aboutus.aspx">Aboutus</a></li>
      <!-- <li><a href="Contact.aspx">Contact</a></li> -->
        
        
       <li><a href="Feedback.aspx">Feedback</a></li>
      <!-- <li><a href="help.aspx">help </a></li>-->
        
    </ul>
   <ul>
    <li><a href="Register.aspx">Register</a> | </li>
    <li><a href="TrsptLog.aspx">Logout</a></li>
</ul> 
</div>

        </div>
    </header>
 <!-- Home Slider -->
   <div class="home_slider">
    <!-- Slider Item 1 -->
    <div class="owl-item">
    
        <div class="slider_background" >
            <!-- Home Slider <img src="home/pexels-marek-levak-2265488.jpg" /> -->
            <img src="home/a1.png" />
            <div class="home_slider_content text-center">
                <h1>Lost and Found</h1>
                <div class="home_slider_text">India’s First Lost & Found Website</div>
                <div class="link_button home_slider_button"><a href="itemsreportlostfound.aspx">Go to Lost Page</a></div><br />
            </div>
        </div>
       
    </div>
        <!-- Slider Item 2 -->
       
        <!-- Add more slider items as needed -->
    </div>

 <!-- Intro -->
    <div class="intro" style="background-color:#FAF9F6">
        <div class="container">
            <div class="row">
                <div class="col-lg-6">
                    <div class="intro_image text-lg-right text-center">
                        &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                      <center><img src="home/0JEKUKZDwD5X.gif" /></center>   &nbsp; </div>
                </div>
                <div class="col-lg-6">
                    <div class="intro_content">
                        <div class="intro_title_container">
                            <div class="intro_subtitle" >Take a look at our</div>
                            <h1 class="intro_title" style="background-color:##FAF9F6">Our Vision</h1>
                        </div>
                        <div class="intro_text" >
                            <p style="background-color:##FAF9F6">Our aim is to provide a most convenient and unique platform for sharing the information of lost and found valuables on the website...</p>
                        </div>
                        <div class="link_button intro_button"><a href="HomePage/OVReadMore.aspx">Read More</a></div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Services -->
    <div class="services">
        <div class="container">
            <div class="row">
                <div class="col">
                    <div class="services_slider_container">
                        <div class="services_slider">
                            <!-- Services Item 1 -->
                            <div class="owl-item">
                                <div class="services_item d-flex flex-column align-items-center justify-content-center">
                                    <div class="services_item_bg"></div>
                                    <div class="services_icon"><img class="svg" src="home/pro.gif" alt=""></div>
                                    <div class="services_title">PRODUCTIVE</div>
                                    <p class="services_text">Avoid any productivity loss caused by losing your items. Save the time you would have lost in updating your lost contacts from your cell phone, replacing your keys, or having to replace everything in your wallet.</p>
                                    <div class="services_link"><a href="#">Read More</a></div>
                                </div>
                            </div>

                            <!-- Services Item 2 -->
                            <div class="owl-item">
                                <div class="services_item d-flex flex-column align-items-center justify-content-center">
                                    <div class="services_item_bg"></div>
                                    <div class="services_icon"><img class="svg" src="home/mon.gif" alt=""></div>
                                    <div class="services_title">AFFORDABLE</div>
                                    <p class="services_text">Just one recovery of a lost item will pay for the entire service and more. A small investment goes a long way in protecting your valuable items.</p>
                                    <div class="services_link"><a href="#">Read More</a></div>
                                </div>
                            </div>

                            <!-- Services Item 3 -->
                            <div class="owl-item">
                                <div class="services_item d-flex flex-column align-items-center justify-content-center">
                                    <div class="services_item_bg"></div>
                                    <div class="services_icon"><img class="svg" src="home/WORLDWIDE%20PROTECTION.gif" 
                                            alt=""></div>
                                    <div class="services_title">WORLDWIDE PROTECTION</div>
                                    <p class="services_text">This is the World’s largest lost and found company which services the entire globe. You can live in Montreal, lose something at the O'Hare airport in Chicago and have ReturnMe ship back your found item to your hotel in Paris.</p>
                                    <div class="services_link"><a href="#">Read More</a></div>
                                </div>
                            </div>

                            <!-- Services Item 4 -->
                            <div class="owl-item">
                                <div class="services_item d-flex flex-column align-items-center justify-content-center">
                                    <div class="services_item_bg"></div>
                                    <div class="services_icon"><img class="svg" src="home/LIFETIME%20REGISTRATION.gif" 
                                            alt=""></div>
                                    <div class="services_title">LIFETIME REGISTRATION</div>
                                    <p class="services_text">When you use our security tags to protect your items, they are protected for the life of the item. If your tag breaks or fades or if you get a new item to protect we will replace your old tag with a new one at no charge.</p>
                                    <div class="services_link"><a href="#">Read More</a></div>
                                </div>
                            </div>

                            <!-- Services Item 5 -->
                            <div class="owl-item">
                                <div class="services_item d-flex flex-column align-items-center justify-content-center">
                                    <div class="services_item_bg"></div>
                                    <div class="services_icon"><img class="svg" src="home/PROTECTS%20YOUR%20INVESTMENT.gif" alt=""></div>
                                    <div class="services_title">PROTECTS YOUR INVESTMENT</div>
                                    <p class="services_text">Our security tags drastically reduce the risk of permanently losing your valuable items and therefore having to replace your lost items.</p>
                                    <div class="services_link"><a href="#">Read More</a></div>
                                </div>
                            </div>
                        </div>

                        <!-- Navigation Arrows -->
                        <div class="services_nav services_prev d-flex flex-column align-items-center justify-content-center">
                            <img src="home/lft.png" />   
                        </div>
                        <div class="services_nav services_next d-flex flex-column align-items-center justify-content-center">
                            <img src="home/right.png" />
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

     <!-- MAP -->
     <div>
     
     <iframe src="https://www.google.com/maps/embed?pb=!1m14!1m12!1m3!1d1408984.911991203!2d78.1300151386762!3d12.725960961659297!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!5e0!3m2!1sen!2sin!4v1707225378237!5m2!1sen!2sin" width="100%" height="450" style="border:0;" allowfullscreen="" loading="lazy" referrerpolicy="no-referrer-when-downgrade"></iframe>

     </div>

   <!-- Footer -->
   <!-- <footer class="footer" style="background-color: #2E5A88; color: #ffffff;">   -->
   <footer class="footer" style="background-color:#A1A29F; color: #ffffff;">
    <div class="container">
        <!-- First Row -->
        <div class="row">
            <!-- Footer Column 1 -->
            <div class="col-lg-3 footer_col">
                <div class="footer_about">
                    <!-- Logo -->
                    <div class="logo_container footer_logo">
                        <div class="logo">
                            <a href="Home.aspx">
                              <div class="logo_img">  <img src="home/1logo.png" /> </a>  
                                 <div class="logo_line_1"> <span style="color: #FFFFFF">Lost & Found</span></a></div>  
                                <div class="logo_line_2" style="color: #FFFFFF">By Aarthi</div>
                             </a>   </div>
                           
                        </div>
                    </div>
                    <!-- About Text -->
                    <p class="footer_about_text">This provides you recovery tags to help identify and protect all types of portable items ranging from cell phones to laptops, keys to luggage, and even pets, such as cats and dogs.</p>
                </div>
            </div>

            <!-- Footer Column 2 -->
            <div class="col-lg-3 footer_col">
                <div class="footer_links">
                    <!-- Useful Links -->
                    <div class="footer_title">Useful Links</div>
                     <ul class="main_menu_list">

                     <li><a href="FOOTER/News.aspx">News</a> </li> 
                       <!--<li><a href="FOOTER/FAQs.aspx">FAQ</a> </li> 
                      <li><a href="FOOTER/about.aspx">About</a></li>  -->
                       <li><a href="gridreportlostfound.aspx">List</a></li>  <li><a href="ItemListinorSearc.aspx">Search</a></li>
                        <li><a href="FOOTER/terms.aspx">Terms</a></li> 
                        <li><a href="FOOTER/privacy.aspx">Privacy</a></li> 
                        <li><a href="Aboutus.aspx">Aboutus</a></li>
                           <!--<li><a href="Contact.aspx">Contact</a></li> -->
                           <li><a href="ZCONTACTTRY.aspx"> Contact</a></li>
                            <li><a href="Gfeed.aspx">View Users Feedback</a></li>
                          <li><a href="help.aspx">help </a></li>
                          <li><a href="Feedback.aspx">Feedback</a></li>
                          <li><a href="map.aspx">map</a></li>
                            <li><a href="ZpicINdatalist.aspx">Items</a></li> 

                        
                         
                    </ul>
                </div>
            </div>

            <!-- Footer Column 3 -->
            <div class="col-lg-6 footer_col">
                <div class="footer_newsletter">
                    <!-- Newsletter Text -->
                    <div class="footer_title" style="font-size: small">Recovery tags have been designed to fit virtually any valuables such as keys, luggage, cell phones, wallets, laptops, sports equipment, and even cats & dogs! With an over 80% recovery rate, customers and businesses from around the world trust ReturnMe because our solutions are secure, convenient, confidential, and rewarding.</div>
                    <!-- Additional Text -->
                    <div class="footer_newsletter_text">With over an 80% recovery rate, your recovery tags help identify and protect all types of portable items ranging from cell phones to laptops, keys to luggage, and even cats & dogs.</div>
                    <!-- Social Icons -->
                   <div class="footer_social">
    <ul>
        <li><a href="https://plus.google.com/" target="_blank"><i class="fa fa-google-plus" aria-hidden="true"></i></a></li>
        <li><a href="https://www.pinterest.com/" target="_blank"><i class="fa fa-pinterest" aria-hidden="true"></i></a></li>
        <li><a href="https://www.reddit.com/" target="_blank"><i class="fa fa-reddit-alien" aria-hidden="true"></i></a></li>
        <li><a href="https://twitter.com/" target="_blank"><i class="fa fa-twitter" aria-hidden="true"></i></a></li>
    </ul>
</div>

                </div>
            </div>
        </div>

        <!-- Second Row -->
        <div class="row">
            <!-- Copyright Column -->
            <div class="col-md-4 order-md-1 order-2">
                <div class="copyright_content d-flex flex-row align-items-center justify-content-start">
                    <!-- Copyright Text -->
                    <div class="cr">
                        <!-- Link back to Colorlib can't be removed. Template is licensed under CC BY 3.0. -->
                        Copyright &copy; All rights reserved | This template is made with <i class="fa fa-heart-o" aria-hidden="true"></i> by <a href="" target="_blank">Aarthi</a>
                        <!-- Link back to Colorlib can't be removed. Template is licensed under CC BY 3.0. -->
                    </div>
                </div>
            </div>
        </div>
    
</footer>


</body>
</html>









