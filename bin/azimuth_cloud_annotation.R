#!/usr/bin/env Rscript

library(Seurat)
library(AzimuthAPI)

options(future.globals.maxSize= 850*1024^2)

args = commandArgs(trailingOnly=TRUE)

data = readRDS(args[1])
data <- CloudAzimuth(data)
saveRDS(data, file=args[2])