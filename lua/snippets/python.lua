local ls = require("luasnip")
local s = ls.snippet
local t = ls.text_node

return {
    -- NumPy
    s("inumpy", t("import numpy as np")),

    -- xarray
    s("ixr", t("import xarray as xr")),

    -- Matplotlib
    s("iplt", t("import matplotlib.pyplot as plt")),
    s("impc", t("import matplotlib.colors as mcolors")),

    -- Cartopy
    s("iccrs", t("import cartopy.crs as ccrs")),
    s("icfeature", t("import cartopy.feature as cfeature")),

    -- MetPy
    s("imetpy", t("import metpy.calc as mpcalc")),
    s("iunits", t("from metpy.units import units")),

    -- pandas
    s("ipandas", t("import pandas as pd")),

    -- Standard library
    s("ipath", t("from pathlib import Path")),
    s("isys", t("import sys")),
    s("ios", t("import os")),
}
