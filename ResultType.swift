// Swift enum with associated values
enum ResultType {
    case success(value: String)
    case failure(error: Error, code: Int)
    case loading(percent: Double)
    case warning(message: String, level: Int)
}

// Example usage:
/*
let successResult = ResultType.success(value: "Operation completed successfully")
let failureResult = ResultType.failure(error: NSError(domain: "ExampleDomain", code: 404, userInfo: nil), code: 404)
let loadingResult = ResultType.loading(percent: 75.5)
let warningResult = ResultType.warning(message: "Low disk space", level: 2)
*/