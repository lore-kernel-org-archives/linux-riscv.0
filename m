Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE6DB606A682
	for <linux-riscv@archiver.kernel.org>; Mon, 28 Dec 2026 08:50:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZogRUlj5;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=iTOQQ9dJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=8wnjaQ8nzonNTQQyehHkFUZwgEVKIvW4t6dITS4I4WM=; b=ZogRUlj57HcvBpKFRCQ7DS41Pi
	/nOdEmD+4eFB/iLXNNFImCto+7/l+pI6wMhGZBw5Uh2VtwkNdQc5QK4oBL24LcJTubJdrw1STHNzt
	nuqyYqnKSoGUYCEx1pMtRbuKLq5Mbd0D34yQagL+FhRf3WtCzWadX7Zde+TdtsurMWtacRXmiD0lE
	Yku9ujqJqbW0ICn7XHw+YshbJCHHawptaN6yTx0rmpxiEulAOtlNKfuSXCrGfDBKb3sOoQqtKhdzA
	Brudte4xDu6Z35yuKVG0CXmabY6tUA0DqlsMF6YjJqnxjej/iUNJR7QJ9MGTZm/+1yNcfRHjg2bPB
	kxO9IxzQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi6R9-00000001pSf-1uAW;
	Mon, 28 Dec 2026 08:50:35 +0000
Received: from mail-pg1-x531.google.com ([2607:f8b0:4864:20::531])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi6R6-00000001pSJ-1hVn
	for linux-riscv@lists.infradead.org;
	Mon, 28 Dec 2026 08:50:34 +0000
Received: by mail-pg1-x531.google.com with SMTP id 41be03b00d2f7-ce23d98e37cso1861294a12.0
        for <linux-riscv@lists.infradead.org>; Mon, 28 Dec 2026 00:50:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1798447830; x=1799052630; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Sjj/k0tNfJUUXRIFlvY41S9JUzV7owYbBsr9NdsGtws=;
        b=iTOQQ9dJr/5nN5t4zdWNFW9leiJRU/DUgJrs7hQQLokMV6xSydPLKVvoLff9GMVVV/
         Jrkutotin3JyvNzp+ijdKzvSFxo56T/5WPdkQl4RBwQVPce+MXqqvixbbw63AyftByV6
         IiwvKcLSO+QJ1dUkvBxC1hFyBcKFKHke6qs4pLst6TlbNAXoAc8/c37RP8Avl7L6XdU4
         4ROgHaiHC3CndzpGKRe686HsBHdsyMgbVvwVrmE4MEO4n3f0lDCiQAQgrvWsCFzi2/lP
         4dapaddxccFW02hXwa6EjMDEHquJaXPDacr4FTAoS1qdEQw8iNzneMUty1aeJBykfKZh
         BqMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798447830; x=1799052630;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Sjj/k0tNfJUUXRIFlvY41S9JUzV7owYbBsr9NdsGtws=;
        b=H3E7d9GY5o+0dKLqmscFIJ4Ow6jIoFT1t409EQdY5fZnRBuLMspDVUYjQ1Z0JH8WE5
         ntM47NqDWG/bTbuZQLEyuTKFzcQR6v2lx1X78x7b5w0TNKZoHLEpFZ2aOcRhQ58LmqNE
         O26mmr5/BGd4BcDXRdDET1mWiv9iLnIXIFE1bNzkPtDfp67yR62mbsoN//S3rzid6ygw
         0PJrRfUC16eS/vRbh5t1GQLe/Lo19+FvuJNT6ZN6I7KK46HXj4xVzvUyHNUPMVgFm7d8
         zx6gYI6JRcOVBqLsKgSlW5Ts4jvj4l/SdwlhA5026DX22s93xXDCmYG8C7/PseO0lHn4
         rRzg==
X-Gm-Message-State: AB4q+uGULlS63TAk4XJSs1v7XFVL1wu2KIfXYUGJl+Mzes4ET78ILmH/
	+W4b2olroNZqVhKWHD5pQbSnBvK2vdhVLiVbpsQ/kTn5qxPVUo80a7Yi6tvhBZ66P04=
X-Gm-Gg: AZFdTZdYH2zT1QEWxqNkoeLOwFbOcz/7c5OBuTrqnTEvNp0gOWamtTL5/RhVUZVun9g
	ncet/PcrSGeBRFERz+y6HZS1ccAPAP8liExA4jj3r7r9kjCCJMHXg2zi7oDY0LSZLtnhUEWDao3
	Qw1W2Jff5TQaVYtq7lID4hxTgNqNvR7k5J9IcYCEHEUhmPZ3bQlQ/QgPIrlKMjIZXCMVDMGl2Q7
	jF5w0sP1fApNqqKtN2DjGP+aRybOsETMcrTDD26a6po16gl1OA3+OYHSX109cNg3klECOte/ilF
	XLWOc1KHmes572W1Q4eKkf9WNrew9lI5/5gMPima60fS/SGxTq13q3Z3pO0BUeg5G5/Tqva1iKi
	XCXc4eCGEk57hOaM4S7pMBFYQHfzxIG2UpZ2IcQUIXvQcMYN6MsVECJ8xszHEqRyRqAW+nwL4+N
	XUbkT1MGbLnmuEpH5ybNeRobKNBCja+/QfvhDBcfGURzcyN4890hOIae2j7waaPbY2aqRLbnc3W
	x9Bwqxws2TLRFWr5TpyFJm05QXy3pPgAEtZb62a/ACtlU4OlqyAzh0+MVDJIx39odpBj74juZjR
	lGNpgr0FtNQ0Upd1NYc/HkAuaHKyN27l0pS0KhuR4nLe1M0nf3YmFNzFz6CLG7pswfvILOttuOM
	udZc5G6nisHcT9CMksSE544vzeA==
X-Received: by 2002:a05:6300:210b:b0:42d:9fd6:6e84 with SMTP id adf61e73a8af0-430dd41b95cmr17248708637.50.1798447830290;
        Mon, 28 Dec 2026 00:50:30 -0800 (PST)
Received: from FJ7FR2JRQ3.ramaxel.com ([63.216.146.178])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce4533f8d57sm10190731a12.25.2026.12.28.00.50.24
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 28 Dec 2026 00:50:29 -0800 (PST)
From: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
To: linux-crypto@vger.kernel.org,
	ebiggers@kernel.org,
	Jason@zx2c4.com,
	ardb@kernel.org
Cc: linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	tytso@mit.edu,
	herbert@gondor.apana.org.au,
	yuanzhu@bytedance.com,
	cuiyunhui@bytedance.com,
	davem@davemloft.net
Subject: [RFC PATCH 0/5] riscv: Use Zbb and carry-less multiply in scalar crypto paths
Date: Mon, 28 Dec 2026 16:50:17 +0800
Message-ID: <20261228085016.2822-7-zhangzhanpeng.jasper@bytedance.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_005032_586584_BCBCB35B 
X-CRM114-Status: GOOD (  12.76  )
X-Spam-Score: -2.1 (--)
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Motivation
----------

RV64 CPUs can support the vector extension without providing the
vector crypto instructions for GHASH or SHA-256. RVA23, for example,
requires V but leaves those instructions optional. Without them,
the kernel falls back to generic code even on CPUs that can perform
carry-less multiplication or word rotates in scalar registers.

The RV64 defconfig also uses these generic paths. Both vector
implementations require a build that assumes fast unaligned vector
accesses. The default configuration probes their speed at boot and
omits both implementations.

Scalar instructions can also help where the vector code never runs.
For example, the vDSO and the kernel RNG each use a ChaCha20 helper
that bypasses the stream cipher implementation.

Implementation
--------------

Patch 1 uses roriw in the vDSO getrandom() loop and can be taken
independently. Patch 2 uses Zbb in chacha20_block(), which the
kernel RNG calls even when the ChaCha stream cipher is disabled.

Patch 3 uses clmul and clmulh for the field products shared by GHASH
and POLYVAL in AES-GCM and HCTR2. Patches 4 and 5 use Zbb in Keccak-f
and SHA-256 compression. The Zbb variants reuse the existing C sources
and share the SHA round constant tables with the generic code.

The series adds two internal Kconfig symbols and no new menu options.

  CONFIG_CRYPTO_LIB_RISCV_ZBB (patch 2)
    Build the RNG block variant and, when the corresponding libraries
    are enabled, the Keccak-f and SHA-256 variants. This requires RV64,
    RISCV_ISA_ZBB, TOOLCHAIN_HAS_ZBB and !KMSAN. The vDSO uses the
    existing arch and toolchain checks independently.

  CONFIG_CRYPTO_LIB_RISCV_VECTOR (patch 3)
    Share the existing RV64 build requirements for vector crypto
    across AES, ChaCha, GF128HASH, SHA-256, SHA-512 and SM3. These
    require TOOLCHAIN_HAS_VECTOR_CRYPTO and
    RISCV_EFFICIENT_VECTOR_UNALIGNED_ACCESS. Scalar builds can omit
    the vector objects and the extra raw GHASH key.

For each enabled library on RV64, the second column gives the new
scalar build condition for the existing architecture backend.

  CRYPTO_LIB_GF128HASH_ARCH    RISCV_ISA_ZBC
  CRYPTO_LIB_SHA3_ARCH         CRYPTO_LIB_RISCV_ZBB
  CRYPTO_LIB_SHA256_ARCH       CRYPTO_LIB_RISCV_ZBB

At runtime GHASH and SHA-256 still prefer the vector path when the
caller can use it. The new scalar paths require Zkt plus Zbb for
rotates or Zkt plus either Zbc or Zbkc for field products. All paths
retain their generic fallbacks. Zkt covers individual instructions.
It excludes loads, stores and conditional branches and does not
guarantee constant time for a whole function.

Evaluation
----------

On an RV64 board with Zbb, Zbc and Zkt, userspace prototypes achieved
2.45x the baseline throughput for GHASH and 2.79x for POLYVAL at
4 KiB. AES-256-GCM and AES-256-HCTR2 reached 1.19x and 1.34x,
respectively. Measurements of getrandom() and the kernel Crypto API
on hardware are still pending.

Each run used one thread pinned to one of two cores. Ratios compare
median baseline time with median optimized time across 20 trials
in total, or 40 for the vDSO helper.

  Operation                     Bytes    Baseline    Variant    Ratio
  ChaCha20 vDSO helper              64    136.5 ns    86.8 ns   1.57x
  ChaCha20 C block                  64    165.2 ns   119.1 ns   1.39x

  Throughput in MiB/s
  GHASH                           4096      313.7      768.0    2.45x
  POLYVAL                         4096      338.2      942.9    2.79x
  AES-256-GCM encryption          4096       82.5       97.8    1.19x
  AES-256-HCTR2                   4096       67.2       89.8    1.34x
  SHA3-256                        4096      240.6      366.3    1.52x
  SHA-256                         4096      192.2      253.4    1.32x

The vDSO test called the extracted block helper directly with the
alternative sites set before execution. The C tests used GCC 14.2
and extracted code or prototypes. The ChaCha20 C test compared ISA
flags on the generic block code. Both SHA3-256 builds inlined the
Keccak round. Both field multiply tests kept rev8 and the same
reduction code. The GCM test used empty associated data. The HCTR2
prototype used contiguous buffers in place of scatterlists.

The scalar vDSO grew by 512 bytes and still fits in two 4 KiB pages.
GCC 14.2 built both RV64 kernels. Clang 19 built the affected code.
All eight QEMU configurations passed 84 KUnit tests and three vDSO
selftests each. Hardware timing remains unverified.

I would appreciate feedback on the Zkt requirement and on building
the scalar variants from shared C sources with separate ISA flags.

Zhanpeng Zhang (5):
  riscv: vdso: Use Zbb rotates in the getrandom() ChaCha20 loop
  lib/crypto: riscv/chacha: Use Zbb for single-block ChaCha20
  lib/crypto: riscv/gf128hash: Use clmul for GHASH and POLYVAL
  lib/crypto: riscv/sha3: Use Zbb for the Keccak-f permutation
  lib/crypto: riscv/sha256: Use Zbb when vector SHA-2 is unavailable

 arch/riscv/kernel/vdso/vgetrandom-chacha.S | 47 ++++++++++++----
 include/crypto/chacha.h                    |  5 ++
 include/crypto/gf128hash.h                 |  2 +-
 lib/crypto/Kconfig                         | 27 +++++----
 lib/crypto/Makefile                        | 19 ++++++-
 lib/crypto/chacha-block-generic.c          | 51 +++++++++++++----
 lib/crypto/gf128hash.c                     | 19 +++++--
 lib/crypto/riscv/gf128hash.h               | 65 +++++++++++++++++++++-
 lib/crypto/riscv/sha256.h                  | 20 ++++++-
 lib/crypto/riscv/sha3.h                    | 25 +++++++++
 lib/crypto/riscv/zbb.h                     | 22 ++++++++
 lib/crypto/sha256.c                        | 29 ++++++++--
 lib/crypto/sha3.c                          | 29 ++++++++--
 lib/crypto/tests/chacha_kunit.c            | 19 +++++++
 14 files changed, 319 insertions(+), 60 deletions(-)
 create mode 100644 lib/crypto/riscv/sha3.h
 create mode 100644 lib/crypto/riscv/zbb.h


base-commit: 902b6b938e50b59e47d86d701f9ad36f24d57a48

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
