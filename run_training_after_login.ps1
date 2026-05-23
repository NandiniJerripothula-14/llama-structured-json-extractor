$ErrorActionPreference = 'Stop'

Write-Host "Checking Hugging Face login..."
$whoami = hf auth whoami 2>$null
if (
  $LASTEXITCODE -ne 0 -or
  [string]::IsNullOrWhiteSpace($whoami) -or
  ($whoami -match 'Not logged in')
) {
  Write-Host "Not logged in. Run: hf auth login"
  exit 1
}

Write-Host "Authenticated as: $whoami"
Write-Host "Starting LlamaFactory training..."
$env:PYTHONIOENCODING = 'utf-8'
# Limit native threads to reduce peak memory usage on CPU-only machines
$env:OMP_NUM_THREADS = '1'
$env:OPENBLAS_NUM_THREADS = '1'
$env:MKL_NUM_THREADS = '1'
$env:NUMEXPR_NUM_THREADS = '1'
$env:OMP_WAIT_POLICY = 'PASSIVE'
# Reduce tokenizer parallelism
$env:TOKENIZERS_PARALLELISM = 'false'
# Ask PyTorch to use a lower CPU memory allocation strategy if available
$env:PYTORCH_NO_CUDA_MEMORY_CACHING = '1'

# Run training
llamafactory-cli train .\train_lora.yaml
