<?
include ('mkdir.inc');

function copy_ISIS_files ($src,$dest) {
	$ISIS_FILE_EXTENSION['MST']='.mst';
	$ISIS_FILE_EXTENSION['XRF']='.xrf';
	$ISIS_FILE_EXTENSION['IFP']='.ifp';
	$ISIS_FILE_EXTENSION['CNT']='.cnt';
	$ISIS_FILE_EXTENSION['N01']='.n01';
	$ISIS_FILE_EXTENSION['N02']='.n02';
	$ISIS_FILE_EXTENSION['L01']='.l01';
	$ISIS_FILE_EXTENSION['L02']='.l02';
	$ISIS_FILE_EXTENSION['FST']='.fst';

	$dirDest = dirname($dest);
	if (!is_dir($dirDest)) {
		createDirStructure($dirDest, '', $s_err_msg, $i_err_code, 0777);
		chmod ($dirDest, 0777);
	}

	$r = 'COPY_ERROR';
	if (is_dir($dirDest)) {
		reset ($ISIS_FILE_EXTENSION);	
		foreach ($ISIS_FILE_EXTENSION as $ext) {

			if (file_exists ($src.$ext)) {
				$r = 'SUCCESS';
				copy ($src.$ext,$dest.$ext);
			}
		}
	} else {
		$r = 'DIR_CREATION_ERROR';
	}
	return $r;
}

?>
