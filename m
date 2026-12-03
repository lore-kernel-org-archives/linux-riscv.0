Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C518B606A32C
	for <linux-riscv@archiver.kernel.org>; Thu,  3 Dec 2026 05:33:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IVRKVGOJ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uI6SUbhz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=LvayyoNT24otS7S+UHHmvC3sTCcJwV9UHLonVII+ulk=; b=IVRKVGOJ0Db4BjP4stRWrlqRU/
	dPBZoCu9DxDxPozmDr96BYWkxFsDEHIeHejX0NqtVNn1Do540SNnh04aFI3Or1hrNwy2wQQ5N3rTa
	k45w3LzJ9c4Fwcw7ORVQd8eeh+5yFv1HpVpdua/DsjzchUe+u9Z5HRQ2WHAGFoNuPQaFgmBifCiE9
	sKFJ9KSAKWPrdZup9ZwnaSzBy1kyIE2O4+5gGCG5DJGj1iHDT680S+H6Ejv+7yg5zUSi4RrlqTH/P
	RFQYP9mfdKDRMm5utt5LeAVT4oNvewvJ34RUWs0JYnuCx7fNUCWKJSW2bFs0GjtGTeeMFbObm6MIy
	SQhTnAMA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYzRe-0000000DbBI-04ME;
	Thu, 03 Dec 2026 05:33:26 +0000
Received: from mail-dy2-x0b.google.com ([2607:f8b0:4864:36::b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYzRa-0000000DbAC-3vWs
	for linux-riscv@lists.infradead.org;
	Thu, 03 Dec 2026 05:33:24 +0000
Received: by mail-dy2-x0b.google.com with SMTP id 5a478bee46e88-377157fde7bso4199681eec.0
        for <linux-riscv@lists.infradead.org>; Wed, 02 Dec 2026 21:33:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796276002; x=1796880802; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=a7BbT6N9T3Zud+RCGvT+xNQ3fvfaJQd1fCoWAQMgvyk=;
        b=uI6SUbhzifakKLxEcdBl6Xg5NbN3egPEbZUi7cSsJnTvxeNPrqmcGdYkO1dtuxBHUv
         uUOshTJMyFwW2dZg00TzX5NGX7aL8625vDka01Pt9KfY7brgL00u/oMQDQipLgtPJ5PV
         N6JCuFBgftuRK+Bu3N5OmPy5Inu36Kq6fWB/8ta7L0vYw8PF4q+YAaRHKz34u+8Pv1Rz
         KVncydbmVzdJAQbpRGTp49cj0IWW0B//wBd8A62TrI10hnJft+I6Stpt9SdJIcp+YRq4
         1NyLpK6btEcQFw+lYGriCU0LbdzBgJf6kSWgSyjigH3bNdE2hXx53w+OedpHboYG2wr/
         iE4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796276002; x=1796880802;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a7BbT6N9T3Zud+RCGvT+xNQ3fvfaJQd1fCoWAQMgvyk=;
        b=Wriw/DO03khpq0cWtI1ZHNgaVMzTB1r4pwsCT68NuNxUpa2hYmewYCEd4e47aWBDFl
         p14pji4qOTDgrb/SmlR2aNGtafb2SvFEiYLBY5145dQh2oQ5bFwc1Q36dERqQprOytCb
         N5Bui05u7l9YXLvgHimZ9h3B0Y4LO7STk0sgoe5H9U5EK259s2YeyCBgF+JJ1GmkTO3/
         aQd2R5UB2rH6Nn3YtDi8B1P/+kOgn2zO1w9JeAlmaw3QLW32wSNwWAHiHqkhuLT2fWMc
         L/RTdi3drCD5MRZZ0yAWj1deS4kEyPm0L03geGlwZsCX6ORrQJIMGeQaP8+nFWjn42vX
         YkTQ==
X-Forwarded-Encrypted: i=1; AL+hErG5l8AxxUPWRTNMMK/YEuynUHZf3BZ0aJRs4h3F3BFOJG4voohEo50b/5BBhPsoNwkMswLiVGfA9aONSw==@lists.infradead.org
X-Gm-Message-State: APuU4Z/oU8YAJxJVENcBXEcu6M9OgIn8+Sc1xMEq9do7juJvQ7qLmX3K
	XuYmrAE1asWtjedBFP87iX6xYgfMPZIxUnQ3jV236E9brr48RYMSJbiD
X-Gm-Gg: AZFdTZfjYu8IVvIvG66RTjEMR171ym/XgksjGVaOyCXkz0JUY+CyvjSEQpkVGztzz89
	xtnVaB5obrmQT5+VWFzXY/AjPxEGeiPZmDi/8ezVIB1OZltfrWjQT9DHYthdlOzVlW2+IeaRlvt
	H9uHle+/v8Oy7V5uy059mboZHg7hDgwpKFh0Wja9zPv2KOB8Z2Ty8yE/lKBrn69H5iPcWyP1LIA
	+xnLT7IqRBZqXsQ/O02Pf6hsnlGPej2KdIK9Y2FbNoEy1N9QxSjl5hyWOUQPu7u2xnnCn6AxvA6
	BAzhFDJW7okVAXDTkKMT1nr5uLTxKLbQRX3FEBEiU9qKID5ZxUKMOa413IK9YSxYe/EaVduHCfp
	ROvXVTtELRKf5zRbqXiskz23ymopWPgRfqGG0+ZQxEW1omTStUZSHXa8grGz2dBNFa+Q0+zbZ8w
	RcqvaQ0ev3Y95lZ7G+17zjv6qlCqc10FzEH5R0XH8MSrn+v/O7x15k10UA7qsKv0PrNqceGfdM9
	ac0kzM4/WCVb9pPT2KTBmUx8dTq0QBk0oJjYfA1BfHDgyvOTJdkUXwy931ErVUwsXs359JmdEE3
	+A7V3DVE8MkRNzSqYqL0wSrjbMRaOm/cvtLvN+S8nW7b8c4UXfXlOSdki6AIC0dfC8e7R6oWwMO
	LW5HyIYE=
X-Received: by 2002:a05:693c:8211:b0:36f:202c:48 with SMTP id 5a478bee46e88-3857045092emr44175118eec.14.1796276001548;
        Wed, 02 Dec 2026 21:33:21 -0800 (PST)
Received: from zihui.lxd ([137.132.218.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38567cafec4sm137284782eec.26.2026.12.02.21.33.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 21:33:21 -0800 (PST)
From: Zihui Guo <youzih27@gmail.com>
To: Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>
Cc: Alexandre Ghiti <alex@ghiti.fr>,
	=?UTF-8?q?Cl=C3=A9ment=20L=C3=A9ger?= <clement.leger@linux.dev>,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] riscv: misaligned: Do not decode cm.push as c.fsdsp without Zcd
Date: Thu,  3 Dec 2026 05:33:17 +0000
Message-ID: <20261203053317.24927-1-youzih27@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_213322_980768_D21B93B4 
X-CRM114-Status: GOOD (  13.09  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The misaligned store emulation decodes the c.fsdsp encoding without
checking for Zcd. Zcmp and Zcmt reuse that encoding for cm.push,
cm.pop, cm.popret, cm.popretz, cm.mvsa01, cm.mva01s, cm.jt and
cm.jalt, and both extensions are incompatible with Zcd. On a hart
with Zcmp, a cm.push with a misaligned sp traps and is emulated as
c.fsdsp: eight bytes of a floating-point register are stored instead
of the register list, sp is not adjusted, and the task continues with
the wrong stack contents.

Only accept the c.fsdsp encoding when Zcd is present. Otherwise the
store is not emulated and the task gets SIGBUS, as for any other store
the emulator does not handle.

Fixes: 7c586a555a48 ("riscv: add floating point insn support to misaligned access emulation")
Signed-off-by: Zihui Guo <youzih27@gmail.com>
---
Tested on Spike (rv64imafd_zicsr_zifencei_zicntr_zihpm_zca_zcmp, no C
or Zcd) with OpenSBI master, and Linux built with RISCV_ISA_C=n and
RISCV_SBI_FWFT_DELEGATE_MISALIGNED=y, so that misaligned stores are
emulated by the kernel ("SBI misaligned access exception delegation
ok"). A user process executes cm.push {ra}, -16 (0xb842) with
sp = 4 mod 8.

Before: the store is emulated as c.fsdsp. sp is unchanged, the value of
f16 is written at sp-8, and the process continues without a signal.
After: the process gets SIGBUS (BUS_ADRALN).
With an aligned sp, cm.push behaves correctly on both kernels.

Not tested on hardware; the test program is available on request.

Assisted-by: Claude:claude-opus-5-5

 arch/riscv/kernel/traps_misaligned.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/arch/riscv/kernel/traps_misaligned.c b/arch/riscv/kernel/traps_misaligned.c
index 6e8ae6c66322..4e5d1d09a71e 100644
--- a/arch/riscv/kernel/traps_misaligned.c
+++ b/arch/riscv/kernel/traps_misaligned.c
@@ -387,7 +387,9 @@ static int handle_scalar_misaligned_store(struct pt_regs *regs)
 		fp = 1;
 		len = 8;
 		val.data_u64 = GET_F64_RS2S(insn, regs);
-	} else if ((insn & INSN_MASK_C_FSDSP) == INSN_MATCH_C_FSDSP) {
+	} else if ((insn & INSN_MASK_C_FSDSP) == INSN_MATCH_C_FSDSP &&
+		   riscv_has_extension_unlikely(RISCV_ISA_EXT_ZCD)) {
+		/* Without Zcd, this encoding is cm.push, cm.jt and the like */
 		fp = 1;
 		len = 8;
 		val.data_u64 = GET_F64_RS2C(insn, regs);

base-commit: 19cc08c1a6a650f8e54c0461ff198be6448f425d
-- 
2.43.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
