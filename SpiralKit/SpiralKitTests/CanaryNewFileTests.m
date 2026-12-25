#import <XCTest/XCTest.h>

@interface CanaryNewFileTests : XCTestCase
@end

@implementation CanaryNewFileTests

- (void)testCanaryNewFileFails {
    XCTFail(@"canary: a new test file runs");
}

@end
