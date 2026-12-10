// EXEC: cjc %import-path %L -l pbkdf2 -l stdx.crypto.digest -l stdx.crypto.common -l stdx.encoding.hex %f --test
// EXEC: ./main

import std.unittest.*
import std.unittest.testmacro.*
import stdx.crypto.common.*
import stdx.crypto.digest.*
import stdx.encoding.hex.*
import pbkdf2.*

@Test
public class PBKDF2Test {
    @TestCase
    func testSHA512(): Unit {
        var key = PBKDF2.key({ => SHA512()}, "password".toArray(), "123456".toArray(), 1000, 16)
        @Assert(toHexString(key), "41daf57a257f11d162b77bdf358a3543")
    }

    @TestCase
    func testSHA384(): Unit {
        var key = PBKDF2.key({ => SHA384()}, "password".toArray(), "123456".toArray(), 1000, 16)
        @Assert(toHexString(key), "8018f4c0b5210eae05751ee629e123b6")
    }

    @TestCase
    func testSHA256(): Unit {
        var key = PBKDF2.key({ => SHA256()}, "password".toArray(), "123456".toArray(), 1000, 16)
        @Assert(toHexString(key), "e4f84f342caf24895bea5d3b0f0640de")
    }

    @TestCase
    func testSHA224(): Unit {
        var key = PBKDF2.key({ => SHA224()}, "password".toArray(), "123456".toArray(), 1000, 16)
        @Assert(toHexString(key), "89a1c76df5c2cc5a4a708a0173df7e8d")
    }

    @TestCase
    func testSHA1(): Unit {
        var key = PBKDF2.key({ => SHA1()}, "password".toArray(), "123456".toArray(), 1000, 16)
        @Assert(toHexString(key), "dae58d39fe3765424e969fccdaa954f5")
    }

    @TestCase
    func testMD5(): Unit {
        var key = PBKDF2.key({ => MD5()}, "password".toArray(), "123456".toArray(), 1000, 16)
        @Assert(toHexString(key), "17a629dab027d38ed26adef01ba191ca")
    }

    @TestCase
    func testSM3(): Unit {
        var key = PBKDF2.key({ => SM3()}, "password".toArray(), "123456".toArray(), 1000, 16)
        @Assert(toHexString(key), "3ff118e71c75a1d2d8265e890e8abf7a")
    }

    @TestCase
    func testPBKDF2Invalid(): Unit {
        var res = 0
        try {
            var key = PBKDF2.key({ => SM3()}, "password".toArray(), "123456".toArray(), 0, 16)
        } catch (e: CryptoException) {
            res += 1
        }
        @Assert(res, 1)
    }
}
