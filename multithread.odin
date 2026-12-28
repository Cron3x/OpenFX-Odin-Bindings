package ofx

import "core:c"

// -----------------------------------------------------------------------------
// Multi-thread suite (ofxMultiThread.h)
// -----------------------------------------------------------------------------

OfxMutex :: struct {}
OfxMutexHandle :: ^OfxMutex

OfxThreadFunctionV1 :: proc "c" (
	threadIndex: c.uint,
	threadMax: c.uint,
	customArg: rawptr,
)

OfxMultiThreadSuiteV1 :: struct {
	multiThread:                proc "c" (func: OfxThreadFunctionV1, nThreads: c.uint, customArg: rawptr) -> OfxStatus,
	multiThreadNumCPUs:         proc "c" (nCPUs: ^c.uint) -> OfxStatus,
	multiThreadIndex:           proc "c" (threadIndex: ^c.uint) -> OfxStatus,
	multiThreadIsSpawnedThread: proc "c" () -> c.int,
	mutexCreate:                proc "c" (mutex: ^OfxMutexHandle, lockCount: c.int) -> OfxStatus,
	mutexDestroy:               proc "c" (mutex: OfxMutexHandle) -> OfxStatus,
	mutexLock:                  proc "c" (mutex: OfxMutexHandle) -> OfxStatus,
	mutexUnLock:                proc "c" (mutex: OfxMutexHandle) -> OfxStatus,
	mutexTryLock:               proc "c" (mutex: OfxMutexHandle) -> OfxStatus,
}

// ofxMultiThread.h
kOfxMultiThreadSuite :: "OfxMultiThreadSuite"
