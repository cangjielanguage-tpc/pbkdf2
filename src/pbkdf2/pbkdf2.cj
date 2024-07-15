/**
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package pbkdf2

from crypto import digest.*
from std import crypto.digest.*
from std import collection.*

public class PBKDF2 {
    public static func key(digest: () -> Digest, password: Array<Byte>, salt: Array<Byte>, iter: UInt64, keyLen: UInt64): Array<Byte> {
        unsafe {
            let pwdPtr: CPointerHandle<UInt8> = acquireArrayRawData(password)
            let pwdLen = Int32(password.size)
            let saltPtr: CPointerHandle<UInt8> = acquireArrayRawData(salt)
            let saltLen = Int32(salt.size)
            var writeBuff = Array<Byte>(Int64(keyLen), item: 0)
            var dig = digest()
            var out: CPointerHandle<Byte> = acquireArrayRawData(writeBuff)
            var res = PKCS5_PBKDF2_HMAC(pwdPtr.pointer, pwdLen, saltPtr.pointer, saltLen, Int32(iter), getDigest(dig), Int32(keyLen), out.pointer)
            releaseArrayRawData(pwdPtr)
            releaseArrayRawData(saltPtr)
            releaseArrayRawData(out)
            if (res != 1) {
                throw CryptoException("PBKDF2 encode error.")
            }
            return writeBuff
        }
    }
}

func getDigest(hash: Digest) {
    unsafe {
        var md = match(hash) {
            case _: MD5 => EVP_md5()
            case _: SHA1 => EVP_sha1()
            case _: SHA224 => EVP_sha224()
            case _: SHA256 => EVP_sha256()
            case _: SHA384 => EVP_sha384()
            case _: SHA512 => EVP_sha512()
            case _: SM3 => EVP_sm3()
            case _ => throw CryptoException("Digest type error.")
        }
        return md
    }
}

foreign {
    func EVP_md5(): CPointer<UInt64>
    func EVP_sha1(): CPointer<UInt64>
    func EVP_sha224(): CPointer<UInt64>
    func EVP_sha256(): CPointer<UInt64>
    func EVP_sha384(): CPointer<UInt64>
    func EVP_sha512(): CPointer<UInt64>
    func EVP_sm3(): CPointer<UInt64>
    func PKCS5_PBKDF2_HMAC(pass: CPointer<UInt8>, passLen: Int32, salt: CPointer<UInt8>,
                          saltLen: Int32, iter: Int32, digest: CPointer<UInt64>,
                          keyLen: Int32, out: CPointer<UInt8>): Int32
}