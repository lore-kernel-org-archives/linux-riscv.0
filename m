Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97316606A322
	for <linux-riscv@archiver.kernel.org>; Thu,  3 Dec 2026 13:58:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fgX/5twV;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=dJqtItWT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:To:From:Reply-To:Cc:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=fuHIZoWpuoj6wqla/2l+EYAoiKark01x1kqSzZxC4t8=; b=fgX/5twViN/vzsXuViF3+xoU4z
	fcCBTtKz2i0sKboIab3QaunBb/X23drQblVkcDSqSWP1fMOAMxtCRC6+BIk3lCHCdwnEo0oOLeZUX
	SFfmkbJqdZylb564dG4NsJOjm+ImficS6eF4ak6Qxg71UfbNrc95YCFy1oAeZKyfwCCqg9TF6XL7W
	hARjjuAon7EYUzE4YCAFQsE+G+fgkhvm1sV20kzB0d8KyGMbLyONvZkQ+yJ6SxBBEdvjMZb3GYdKM
	wrjdZJCfbkaqZcmtOfokbVLixWIcq0zjcGnFOxdaIfFDsk0SobMipcaAn7FLC/1kpiCt8pT+G6Ldt
	1fbzvc+w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ7Ju-0000000EqMc-1lax;
	Thu, 03 Dec 2026 13:57:58 +0000
Received: from mail-pf1-x42e.google.com ([2607:f8b0:4864:20::42e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ7Jq-0000000EqKn-3GQ9
	for linux-riscv@lists.infradead.org;
	Thu, 03 Dec 2026 13:57:57 +0000
Received: by mail-pf1-x42e.google.com with SMTP id d2e1a72fcca58-8c5ebbc5150so9772230b3a.3
        for <linux-riscv@lists.infradead.org>; Thu, 03 Dec 2026 05:57:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796306274; x=1796911074; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=PsXkUCrBoiaXGbuN3IV3JkmMCks4pNUqJKe03f+d9lA=;
        b=dJqtItWTsswc/8ejxZw2oUGfvR02zfN8jYA9nx11vv0rgkYub15G/MdTEyI1i69f+w
         LpFQIUCu842Db3foV1mAb5JRfCaSnE0CbL3lJ3jkOU6hxDjgR8knTQp+gpDUGsQ1Joyc
         5rrRqeEatzSenwP71A2RfWtFIszoalutHEa25v/0faiZXDg6+DjnaKVYnsh7M3c0vKWK
         IT5EYa3L0tB+Ldyxq1jNRDtDbVUumpoDpRpZYD62yVSlplOzAJECKzm1zu64j1YOHMbK
         wH825YyvNR4y4Q6n/M/LOaX5Fg4P93ZJR4NuZqI9EvV6NXBqH67rm5NJDQg5j1CZaeEq
         qgrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796306274; x=1796911074;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=PsXkUCrBoiaXGbuN3IV3JkmMCks4pNUqJKe03f+d9lA=;
        b=NwLZZC5ooS2qQmDgq3NGrjdE7gHEaEsSLHdmRDySQcbaWnyO2xbUqLK1ccmfBRRTpq
         uuvSEvuq1VqTRCZC454OB8fIJ3ao9pydflRnSzUNqMSBI2wHYeGYY/+0iK1fuCcfqRWY
         B1TwsUP8QrypL1qI0pToJ/Y91lxfv4UvNe1qerGUGmY/9LP57QhzNJ8S9epOF/AdLjMr
         ngdDLGqHzUd3ETC23Go3leIxvVJt1ifKWkodjsz1Of8Ge0Jb2bCep2fJaalJFI2L6gqS
         qIBpVkgIJbJBZwnbUVzlaSuaLdRw5tnjMt3YEquNpT06/U+fi3A8fe66fZjS+kxU4cGw
         6D8g==
X-Forwarded-Encrypted: i=1; AL+hErE4l6IniL5IMQeGvJX7LcP9PVibfcW8LDEuZoEzA3JnnucSWwkeHxQM08AHbesRmE06otDR/LcDGygI6A==@lists.infradead.org
X-Gm-Message-State: APuU4Z9tqrHHZd/SB34iU5E9ffjFjSfBcSfgv7ChGyiwCVstt0Oau4Jj
	PdrNaxvYB2Pyhf/44O5RhYPwz0SjJJLQqxuGNFyFb9q+PqlqsGJHs2aCvvcHpBnBcVY=
X-Gm-Gg: AZFdTZfYfr/fCMsE+i86a0aMN3+LfTF7CQOgPMrIH+yn0N6qHvUuyUQGhof+Bv8O0xG
	8X83R/xKuOgU34MODH7fADO60GXGaftvkt/6dS8WQCcURBWEAAFVgLvH92bYPWNe0bCwRbseYtn
	v4CFf7cv2iLFCig8MQGiF4FizBHXpDbORLfwoMMyQ57ZdCriC8n9NQvaMXTPRHTHmLhruk185Jq
	/+/fZUtdS4TXFTXRhJDMq5p3/fxxyTuKpAqBR8LBlzW9O5mOYfWph2o9F+tf/5pZIgvWm/Ww5kX
	NpajJhrAZbJPgmvhAVVdyP/e6HJDDADL14pcvHCB69NYWIV20HD+9G3smYkFjZr5YyIGq0cMo+w
	VP+fUjYgpS29s/Ylbk6lv+76gq3Ij5toVRhKS+QU2gCeiFKPkcZBNuhy2Nc183HyGkOJGt8oh1e
	ke7bHHO76O4JyL1Pmv9N70QBRPgQgjU48b7yplSallspxWDk31UAJ7FdRiptpgAJK74XH172brH
	Zsj0FbfPmKtAAOP236BppN5TbuCfwDHretZDom+UMKPvgNjTPmhqy2o4amaooeeBYX3Vf2GxTxH
	APTZhSuYevZBldDExZ1MWoGnoLGTnd8Mv7VwNXeRA44/q6Sw5dn2XlcZKJ3DNNMwv5W6
X-Received: by 2002:a05:6a00:4fcc:b0:89a:8a44:5db5 with SMTP id d2e1a72fcca58-8c87cb4bbc5mr41685200b3a.44.1796306273774;
        Thu, 03 Dec 2026 05:57:53 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.244])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e4aca2sm23807023b3a.32.2026.12.03.05.57.36
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 05:57:53 -0800 (PST)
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
Subject: [PATCH v11 09/10] riscv: implement preemptible this_cpu cmpxchg128
Date: Thu,  3 Dec 2026 21:53:27 +0800
Message-Id: <20261203135328.32990-10-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261203135328.32990-1-cuiyunhui@bytedance.com>
References: <20261203135328.32990-1-cuiyunhui@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_055754_823745_D3C40243 
X-CRM114-Status: UNSURE (   8.70  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Apply the recoverable per-CPU address handling to native 128-bit
compare-and-exchange. Use AMOCAS.Q to provide an atomic 128-bit update,
with a local-IRQ-protected fallback where native support is unavailable.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 arch/riscv/include/asm/percpu.h | 64 +++++++++++++++++++++++++++++++++
 1 file changed, 64 insertions(+)

diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/percpu.h
index 5e7365044eae5..a9d8620417e1b 100644
--- a/arch/riscv/include/asm/percpu.h
+++ b/arch/riscv/include/asm/percpu.h
@@ -14,6 +14,7 @@
 #include <asm/current.h>
 #include <asm/gpr-num.h>
 #include <asm/hwcap.h>
+#include <asm/irqflags.h>
 
 #define __my_cpu_offset (((struct thread_info *)current)->pcpu_offset)
 
@@ -412,6 +413,64 @@ __percpu_cmpxchg_case_##sz(void __percpu *pcp, unsigned long old,	\
 __PERCPU_8_16_CMPXCHG_CASE(8, .b)
 __PERCPU_8_16_CMPXCHG_CASE(16, .h)
 
+#ifdef system_has_cmpxchg128
+static __always_inline u128
+__percpu_cmpxchg128_case(void __percpu *pcp, u128 old, u128 new)
+{
+	__PCPU_OP_CONTEXT();
+	union __u128_halves old_halves = { .full = old };
+	union __u128_halves new_halves = { .full = new };
+
+	register unsigned long new_lo asm("t1") = new_halves.low;
+	register unsigned long new_hi asm("t2") = new_halves.high;
+	register unsigned long old_lo asm("t3") = old_halves.low;
+	register unsigned long old_hi asm("t4") = old_halves.high;
+
+	asm volatile (__PCPU_GPRS_BEGIN(gprs, pcp, off, addr, pcpu_offset)
+		".option push\n"
+		".option arch, +zacas\n"
+		"amocas.q %[old_lo], %[new_lo], 0(%[addr])\n"
+		".option pop\n"
+		__PCPU_GPRS_END("%[gprs]")
+		: [gprs] "=m" (__ti->pcpu_gprs),
+		  [off] "=&r" (__off), [addr] "=&r" (__addr),
+		  [old_lo] "+&r" (old_lo), [old_hi] "+&r" (old_hi)
+		: [pcpu_offset] "m" (__ti->pcpu_offset),
+		  [pcp] "r" (pcp), [new_lo] "r" (new_lo),
+		  [new_hi] "r" (new_hi)
+		: "memory");
+
+	return ((u128)old_hi << 64) | old_lo;
+}
+
+static __always_inline u128
+__percpu_generic_cmpxchg128(void __percpu *pcp, u128 old, u128 new)
+{
+	unsigned long flags;
+	u128 *ptr;
+	u128 ret;
+
+	flags = arch_local_irq_save();
+	ptr = (u128 *)((__force unsigned long)pcp +
+			 __my_cpu_offset);
+	ret = *ptr;
+	if (ret == old)
+		*ptr = new;
+	arch_local_irq_restore(flags);
+
+	return ret;
+}
+
+static __always_inline u128
+__percpu_cmpxchg128(void __percpu *pcp, u128 old, u128 new)
+{
+	if (system_has_cmpxchg128())
+		return __percpu_cmpxchg128_case(pcp, old, new);
+
+	return __percpu_generic_cmpxchg128(pcp, old, new);
+}
+#endif
+
 #define this_cpu_read_1(pcp)	_pcp_wrap_return(__percpu_read_8, pcp)
 #define this_cpu_read_2(pcp)	_pcp_wrap_return(__percpu_read_16, pcp)
 #define this_cpu_read_4(pcp)	_pcp_wrap_return(__percpu_read_32, pcp)
@@ -491,6 +550,11 @@ __PERCPU_8_16_CMPXCHG_CASE(16, .h)
 #define this_cpu_cmpxchg64(pcp, o, n)	this_cpu_cmpxchg_8(pcp, o, n)
 #endif
 
+#ifdef system_has_cmpxchg128
+#define this_cpu_cmpxchg128(pcp, o, n)					\
+	_pcp_wrap_return(__percpu_cmpxchg128, pcp, (u128)(o), (u128)(n))
+#endif
+
 #undef __PERCPU_AMO
 #undef PERCPU_RW_OPS
 #undef __PERCPU_AMO_OP_CASE

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
