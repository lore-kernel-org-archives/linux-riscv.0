Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29F41606A32C
	for <linux-riscv@archiver.kernel.org>; Fri,  4 Dec 2026 09:02:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XFIYVZ7Y;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=TX6dtuc6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:To:From:Reply-To:Cc:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=vJbc2gbRjoSq0QHmnD95igd31CrPYKLndakH1LWp8lc=; b=XFIYVZ7YE9zp3c7MHbt4oQ9Wct
	rTg1lWLerWLLGjnATDZnKxrAqJ4J+c3wl6igPUXLECDeQLNbLYyQQsflKNE2J6cYbzIr8WTj9zCKV
	5yLrFOiqpjk/dXTTY96xPqROx/bRzDQ6xyCAwWcnz2RwR4ZhBYq05xF6lsswtIsUZUCEYpyg8awCT
	YSPEDwEzlTOMGjFR3HHhbvODFvGjPXfLksTr+DZupH6+oPi9v4JMoyW7UGRld/3CAa5HLtu+mD2nZ
	t6JLrmLv2bB+Q5Dkvam1GtN6BOf/MmTmwF2g1c4dbZrof+Mi4NI5HePocGM8hz+tYfD6Gu4TLvLQ5
	ehoiVE/w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZPAA-0000000HG3O-0ir5;
	Fri, 04 Dec 2026 09:01:06 +0000
Received: from mail-pf1-x42a.google.com ([2607:f8b0:4864:20::42a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZP9v-0000000HFxl-45L3
	for linux-riscv@lists.infradead.org;
	Fri, 04 Dec 2026 09:00:58 +0000
Received: by mail-pf1-x42a.google.com with SMTP id d2e1a72fcca58-8b58d6f67a5so419404b3a.2
        for <linux-riscv@lists.infradead.org>; Fri, 04 Dec 2026 01:00:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796374851; x=1796979651; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=uyAFsb22BCYfX94Lok1gcglLif2WBaQPr7S9If+ov/Y=;
        b=TX6dtuc6f72CbaRNuvQWtoQgJhcDt8PW1NtL8OsYdQm5Z2bLv1zAo0OC65Eeh6GVe1
         jTSbf14uwnzhZrDEdrg18S5KcW1EDCtRJ1Z1ZEVOrwUH0sxXBGSkO6mZGRrg0GURqSBK
         q5rcEMKSBL2+Rf3hR2rk8KzcmgrSiIpeHDeZIGa66dmW608nTPlHo7vnwxGVEXSX1Cov
         lmZrm+jHmISM1nVzorj3VQxNl2zD8KOoJ/quDO0a/xj2/YQ+JdgswQ7xY7j4S5NgTzeJ
         Wnu/FzlwHlSN/EHh+0PY6/n2anwDa3T4ahnJORNO0xZE49QnLBc2OGg/P/GJEalATCJO
         Yg7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796374851; x=1796979651;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=uyAFsb22BCYfX94Lok1gcglLif2WBaQPr7S9If+ov/Y=;
        b=oUU6+LTbyHJAfTLsOut6mF9STbHIV2KVNfvwoaAJOQ8u8eZ9KJlQJ4pl8eBcUWQR/E
         5FbtN57QdbFksQmomRewEZWRkCyIlj/HuPMuKAeQTSo8IFR7SN7FP0w4PIQqOh6DgoHo
         CsaREpnx1KNvLm+JpnZiCVv5xs2dO64TexBf/tjgZnhB69KWwLDVHpSgo8+OhQMNbNpz
         g5WYk+tfHFh5l4EzIYbLLcw1PP89Xh4n3r5sYl0zDFdZJAhcQgGeQEQJig1DDjSGlT+U
         GuNara18H+yQhkhaZPo6JWMdGeJCpkQfDV6Ybg6sZgElwgfPua6rdQGuuIuhp66jqRDX
         y8JA==
X-Forwarded-Encrypted: i=1; AL+hErGMro6uOfP/zcc0DLk9tHfxV4GxGDJ9sqh+h71U2/eORhk6XnuSuPbO6GC82MPRdYVxeMe0SwBashp00g==@lists.infradead.org
X-Gm-Message-State: APuU4Z8oxtC88AV3882UNNncDYNL2zrV5a537qWHwZE5IeO6rEvsmZwW
	G+r6TD70VfPeXnVWuJqrLvgZ3GzxwkbOCCA1XwdYUNjSzZHQ+W/PFO+2E+w5WX4tM4U=
X-Gm-Gg: AZFdTZdRcfQrdluj9j2LV1q+oI46o7l1mopolpKGxaf7w220vrUdwzt3DyhMzCb2Uw+
	lZWqHgALBj8Dwu1M8VIpcy2GeDzjv7lLIUFySJ6ucS+UfkEmmXqeB0hAf5labuUQCB6V9MnuSbq
	2YsCVtP8a0RSAfz8l6JlHLc9CqC2UE6zFpMMw3MF16tt0qy7XAknEeH8q+FRQOwrtQ2f9n0uTmo
	hf1c6X0TQQAfviJyBUkNt7bcUjQcbNzf4C0uthifh7d0+sru6JEjtqq2HfUrg+AlmELo2W7kmzl
	88WJRAEla6N+rDAw+iBgR2UarkuvFFhOEP/ISjI42Hkd5Vz/d6FRvh0THQWVHRY53FwkF7BXz1/
	tmKSVx5g+1Yr65czzFZXalIVR3IvPukhcNgu+goCrc6WPuPO4CumTa/db5xZ1SgkaR6mp0eP4V7
	fAfyPoT6TxfxuNB+UgXl70pHk4WLi+PZFbDhvnqRaz+m2aDHkEah5HZRDWeuSZ26inQ5u9xpHwI
	JPwAedIGeyquu2/61gqad6ADq5bGeryG5EKF7vcu+QScE3HQe6xogywnTr//pyHm0Oo/Bfm2sDM
	Bopsd7jkDmOPLflkdBgU0FGRd4zp7etQzKShKMa8WZTM66Q+pUFRDFFQHWBZFk3UpSC7+4GK8kf
	XCj1rCMgZhSsk
X-Received: by 2002:a17:90b:4c02:b0:3b0:aaa3:ce8c with SMTP id 98e67ed59e1d1-3b5e0692b3fmr1076050a91.14.1796374850731;
        Fri, 04 Dec 2026 01:00:50 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.244])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7843862sm8255173a91.2.2026.12.04.01.00.34
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 01:00:50 -0800 (PST)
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
Subject: [PATCH v12 04/10] riscv: implement preemptible this_cpu read and write operations
Date: Fri,  4 Dec 2026 16:58:52 +0800
Message-Id: <20261204085859.42277-5-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261204085859.42277-1-cuiyunhui@bytedance.com>
References: <20261204085859.42277-1-cuiyunhui@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_010052_022701_2CCE5EA7 
X-CRM114-Status: UNSURE (   5.85  )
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Apply the recoverable per-CPU address handling to read and write
operations so they can remain preemptible across CPU migration.
This avoids the preemption or interrupt masking required by the
generic fallbacks.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 arch/riscv/include/asm/percpu.h | 66 +++++++++++++++++++++++++++++++++
 1 file changed, 66 insertions(+)

diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/percpu.h
index 6fc4cfd6b679e..d46a32c78c5dc 100644
--- a/arch/riscv/include/asm/percpu.h
+++ b/arch/riscv/include/asm/percpu.h
@@ -178,7 +178,73 @@ __percpu_##name##_amo_case_##sz(void __percpu *pcp, unsigned long val)	\
 	(__force TYPEOF_UNQUAL(*__pcp_ptr))op(__pcp_ptr, ##args);	\
 })
 
+#define PERCPU_RW_OPS(load, store, sz)					\
+static __always_inline unsigned long					\
+__percpu_read_##sz(const void __percpu *pcp)				\
+{									\
+	__PCPU_OP_CONTEXT();						\
+	unsigned long val;						\
+									\
+	asm volatile (__PCPU_GPRS_BEGIN(gprs, pcp, off, addr, pcpu_offset)	\
+		load " %[val], 0(%[addr])\n"				\
+		__PCPU_GPRS_END(gprs)					\
+		: [gprs] "=m" (__ti->pcpu_gprs),			\
+		  [off] "=&r" (__off), [addr] "=&r" (__addr),		\
+		  [val] "=&r" (val)					\
+		: [pcpu_offset] "m" (__ti->pcpu_offset),		\
+		  [pcp] "r" (pcp)					\
+		: "memory");						\
+									\
+	return (u##sz)val;						\
+}									\
+									\
+static __always_inline void __percpu_write_##sz(void __percpu *pcp,	\
+				       unsigned long val)		\
+{									\
+	__PCPU_OP_CONTEXT();						\
+									\
+	asm volatile (__PCPU_GPRS_BEGIN(gprs, pcp, off, addr, pcpu_offset)	\
+		store " %[val], 0(%[addr])\n"				\
+		__PCPU_GPRS_END(gprs)					\
+		: [gprs] "=m" (__ti->pcpu_gprs),			\
+		  [off] "=&r" (__off), [addr] "=&r" (__addr)		\
+		: [pcpu_offset] "m" (__ti->pcpu_offset),		\
+		  [pcp] "r" (pcp), [val] "r" ((u##sz)val)		\
+		: "memory");						\
+}
+
+PERCPU_RW_OPS("lbu", "sb", 8)
+PERCPU_RW_OPS("lhu", "sh", 16)
+
+#ifdef CONFIG_64BIT
+PERCPU_RW_OPS("lwu", "sw", 32)
+PERCPU_RW_OPS("ld", "sd", 64)
+#else
+PERCPU_RW_OPS("lw", "sw", 32)
+#endif
+
+#define this_cpu_read_1(pcp)	_pcp_wrap_return(__percpu_read_8, pcp)
+#define this_cpu_read_2(pcp)	_pcp_wrap_return(__percpu_read_16, pcp)
+#define this_cpu_read_4(pcp)	_pcp_wrap_return(__percpu_read_32, pcp)
+
+#ifdef CONFIG_64BIT
+#define this_cpu_read_8(pcp)	_pcp_wrap_return(__percpu_read_64, pcp)
+#endif
+
+#define this_cpu_write_1(pcp, val)					\
+	_pcp_wrap(__percpu_write_8, pcp, (__force unsigned long)(val))
+#define this_cpu_write_2(pcp, val)					\
+	_pcp_wrap(__percpu_write_16, pcp, (__force unsigned long)(val))
+#define this_cpu_write_4(pcp, val)					\
+	_pcp_wrap(__percpu_write_32, pcp, (__force unsigned long)(val))
+
+#ifdef CONFIG_64BIT
+#define this_cpu_write_8(pcp, val)					\
+	_pcp_wrap(__percpu_write_64, pcp, (__force unsigned long)(val))
+#endif
+
 #undef __PERCPU_AMO
+#undef PERCPU_RW_OPS
 #undef __PERCPU_AMO_OP_CASE
 #undef __PCPU_AMO_OPTION
 #undef __PCPU_AMO_OPTION_END
-- 
2.39.5


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
