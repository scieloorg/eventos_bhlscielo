var qpoll_answer;

function qpoll_submit(thisForm) {
	if (qpoll_answer != "") {
		pos = thisForm.xml.value.indexOf("|answer=");
		
		if (pos != -1) {
			thisForm.xml.value = thisForm.xml.value.substring(0, pos);
		}

		thisForm.xml.value += "|answer=" + qpoll_answer;
	}
}

function qpoll_choose(answer) {
	qpoll_answer = "";
	qpoll_answer = answer;
}

function submit_vote() {
	poll_window = window.open("","poll_window","toolbar=no,scrollbars=yes,width=400,height=300");
	poll_window.focus();
}
