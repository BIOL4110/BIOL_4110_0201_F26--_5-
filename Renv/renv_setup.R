library(renv)

#initialize renv 
renv::init()

#restore packages from lockfile
renv::restore()

#save package versions
renv::snapshot()

#check status
renv::status()
