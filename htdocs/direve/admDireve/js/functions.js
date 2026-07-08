function concat2values(source, plus) {	
	
var	mySubString = 'expr=';
var	position = source.value.lastIndexOf(mySubString);
var	result = source.value.substring(0, position);
	
	if (result) {
	
		source.value = result;
	}
	
	source.value = source.value + plus.name + '=' + plus.value;
}

function close_up(){
	//self.close();
	window.location.href = "admDireve";
}

function submit_data () {
/*	var el = document.census.elements;
	for ( var i = 0; i < el.length; i++ ) {
		ChangeEntity(el[i]);
		url = url + el[i].name + "=" + el[i].value + "&";
	}
alert(url);	
*/
	var w = window.open ( "", "submitdatawindow", "width=420,height=300,scrollbars=yes");
	
	return true;
}


function concatFormValues (source, form) {
	for ( var i = 0; i < form.elements.length; i++ )
		if ( form.elements[i] != source && form.elements[i].type != 'submit' && form.elements[i].name != 'xsl' ) {
			concat2values ( source, form.elements[i] );
			source.value = source.value + '|';
		}
}

	function printDate(obj) {
			var a = (obj[0].options[obj[0].selectedIndex].value);
			var b = (obj[1].options[obj[1].selectedIndex].value);
			var c = (obj[2].options[obj[2].selectedIndex].value);
			var d = (a + b + c);

	return d;
	} 
	
	function validateForm (ini_date,final_date,form_obj) {
		var ini =	(printDate(ini_date));
		var fim =	(printDate(final_date));
		var confirmText =  document.formMessages.confirmText.value ;
		if (ini > fim) {
			alert(document.formMessages.invalidLastDate.value);
			ini_date[0].focus();
			return false;
		} else {
			if(!IsFormComplete(form_obj)){
				return false;
		  	} else {
		   		if (confirm(confirmText)) {
					submit_data ();
					return true;
		   		} else {
					return false;
	   			}
			}
		}
  	}
	
	function verifyLastDate(initial_date, last_date) {
   if (initial_date.value > last_date.value && last_date.value != '') {
	alert (document.formMessages.invalidLastDate.value);  
        initial_date.focus();
        initial_date.select();
   } else {
	return true;
   }   
}
	
	function ChangeEntity (label) {
	mysearch = "&";
	myreplace = "&";
	label.value = label.value.replace(mysearch, myreplace);
}
	function IsFormComplete(form_obj)
	{
		var x       = 0;
		var FormOk  = true;

		while ((x < form_obj.elements.length) && (FormOk))
		{
		  if (form_obj.elements[x].title != "" ){
			 if (
				(
				    (form_obj.elements[x].value == '') 
			        ) && 
			          (form_obj.elements[x].id != '1')
        		     )
		     	{

		          alert(document.formMessages.missingField.value +form_obj.elements[x].title +'.');
		          form_obj.elements[x].focus();
		          form_obj.elements[x].value = '';
		          FormOk = false; 
			}
		  }
	          x ++;
	        }

                return FormOk;
          }
	
function myRegExpr(obj, regexpr) {
  result = obj.value.match(regexpr);

  if (result == null) {
    return false;
  } else {
    return true;
  }
}

function validateOnlyString (obj) {
   
	var startHelpText = document.formMessages.startHelpText.value;
	var endHelpText =  document.formMessages.endHelpText.value;
	var fieldText =  document.formMessages.fieldText.value;
	var invalidText =  document.formMessages.invalidText.value;
   if (obj.value != '') {
    alert (fieldText + obj.title + invalidText + startHelpText + endHelpText);
     obj.focus();
     obj.select();
   }
}
	
	
function Data (Anos) { 
	var invalidText =  document.formMessages.invalidText.value;
	var	result_year = Anos.value.substring(0, 4);
	var	result_month = Anos.value.substring(4, 6);
	var	result_day = Anos.value.substring(6, 8);
	var result_date = Anos.value.length;
	var error = false;
    var regexpr = "[0-9]";

	if (Anos.value.length != 8 && Anos.value.length != 0 ) {
        Anos.focus();
        Anos.select();
	    alert (Anos.value + invalidText);  
	} else {
	
		if (myRegExpr(Anos,regexpr) || Anos.value.length == 0) {
			var myDate = new Date();	
			if  (result_year < myDate.getYear() && result_year.length != 0) {
		            Anos.focus();
		            Anos.select();
			    alert (result_year + invalidText);  
			    error = true;
			}
			
			if  (result_month > 12) {
		            Anos.focus();
		            Anos.select();
			    alert (result_month + invalidText);  
			    error = true;
			}
			if  (result_day > 31) {
		            Anos.focus();
		            Anos.select();
			    alert (result_day + invalidText);  
			    error = true;
			}
			
			
			if (result_month == 2 && !error) {
				if (result_day == 29) {
				  if (result_year % 100 == 0 && result_year % 4 != 0) {
					error = true;
				  } else {
					if (result_year % 100 != 0 && result_year % 4 != 0) {
					   error = true;
					}	
				  }	
				} else {
					if (result_day > 29) {
						error = true;	
					}	
				}
				if (error) {
				        Anos.focus();
		            		Anos.select();
			    		alert (result_day + invalidText);  
		
				}	
			}
		} else {
			Anos.focus();
	        Anos.select();
		    alert (Anos.value + invalidText);
		}
	}
}			


function completeUrl(url) {

	var http = url.value.substring(0,7);
	if (http != 'http://' && http != ""){
		url.value = 'http://' + url.value;	
	}
}
