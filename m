Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CBA5606A31A
	for <linux-riscv@archiver.kernel.org>; Thu, 10 Dec 2026 21:44:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Gx36dAkO;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Vk3lGvih
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=/71uqdwdExkgFsjJ5/3WNu9j6nqjkhR7qsoN53m+82Q=; b=Gx36dAkO0clzagVeS9aIfjVy9s
	7J4HhWk9Td++vSjdtrxsDb9My3Shk8LlCcAT1BhyOJfzOsYNUBpBnHrgtHez/QCQE4z5WjOswH1m0
	mgrZvGPPTi7uf4fc4NmI2l4L3wr6rc087QxPwvMndcDTOeRwz7A/+6ez8J/sUmyKP/FkH89V4auzA
	4FItPaxeH0veCkhAOv3AtAJnq4l0IXIK8G3BCe2U18kwfL9mA/WW/f9GxdDltthKcFpGB1t1zT1Vu
	Bi9gwLC2te1EczIx4OFgoeuWuKSBiylaLpwi4DYJ26Q2rk+PKUFWXU91zZ+mc8rVXSnszFWHasnhl
	VQYCvuTg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xblvz-0000000GjX4-2IH9;
	Thu, 10 Dec 2026 21:44:15 +0000
Received: from mail-pf1-x433.google.com ([2607:f8b0:4864:20::433])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xblvw-0000000GjWK-0oFo
	for linux-riscv@lists.infradead.org;
	Thu, 10 Dec 2026 21:44:14 +0000
Received: by mail-pf1-x433.google.com with SMTP id d2e1a72fcca58-8e0fb8ca55aso65683b3a.3
        for <linux-riscv@lists.infradead.org>; Thu, 10 Dec 2026 13:44:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796939051; x=1797543851; darn=lists.infradead.org;
        h=content-type:mime-version:message-id:date:subject:cc:to:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JUG3y74kjIdWWPQlaymhHkwpADI0eC292VFSmD8vFrU=;
        b=Vk3lGvihqfW+8JvgNM6X5DDfA1ELJ/WBXj17/yZT1fGwKPZ+qXNwYvoDRqKm6fbjFm
         s+7G+J5l43Npfn4vKJBO5JpSlnR3D4jHZPHP+e9ef2PY8ZoFjAdc3GoZ3OViCt9Z6hEx
         uMCFNk0JM/WDDg1muk8+3Vs/cYddXxUgeLdJObZa4rvk58AIICXspk+icVM1MPoPwX0G
         jZSgoQW0Ibtrcn+Uvw/MtNTP7T5UkM/OXOHNrbnkBNJQPTS57q3gk4xnFPG3YtG6+KB7
         WYLtPgNT2ENnJengixoELXxsVVdd6gvB1AXet3Lo+lM3i1scXWB8uQ/yigAU3nr+DWKw
         nj9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796939051; x=1797543851;
        h=content-type:mime-version:message-id:date:subject:cc:to:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=JUG3y74kjIdWWPQlaymhHkwpADI0eC292VFSmD8vFrU=;
        b=DJtON0b3Pj4XbaCb/N32qYCqYzL3SbQ9R7Qugy+0x4gJ/U5N1JGI3ohfq9oqDm1UxF
         QMwkcr/cJ51Q8XzS3G5VoPEVKBglPqCZEX91bavjftKvPnUsZC6ukCqC3Tkglk+h4vyb
         +nO92Izs0XeKniNeTaG3sb6LYqNzXI4Mi8t3Z9eC4vbIrqQtGb+Z6uuz8d7hgol4AaS7
         QMx6EQd5ZiGjejuLZwVqW73Sd6dJr4ZdMcAGncomdr+KewGddY6Sydi+L1dbqv/WP+CI
         QpUc3xwKRU1yutV/PcRk1rREGm038Rr+wB6hnJQLoa7FAWtab/9Wgu8uJUTYwzNQZsNQ
         feOw==
X-Forwarded-Encrypted: i=1; AL+hErE7BE4HXnRAzOJrs9o8SR7Ty9/vGkLh7vHLHnRpKhXtEGDzD9kBy/m22BHlLefKtWh0ZYgJ7yViB8ntlw==@lists.infradead.org
X-Gm-Message-State: AB4q+uGRfeuzqbg4of+byUwOIJVnG8MEICYdK8+5v/ZkAuRPi/thpE0V
	b4S9TyAM2+qSDoM7E9Nu2yNUe9n5f87oGZ+AP7e0XjrivUAWU8odecPei3Maq+2LHGg=
X-Gm-Gg: AZFdTZdBGeiO3K1auxaomPs1Wj0mZpAd2jtaXLX80BbS/QxMB5GglqtQYe66YRYMh2r
	wcaYpyykp4ybGIcIoSL5s1HyrG7ops7rmlbJkjEXBgf+QTlqipRkQLPvUpnk3jdkc8buGYNQ6dC
	bYs++qqplSdAR6vHeE0PMu/ITL5WgjMdcvURLTHg0qltB6SHagj6b8b4cASezbdbKqsezW/ciC6
	xygvNln0++Fr5B+C+xMZU2SGgd2DXs9/+N4erQj4NXFdBNTNfazceudSep3c+duWptbpb40fob7
	6E8SwOyXqi/cJO01Bkto/ynztS2ZTmXlX8s0eC8f2j8CXRjRgtt3qUWBYyaz5YzuIXfGp0+4ocU
	Miqys3BCde/BMIIzKrtrxVqTBirHirPMAWhvRJoC0WR03PfwFqlBvPvr6MNsLYpK8REvbsa3oyd
	bwlU4Ifw4CCJc+sbVh5S8ALvq3Lo12ChpcDMGYjd3uaoNYViHkQzFPWp+h54chYRUpq+RnHm02T
	SHyn0xLv+aIOKF2gZkDOD9tBTx5t+AATXPal05PyCztCcnOTmROp8kYgPFj8BrsIxINMn0ESlYQ
	2cGUCiYLb7PRf3ywrYelXdVFHg==
X-Received: by 2002:a05:6a00:23c7:b0:8a0:7c97:52a1 with SMTP id d2e1a72fcca58-8e7c5b3b496mr749244b3a.48.1796939050906;
        Thu, 10 Dec 2026 13:44:10 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id d2e1a72fcca58-8e7f24565f7sm197221b3a.35.2026.12.10.13.44.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:44:10 -0800 (PST)
From: Kevin Hilman <khilman@baylibre.com>
To: Paul Walmsley <pjw@kernel.org>,
    Palmer Dabbelt <palmer@dabbelt.com>,
    Albert Ou <aou@eecs.berkeley.edu>
Cc: Alexandre Ghiti <alex@ghiti.fr>,
    Li Zhengyu <lizhengyu3@huawei.com>,
    Han Gao <gaohan@iscas.ac.cn>,
    Nathan Chancellor <nathan@kernel.org>,
    linux-riscv@lists.infradead.org,
    kexec@lists.infradead.org,
    llvm@lists.linux.dev,
    linux-kernel@vger.kernel.org
Subject: [PATCH] riscv/purgatory: move the stack to .bss to keep it aligned
X-Rvlab-Draft: True
Date: Thu, 10 Dec 2026 13:44:10 -0800
Message-ID: <7hh5gkn74l.fsf@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_134412_256577_E7A214E5 
X-CRM114-Status: UNSURE (   7.63  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The purgatory stack lives in .text behind an ".align 4".  With linker
relaxation, that is only NOP padding plus an R_RISCV_ALIGN relocation,
which nothing resolves: purgatory.ro is linked with "ld -r", and
arch_kexec_apply_relocations_add() ignores R_RISCV_ALIGN.  So the
stack's alignment depends on the toolchain, and with clang 22 it ends
up 4 mod 8.

Every 8-byte stack access is then misaligned.  On SiFive U54 cores
each one traps to firmware for emulation, and the purgatory's sha256
check takes ~3.5 minutes instead of seconds, so kexec appears to hang
after "Bye...".

Move the stack to .bss, whose alignment the kexec loader honours.

Tested with kexec_file_load on HiFive Unleashed, VisionFive 2 and
SpacemiT K1/K3, built with GCC 14 and clang 22.

Fixes: 736e30af583f ("RISC-V: Add purgatory")
Cc: stable@vger.kernel.org
Signed-off-by: Kevin Hilman <khilman@baylibre.com>
---
Found while testing Han Gao's kexec_file series on a HiFive Unleashed:
https://lore.kernel.org/r/20261023-riscv-kexec-cma-fixes-v1-0-825b90ea23c4@iscas.ac.cn
This patch is independent of that series.
Found and fixed with the help of an AI coding assistant (Claude).

 arch/riscv/purgatory/entry.S | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/arch/riscv/purgatory/entry.S b/arch/riscv/purgatory/entry.S
index c5db2f072c34..816d31079989 100644
--- a/arch/riscv/purgatory/entry.S
+++ b/arch/riscv/purgatory/entry.S
@@ -28,10 +28,11 @@ SYM_CODE_START(purgatory_start)
 	jr	a2
 SYM_CODE_END(purgatory_start)
 
-.align 4
-	.rept	256
-	.quad	0
-	.endr
+/* Not in .text: .align there relies on R_RISCV_ALIGN, never resolved here */
+.bss
+
+.balign 16
+	.skip	2048
 .Lstack:
 
 .data

base-commit: b06114f8e74680fa61f5f3fd403ab9f21c01e5f7
-- 
2.47.3


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
