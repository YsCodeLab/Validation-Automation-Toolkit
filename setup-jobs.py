import os

#----------Configuration-----#
sample_steer="./protosteer.sh"

folder_name="Rel22_DD-MM-YY"
athena_version="22.0.32"

tasks_list=[taskA]#,  taskB, taskC}
taskA={"name": "taskA",
       "processes": ["Zprime", "ttbar"],
       "refname": "ref1", 
       "testname": "test", 
       "scope_tag1": "valid1", 
       "reco_tag1": "e8472_s3873_s3874_r13829_p5193_p5218_p5219", 
       "scope_tag2": "valid1", 
       "reco_tag2": "e8472_s3873_s3874_r13829_p5371_p5372_p5374"
	}

tasks_list=[taskA]#,  taskB, taskC}

#-----------End of Configuration --------#

subtasks_list=[ task["name"]+"_"+process  for task in tasks_list  for process in task["processes"]]

#--- Making the steering script

subtask_dir_list=[]
for task in tasks_list:
	for process in task["processes"]: 
		#----Making directory
		directory="%s/%s_%s"%(folder_name, task["name"], process)
		print("directory: %s"%(directory))
		try:
			os.system("mkdir -p %s"%(directory))
			subtask_dir_list.append(directory)
		except Exception as e:
			print("Fail to create folder %s"%directory)
			print(e)
		steer_file='%s/steer_%s_%s.sh'%(directory, task["name"], process)
		print("steer_file: ", steer_file)
		#with open(sample_steer,'r') as f:
		with open(sample_steer,'r') as f:
			with open(steer_file,'w') as f2: 
				
				f2.write("#!/bin/bash \n\n")

				f2.write("----Configurations-----\n")
				f2.write("run_date=%s \n\n"%folder_name)
				f2.write("athena_version=\"%s\"\n\n"%athena_version)
				f2.write("task_name=%s\n\n"%task["name"])
				f2.write("sample=%s\n\n"%process)
				f2.write("file1=%s \n"%task["refname"])
				f2.write("scope_tag1=%s\n"%task["scope_tag1"])
				f2.write("reco_tag1=%s\n\n"%task["reco_tag1"])

				f2.write("file2=%s\n"%task["testname"])
				f2.write("scope_tag2=%s\n"%task["scope_tag2"])
				f2.write("reco_tag2=%s\n\n"%task["reco_tag2"])
				f2.write("----End of Configurations-----\n")
	
				f2.writelines(f.readlines()[21:64])
		f2.close()
	#    os.remove(originalfile)
	#    os.rename('newfile.txt',originalfile)
