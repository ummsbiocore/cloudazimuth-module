$HOSTNAME = ""
params.outdir = 'results'  


if (!params.input){params.input = ""} 

if (params.input){
   Channel.fromPath(params.input, type: 'any').map{ file -> tuple(file.baseName, file) }.set{g_3_0_g_1}
} else {
	g_3_0_g_1 = Channel.empty()
}

//* autofill
if ($HOSTNAME == "default"){
    $CPU  = 5
    $MEMORY = 60
}
//* platform
//* platform
//* autofill

process CloudAzimuth {

publishDir params.outdir, mode: 'copy', saveAs: {filename -> if (filename =~ /${name}_annotated.rds$/) "cloudAzimuth/$filename"}
input:
 tuple val(name), file(input)

output:
 path "${name}_annotated.rds"  ,emit:g_1_rdsFile00 

container "quay.io/viascientific/cloud-azimuth:1.0.0"

script:
	
"""
azimuth_cloud_annotation.R ${input} ${name}_annotated.rds
"""
}


workflow {


CloudAzimuth(g_3_0_g_1)
g_1_rdsFile00 = CloudAzimuth.out.g_1_rdsFile00


}

workflow.onComplete {
println "##Pipeline execution summary##"
println "---------------------------"
println "##Completed at: $workflow.complete"
println "##Duration: ${workflow.duration}"
println "##Success: ${workflow.success ? 'OK' : 'failed' }"
println "##Exit status: ${workflow.exitStatus}"
}
