		function callMetaIAH()
		{
		
			if (search.source[4].status)
			{
				search.form.value = "simple";	
			}
		
			else if(search.source[1].status)
			{
				search.source1.name = "Brasil";
				search.source2.name = "América Latina e Caribe";	
			}

			else
			{		
	
				search.form.value = "advanced";
				for(i = 0; i < search.source.length; i++)
				{
				    if (search.source[i].checked)
					{
						search.source1.name = search.source[i].value;				
						break;
					}	
				}			
			}
		
			search.submit();
		}