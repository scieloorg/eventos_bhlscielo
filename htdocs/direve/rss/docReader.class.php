<?php

/* docReader -- read a file or URL as a string */
/* test */
/*
   $docUri = new docReader('http://www.someurl.com/doc.html');
   echo $docUri->getString();
*/
class docReader {
   var $string; // public string representation of file
   var $type; // private URI type: 'file','url'
   var $bignum = 1000000;
   var $isFile; //if is a file
   var $uri; //uri document
/* public constructor */
   function __construct($uri) { // returns integer
   	  $this->setUri($uri);
      $this->setType();
      $fp = fopen($this->getUri(),"rb");
      if($fp) { // get length
         if ($this->getType() == 'file') {
            $length = filesize($this->getUri());
            $this->setString(fread($fp,$length));
         } else {
            $length = $this->bignum;			
			$contents = '';
			while (!feof($fp)) {
			  $contents .= fread($fp, $length);
			}
			$this->setString($contents);
         }
         fclose($fp);
         return 1;
      } else {
         return 0;
      }
   }
/* determine if a URI is a filename or URL */
   function isFile($uri) { // returns boolean
      if (strstr($uri,'http://') == $uri || strstr($uri,'https://') == $uri) {
         return false;
      } else {
         return true;
      }
   }
/* set and get methods */
   function setUri($string) {
      $this->uri = $string;
   }
   function getUri() {
      return $this->uri;
   }
   function setString($string) {
      $this->string = $string;
   }
   function getString() {
      return $this->string;
   }
   function setType() {
      if ($this->isFile($this->uri)) {
         $this->type = 'file';
      } else {
         $this->type = 'url';
      }
   }
   function getType() {
      return $this->type;
   }
}
?>
