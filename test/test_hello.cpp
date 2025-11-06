#include "gtest/gtest.h"
#include "hello.h"


TEST(HelloTest, GreetReturnsCorrectString) {
EXPECT_EQ(greet("Alice"), "Hello, Alice!");
}