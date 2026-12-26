#import <XCTest/XCTest.h>

@interface CanaryComparesTests : XCTestCase
@end

@implementation CanaryComparesTests

- (void)testCanaryComparesPasses {
    XCTAssertTrue(YES, @"canary: a new test file runs");
}

@end
