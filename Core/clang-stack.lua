-- quick load --
family("stack")

load("GEOSpyD")
load("clang-gfortran")
load("openmpi")
load("Baselibs")

local homedir = os.getenv("HOME")
setenv("LOCAL_REGRESSION_DATA_DIR", pathJoin(homedir, "ModelData/regression-data"))
