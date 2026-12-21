-- quick load --
family("stack")

load("GEOSpyD")
load("lfortran")
-- load("openmpi")
load("mpich")
load("Baselibs")

local homedir = os.getenv("HOME")
setenv("LOCAL_REGRESSION_DATA_DIR", pathJoin(homedir, "ModelData/regression-data"))
