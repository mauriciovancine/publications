library(pdftools)

# Diretório com os PDFs
dir_pdf <- "/home/mude/github/mauriciovancine/publications/"

# Diretório de saída
dir_out <- file.path(dir_pdf, "first-pages")

# Listar PDFs
files <- list.files(
    dir_pdf,
    pattern = "\\.pdf$",
    full.names = TRUE,
    ignore.case = TRUE)
files

# Extrair primeira página
for (f in files) {
    
    output <- file.path(
        dir_out,
        basename(f)
    )
    
    pdf_subset(
        input = f,
        pages = 1,
        output = output
    )
    
    message("Processado: ", basename(f))
}