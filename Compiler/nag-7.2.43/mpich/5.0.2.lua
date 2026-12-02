--[[

NOTE: The --with-device=ch3:nemesis below is from an examination from
@tclune, see:

https://github.com/GEOS-ESM/MAPL/issues/5558#issuecomment-7088342033

---

This was built using:

wget https://www.mpich.org/static/downloads/5.0.2/mpich-5.0.2.tar.gz
tar -xf mpich-5.0.2.tar.gz
cd mpich-5.0.2

ml nag/7.2.43

mkdir build-nag-7.2.43 && cd build-nag-7.2.43

../configure \
  CC=clang CXX=clang++ FC=nagfor \
  MPICHLIB_FFLAGS='-mismatch -fpp' MPICHLIB_FCFLAGS='-mismatch -fpp' --enable-f08 \
  --with-device=ch3:nemesis \
  --prefix=$HOME/installed/Compiler/nag-7.2.43/mpich/5.0.2 |& tee configure.nag-7.2.43.log

mv config.log config.nag-7.2.43.log
make -j6 |& tee make.nag-7.2.43.log
make install |& tee makeinstall.nag-7.2.43.log
make check |& tee makecheck.nag-7.2.43.log

--]]

family("MPI")
prereq("nag/7.2.43")

local compilername = "nag-7.2.43"

local version = "5.0.2"
local compiler = pathJoin("Compiler",compilername)
local homedir = os.getenv("HOME")
local installdir = pathJoin(homedir,"installed")
local pkgdir = pathJoin(installdir,compiler,"mpich",version)

-- Setup Modulepath for packages built by this MPI stack
local mroot = os.getenv("MODULEPATH_ROOT")
local mdir = pathJoin(mroot,"MPI/nag-7.2.43",("mpich-"..version))
prepend_path("MODULEPATH", mdir)

setenv("MPICH",pkgdir)
setenv("MPIHOME",pkgdir)
setenv("MPI_HOME",pkgdir)

prepend_path("PATH",pathJoin(pkgdir,"bin"))
prepend_path("LD_LIBRARY_PATH",pathJoin(pkgdir,"lib"))
prepend_path("DYLD_LIBRARY_PATH",pathJoin(pkgdir,"lib"))
prepend_path("LIBRARY_PATH",pathJoin(pkgdir,"lib"))
prepend_path("INCLUDE",pathJoin(pkgdir,"include"))
prepend_path("MANPATH",pathJoin(pkgdir,"share/man"))

-- Use libfabric's sockets provider at runtime.  The tcp provider can abort
-- during MPI_Finalize on macOS (fabricclose reports the selected NIC busy).
-- NOTE: This shouldn't be needed with ch3:nemesis (but maybe with ch4:ofi?)
-- setenv("FI_PROVIDER","sockets")
