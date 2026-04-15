module ReadSparse

using SparseArrays
export readsparseij, readmatlab, readnz, readnz_sz

function readsparseij(f::IO)
  sz = split(readline(f))
  m = parse(Int, sz[2])
  n = parse(Int, sz[4])

  I = zeros(Int, 0)
  J = zeros(Int, 0)
  V = zeros(0)

  idx = 0
  while !eof(f)
    entry = split(readline(f))
    push!(I, parse(Int, entry[1]) + 1)
    push!(J, parse(Int, entry[2]) + 1)
    push!(V, parse(Float64, entry[3]))
  end

  M = sparse(I,J,V)
end
readsparseij(fname::AbstractString) = open(readsparseij, fname)

function readmatlab(f::IO)
  sz = split(readline(f))
  m = parse(Int, sz[3])
  n = parse(Int, sz[4])

  nz = split(readline(f))
  nnz = parse(Int, nz[4]) + 1 # Add 1 because of final 0 in (m,n) position

  I = ones(Int, nnz)
  J = ones(Int, nnz)
  V = zeros(nnz)

  idx = 1
  while !eof(f)
    entry = split(readline(f))
    I[idx] = parse(Int, entry[1])
    J[idx] = parse(Int, entry[2])
    V[idx] = parse(Float64, entry[3])
    idx += 1
  end
  M = sparse(I,J,V,m,n)
end
readmatlab(fname::AbstractString) = open(readmatlab, fname)

function readnz(f::IO)
  I = Int[]
  J = Int[]
  V = Float64[]

  idx = 1
  while !eof(f)
    entry = split(readline(f))
    push!(I, parse(Int, entry[1]))
    push!(J, parse(Int, entry[2]))
    push!(V, parse(Float64, entry[3]))
  end
  M = sparse(I,J,V)
end
readnz(fname::AbstractString) = open(readnz, fname)

function readnz_sz(f::IO)
  sz = split(readline(f))
  m = parse(Int, sz[3])
  n = parse(Int, sz[4])

  I = Int[]
  J = Int[]
  V = Float64[]

  idx = 1
  while !eof(f)
    entry = split(readline(f))
    push!(I, parse(Int, entry[1]))
    push!(J, parse(Int, entry[2]))
    push!(V, parse(Float64, entry[3]))
  end
  M = sparse(I,J,V,m,n)
end
readnz_sz(fname::AbstractString) = open(readnz_sz, fname)


end
