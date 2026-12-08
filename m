Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2601606A31D
	for <linux-riscv@archiver.kernel.org>; Tue,  8 Dec 2026 03:50:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EW6/wYX/;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=ANfC5b5n
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:To:From:Reply-To:Cc:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=1rqoEZZ3PUInRaFLpr0l1nppZq+lCr2wMH7AONVlISI=; b=EW6/wYX/6md1ODpFGHDenroHZY
	MQ/Wh6KVDruiD9TGqbVrNXt+XaiAR5x0ro5M0rlK82aI2WE+DezGkQkC+CHLV9Ireg1n4gd+9Lybh
	b0XkdsjgFxqbBD/EeZ4T+REqZi1y3xIkBor2tTXkex2P+RpOYg/KZbBAjolbU223MUREvv7lrqVCS
	p7Qgwtd+JNgmTjbUL4AomsHke1mSGslf2zTnJ08S69/m5M/h88NcPMcWkEtvUc4ZonOcXj9JjCcwT
	MOZtz1lRlL9B7fK8e3MaJCUakZMQV3PQewHAW8tbR3H+Z1xVQfmt4BET9oaEIonNg4r1YNxAnr5cc
	8VI/B3bQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xamDx-000000087HF-27W5;
	Tue, 08 Dec 2026 03:50:41 +0000
Received: from mail-pf1-x42a.google.com ([2607:f8b0:4864:20::42a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xamDu-000000087Gj-3vLI
	for linux-riscv@lists.infradead.org;
	Tue, 08 Dec 2026 03:50:40 +0000
Received: by mail-pf1-x42a.google.com with SMTP id d2e1a72fcca58-8dfe501002eso1578134b3a.0
        for <linux-riscv@lists.infradead.org>; Mon, 07 Dec 2026 19:50:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796701838; x=1797306638; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=YXxrfdsKWWlHQLiXccyRlH21PEk6yMnLSp7D/mVdSc4=;
        b=ANfC5b5nn7rZhl/KXPG5KtRXaUWerpaL551Sv4uioch0oMVsnjUpD0MsVsF1VsCC1G
         yaO6Szw7FxumTPC8c94BB1sIg0uyRop68hwmbYXUieN9AklXtOYyXIAYx1+qDjM5vOQJ
         wJHdH2OBuwhLqEYqgh0k52oQrhRqNjDn8N0EBp7UN/Bt9Lj87cpTMPWXq2kRqCd9lnH0
         +as7HmS5aieZkweuRvLOb/L9G7RivP9VfgoAhymOhb3mxA0Y6/spMkCGzPrDgvNEPXEf
         sSaXMkgC0GqwqELwgLL3kGnOyCYXp/Jf4fUR4GZT/4nmmruO+JOCqXogWhJI2yrfHhiu
         W1dA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796701838; x=1797306638;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=YXxrfdsKWWlHQLiXccyRlH21PEk6yMnLSp7D/mVdSc4=;
        b=fUU3r4Y+XbtMu26lqqHbTygVyIjpFzTt3JYQHHXYrq5sEbUKQeg2KYkAEbYbdHoMuU
         X0+/FGuDjDS3HxjYklqSArmTD0IF8nacqioCDrKFRm5OV07idGH0LGeMmFB3uh9K/Q9o
         uojvGS2YyVrjAM41B2t9M9r8cLFakxnoSj1Ab66/9Vo+r6jFBP38FT85TALuO7yKXHof
         h7v5ozHeMqjduODSDMu09XfGJ1BJYIdTxZJ1YZTknAJcbV+PC+x/yh1B7rNOvu7QnIVN
         ND9egfXX8QwMeC/uq5G4JvNcMFb1D0MqyVE92gicl/1r5j8dhWBFzsGuVb+1Bx+69aN6
         Orgg==
X-Forwarded-Encrypted: i=1; AL+hErE+Q+F/fJ/Z5A4hOpieW81N2rqoLxAhWW8mDPYjV3EG8B83WSgJGv13G2UcEVlpNtUcXAjfdAyDdjjhMA==@lists.infradead.org
X-Gm-Message-State: APuU4Z+FF88Qa33yOjgSfWYC0iSCmEPBVOuccmppwu/ScqKIrO3eTXq5
	HQdXNc6Q7W2M4zdtNBkcKIhxZ43ceJ+2/lPCGriXwkkTil5yJbBOOEbZwcj+FMIqVfE=
X-Gm-Gg: AZFdTZew6dKzHTLM3nE1mOLYffyljg8P8KeoduAuwNVksI3zqLy6D0SDU33ZywM+QQK
	sDtsXuXZ+lN4MGFZ5+12uynd/uGT1lgcO+qnnw2/jrV8rseNeome0uO9b2gSXfO5ganF40EvQH+
	+WKS2ij1vLDAyXzpr5IIPVjvUwNXr5O2Alq8IjBxDU1eekgHkWmfYKSD3OWdS48UUz+OcwAAeMX
	VQ9Bzpc4JybIinj6JDvSUJonvEm3JmE7RfLnfV8vaVWt4JJ/DXQJZzUOqfU2CLQNcUQKJIFQZzt
	CJtM1IQJcz0emCxD3zW7PNnvgWXBx6kZz9Btlbyq4QROzO0Rk6ORkRnWgO+NFFZMR9KPvzhAt1/
	0VRijFpIsTD/xDMBwmHaGAowepvTvrXfzVc31klqtzgJu0Mkz/+y672cbUZHkx/57uYLDUnzrkm
	FTl55YMqaDYtodJRgYOPsK6ZAK/JVBzVvX5f6zMeKlEMmLZwJzYrzNvYPj3M21gKZitwC9SarS4
	c6CB+eu+af5zkUEFyUFd94gheoXKNB7ZIdMFPNYmPq3OwEUCk67c/2yGhqeRvPGZyhKsa2hjEEP
	/SJc5H1jXT3xYPGVCZxMV0bTzdL2OJk6stgJnfSj50KhJQOLkzrK+7F8cy6W9l2934s=
X-Received: by 2002:a05:6a00:2e97:b0:887:1bcc:3c25 with SMTP id d2e1a72fcca58-8de2e5cdf66mr11771881b3a.51.1796701837583;
        Mon, 07 Dec 2026 19:50:37 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.242])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de120fee00sm7043838b3a.18.2026.12.07.19.50.22
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 07 Dec 2026 19:50:37 -0800 (PST)
From: Yunhui Cui <cuiyunhui@bytedance.com>
To: pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	dennis@kernel.org,
	tj@kernel.org,
	cl@gentwo.org,
	oleg@redhat.com,
	ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	bjorn@kernel.org,
	pulehui@huawei.com,
	puranjay@kernel.org,
	broonie@kernel.org,
	cuiyunhui@bytedance.com,
	dave@stgolabs.net,
	david.laight.linux@gmail.com,
	jszhang@kernel.org,
	tglx@kernel.org,
	conor.dooley@microchip.com,
	thuth@redhat.com,
	ajones@ventanamicro.com,
	ben.dooks@codethink.co.uk,
	rkrcmar@ventanamicro.com,
	samuel.holland@sifive.com,
	zong.li@sifive.com,
	debug@rivosinc.com,
	seanwascoding@gmail.com,
	andybnac@gmail.com,
	menglong8.dong@gmail.com,
	cyrilbur@tenstorrent.com,
	wangruikang@iscas.ac.cn,
	atishp@rivosinc.com,
	apatel@ventanamicro.com,
	arnd@arndb.de,
	nathan@kernel.org,
	nick.desaulniers+lkml@gmail.com,
	morbo@google.com,
	justinstitt@google.com,
	qingfang.deng@siflower.com.cn,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	bpf@vger.kernel.org,
	linux-arch@vger.kernel.org,
	llvm@lists.linux.dev
Subject: [PATCH] riscv: clean up AMOCAS handling in this_cpu cmpxchg
Date: Tue,  8 Dec 2026 11:49:23 +0800
Message-Id: <20261208034923.62248-1-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261207023553.4591-9-cuiyunhui@bytedance.com>
References: <20261207023553.4591-9-cuiyunhui@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_195038_982961_D9BAC638 
X-CRM114-Status: UNSURE (   7.00  )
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The native-width and subword AMOCAS paths duplicate the per-CPU address
handling and operand constraints. This is a cleanup suggested in review,
with no functional change.

Factor out the shared assembly while preserving the expected-value
input/output constraint and helper interfaces.

Link: https://sashiko.dev/#/patchset/20261207023553.4591-1-cuiyunhui%40bytedance.com?part=8
Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
Please fold this cleanup into [PATCH v13 8/10] "riscv: implement
preemptible this_cpu cmpxchg operations".

 arch/riscv/include/asm/percpu.h | 51 ++++++++++++++++-----------------
 1 file changed, 24 insertions(+), 27 deletions(-)

diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/percpu.h
index 275abdd1c5a76..1bb2d7e5d992d 100644
--- a/arch/riscv/include/asm/percpu.h
+++ b/arch/riscv/include/asm/percpu.h
@@ -290,30 +290,38 @@ __percpu_xchg_case_##sz(void __percpu *pcp, unsigned long val)		\
 __PERCPU_8_16_XCHG_CASE(8, .b)
 __PERCPU_8_16_XCHG_CASE(16, .h)
 
+#define __PERCPU_AMOCAS(sfx, isa, ret_arg, pcp_arg, new_arg)		\
+do {									\
+	__PCPU_OP_CONTEXT();						\
+									\
+	asm volatile (__PCPU_GPRS_BEGIN(gprs, pcp, off, addr,		\
+					pcpu_offset)			\
+		".option push\n"					\
+		".option arch, +" isa "\n"				\
+		"amocas" #sfx " %[ret], %[new], 0(%[addr])\n"		\
+		".option pop\n"						\
+		__PCPU_GPRS_END(gprs)					\
+		: [gprs] "=m" (__ti->pcpu_gprs),			\
+		  [off] "=&r" (__off), [addr] "=&r" (__addr),		\
+		  [ret] "+&r" (ret_arg)					\
+		: [pcpu_offset] "m" (__ti->pcpu_offset),		\
+		  [pcp] "r" (pcp_arg), [new] "r" (new_arg)		\
+		: "memory");						\
+} while (0)
+
 #define __PERCPU_CMPXCHG_CASE(sz, sfx)					\
 static __always_inline unsigned long					\
 __percpu_cmpxchg_case_##sz(void __percpu *pcp, unsigned long old,	\
 			   unsigned long new)				\
 {									\
-	__PCPU_OP_CONTEXT();						\
 	u##sz ret = (u##sz)old;						\
 									\
 	if (IS_ENABLED(CONFIG_RISCV_ISA_ZACAS) &&			\
 	    IS_ENABLED(CONFIG_TOOLCHAIN_HAS_ZACAS) &&			\
 	    riscv_has_extension_unlikely(RISCV_ISA_EXT_ZACAS)) {	\
-		asm volatile (__PCPU_GPRS_BEGIN(gprs, pcp, off, addr, pcpu_offset)\
-			".option push\n"				\
-			".option arch, +zacas\n"			\
-			"amocas" #sfx " %[ret], %[new], 0(%[addr])\n"	\
-			".option pop\n"					\
-			__PCPU_GPRS_END(gprs)				\
-			: [gprs] "=m" (__ti->pcpu_gprs),		\
-			  [off] "=&r" (__off), [addr] "=&r" (__addr),	\
-			  [ret] "+&r" (ret)				\
-			: [pcpu_offset] "m" (__ti->pcpu_offset),	\
-			  [pcp] "r" (pcp), [new] "r" ((u##sz)new)	\
-			: "memory");					\
+		__PERCPU_AMOCAS(sfx, "zacas", ret, pcp, (u##sz)new);	\
 	} else {							\
+		__PCPU_OP_CONTEXT();					\
 		const long cmp = (long)(s##sz)(u##sz)old;		\
 		unsigned long rc;					\
 									\
@@ -357,20 +365,8 @@ __percpu_cmpxchg_case_##sz(void __percpu *pcp, unsigned long old,	\
 	    IS_ENABLED(CONFIG_TOOLCHAIN_HAS_ZACAS) &&			\
 	    riscv_has_extension_unlikely(RISCV_ISA_EXT_ZABHA) &&	\
 	    riscv_has_extension_unlikely(RISCV_ISA_EXT_ZACAS)) {	\
-		__PCPU_OP_CONTEXT();					\
-									\
-		asm volatile (__PCPU_GPRS_BEGIN(gprs, pcp, off, addr, pcpu_offset)\
-			".option push\n"				\
-			".option arch, +zacas, +zabha\n"		\
-			"amocas" #sfx " %[ret], %[new], 0(%[addr])\n"	\
-			".option pop\n"					\
-			__PCPU_GPRS_END(gprs)				\
-			: [gprs] "=m" (__ti->pcpu_gprs),		\
-			  [off] "=&r" (__off), [addr] "=&r" (__addr),	\
-			  [ret] "+&r" (ret)				\
-			: [pcpu_offset] "m" (__ti->pcpu_offset),	\
-			  [pcp] "r" (pcp), [new] "r" ((u##sz)new)	\
-			: "memory");					\
+		__PERCPU_AMOCAS(sfx, "zacas, +zabha", ret, pcp,		\
+				(u##sz)new);				\
 	} else {							\
 		__PCPU_8_16_LRSC_CONTEXT(sz, pcp, unsigned long);	\
 		const unsigned long old_field =				\
@@ -532,6 +528,7 @@ __percpu_cmpxchg128_case(void __percpu *pcp, u128 old, u128 new)
 #undef __PERCPU_8_16_OP_CASE
 #undef __PERCPU_XCHG_AMO_CASE
 #undef __PERCPU_8_16_XCHG_CASE
+#undef __PERCPU_AMOCAS
 #undef __PERCPU_CMPXCHG_CASE
 #undef __PERCPU_8_16_CMPXCHG_CASE
 #undef __PCPU_8_16_LRSC_CONTEXT

base-commit: 3e9715c757358569d1fadd1231c04667139d0055
-- 
2.39.5


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
