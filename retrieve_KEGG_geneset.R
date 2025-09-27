BiocManager::install("KEGGREST")
BiocManager::install("EnrichmentBrowser")

library("KEGGREST")
library("EnrichmentBrowser")
library(clusterProlifer)

hsadb_name <- keggList("pathway", "hsa")

## get Human EntrezID
hsa <- getGenesets(org = "hsa", db = "kegg", cache = TRUE, return.type="list")

## convert EntrezID to gene symbol
hsa_df <- lapply(hsa, function(x) bitr(x, fromType="ENTREZID", toType=c("SYMBOL"), OrgDb="org.Hs.eg.db") )
hsa_sym = lapply(hsa_df, function(x) x$SYMBOL)

writeGMT(hsa_sym, gmt.file = "~/Documents/gsea_2025/KEGG/20210106_EnrichmentBrowser_KEGG_Human_SYMBOL.gmt")

hsa_sym1 = lapply(hsa_sym, function(x) x$ENTREZID)
writeGMT(hsa_sym1, gmt.file = "~/Documents/gsea_2025/KEGG/20210106_EnrichmentBrowser_KEGG_Human_ENTREZID.gmt")

## retrieve Mouse KEGG 
mouse <- getGenesets(org = "mmu", db = "kegg", cache = TRUE, return.type="list")
mouse_sym <- lapply(mouse, function(x) bitr(x, fromType="ENTREZID", toType=c("SYMBOL"), OrgDb="org.Mm.eg.db") )
mouse_sym1 = lapply(mouse_sym, function(x) x$SYMBOL)

writeGMT(mouse_sym1, gmt.file = "~/Documents/gsea_2025/KEGG/20210106_EnrichmentBrowser_KEGG_Mouse_SYMBOL.gmt")
writeGMT(mouse, gmt.file = "~/Documents/gsea_2025/KEGG/20210106_EnrichmentBrowser_KEGG_Human_ENTREZID.gmt")
