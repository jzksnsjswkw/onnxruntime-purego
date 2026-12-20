module github.com/jzksnsjswkw/onnxruntime-purego/examples/resnet

go 1.25

replace github.com/jzksnsjswkw/onnxruntime-purego => ../..

require (
	github.com/nfnt/resize v0.0.0-20180221191011-83c6a9932646
	github.com/jzksnsjswkw/onnxruntime-purego v0.0.0-00010101000000-000000000000
)

require github.com/ebitengine/purego v0.9.0 // indirect
