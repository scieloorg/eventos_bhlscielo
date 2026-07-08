	function showSelection ( currSelect, textOption, textValue )
	{
		currIndex = currSelect.selectedIndex;
		if ( currIndex >= 0 )
		{
			textOption.value = currSelect.options[currIndex].text;
			textValue.value = currSelect.options[currIndex].value;
		}
		return;
	}

	function changeSelection ( currSelect, textOption, textValue )
	{
		currIndex = currSelect.selectedIndex;
		if ( currIndex >= 0 )
		{
			currSelect.options[currIndex].text = textOption.value;
			currSelect.options[currIndex].value = textValue.value;
		}
		return;
	}

	function addSelection ( currSelect, textOption, textValue )
	{
		addIndex = currSelect.length;
		currSelect.options[addIndex] = new Option(textOption.value,textValue.value);
		currSelect.selectedIndex = addIndex;
		return;
	}

	function deleteSelection0 ( currSelect, textOption, textValue )
	{
		currIndex = currSelect.selectedIndex;
		if ( currIndex < 0 )
		{
			alert(msgSelectToDelete);
		}
		else
		{
			currLength = currSelect.length - 1;
			for (i = currIndex; i < currLength; i++)
			{
				currSelect.options[i].value = currSelect.options[i+1].value;
				currSelect.options[i].text = currSelect.options[i+1].text;
			}
			currSelect.length = currLength;
			if ( currIndex >= currLength )
			{
				currIndex = currLength-1;
			}
			currSelect.selectedIndex = currIndex;
		}
		return;
	}

	function deleteSelection ( currSelect, textOption, textValue )
	{
		deleteSelection0(currSelect,textOption,textValue);
		showSelection(currSelect,textOption,textValue);
		return;
	}

	function moveTo ( currSelect, offsetIndex )
	{
		currIndex = currSelect.selectedIndex;
		if ( currIndex < 0 )
		{
			alert(msgSelectToMove);
		}
		else
		{
			toIndex = currIndex + offsetIndex;
			if ( toIndex > -1 )
			{
				if ( currSelect.length > toIndex )
				{
					optionValue = currSelect.options[toIndex].value;
					optionText = currSelect.options[toIndex].text;
					currSelect.options[toIndex].value = currSelect.options[currIndex].value;
					currSelect.options[toIndex].text = currSelect.options[currIndex].text;
					currSelect.options[currIndex].value = optionValue;
					currSelect.options[currIndex].text = optionText;
					currSelect.selectedIndex = toIndex;
				}
			}
		}
		return;
	}

	function genSelect ( currList, newSelect )
	{
		currListLength = currList.length;
	
		newSelect.value = "\n";
		for (i = 0; i < currListLength; i++)
		{
			newSelect.value += "   <post-option>\n";
			newSelect.value += "      <post-value>" + currList.options[i].value + "</post-value>\n";
			newSelect.value += "      <post-text>" + currList.options[i].text + "</post-text>\n"
			newSelect.value += "   </post-option>\n";
		}

		currList.form.submit();

		return;
	}

