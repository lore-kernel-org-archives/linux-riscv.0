Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12D50606A322
	for <linux-riscv@archiver.kernel.org>; Thu,  3 Dec 2026 13:56:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IdXWc26Y;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=W/XRsQE1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:To:From:Reply-To:Cc:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=PHdJzv7xiJmfD6pyPadD3pTbgIZpJm8Vj4sp6VJeoOE=; b=IdXWc26YQMuxgfAWUxAMwsW8zu
	+wWkzjWyY7+WAZb5u2ETLbV9kvrS5J10CqxkW9H6wyqEPY5Y9VYH/HMb4vzFQr/f/ry0JycBk0Lr3
	isnAo3H6HYXAM3UXnUBKPWJfUBQrp9p8CsywAwdyGvSuc0NN0QeX7xyvKlHvAQDaW6fyqJPGtjbxf
	aV5XUUhT8o5DI+RbqrYqY6Lksm592YkbVVx/NT5Faphv7garXiwoYVeFbieEVJPhatn2fNFphJZ6g
	uqqR43MmTCQApTlZvC0GNnHDrQ5OJsCcmCrg32o4llAhIgC9zhphu6tGhHWzEnjaANof+Ux0iSRrk
	TtiUhBIA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ7IV-0000000EpRl-2g6D;
	Thu, 03 Dec 2026 13:56:31 +0000
Received: from mail-pf1-x431.google.com ([2607:f8b0:4864:20::431])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ7IS-0000000EpQA-0nVr
	for linux-riscv@lists.infradead.org;
	Thu, 03 Dec 2026 13:56:29 +0000
Received: by mail-pf1-x431.google.com with SMTP id d2e1a72fcca58-8a052aff9e9so10252709b3a.0
        for <linux-riscv@lists.infradead.org>; Thu, 03 Dec 2026 05:56:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796306187; x=1796910987; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=wY+cVPhkd+8ku1/q5wSOwLSdgTc9jxisiih1/dyJ50U=;
        b=W/XRsQE1adMrMXFfMiPy7YgO1SI6iPERBx96XglElvZfXv7EYLMOY3zSEkWGDINtiP
         YJjSQTBHcmNgOWgxHgJ0WX4uoQtWJOKNm7iYqdCjO6MkB26VG3lGpEczHZLVdu9p+GsB
         RdplCrCIHcAO/6qzLZs4jM+nP8hgElFqDb85vY3j7u99o6i0GNlZVD+vAw2opjS/UxkC
         RbvwQU6vTAzNuzpviKhRZBaiohnH6IXZ3MxzsxrnGAzc83hB1UcLa5Pw12yZrFj4lIkf
         nk89AtaMBKVGjROUMQsfZXYeC5mOzhjZ69m9vWrvUNEjs5bqOICsz9zgBp4m4NrrcESA
         GU4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796306187; x=1796910987;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=wY+cVPhkd+8ku1/q5wSOwLSdgTc9jxisiih1/dyJ50U=;
        b=l7Of/H+Chfq93P/7IbxLZOJOWSt9zaV5yVDbHLx1tDtgrSsTx5Z9EHeNNGIQlJEZfn
         F2pJtqDuUBJyZ/mIojIZhtMa0mCf/sDg5RY5kOlLD/vCxT77ZTQtfJcPAsnmYmtr5dWV
         ZHZaLdDN14l7CROtdA6kCEaEcEV/0IjmvzTpcuPDjPEHXldMklLIHzZWLK9tPTyUoAbr
         OzCubZe1KsXnb5rlM062Gv487Twa9+6vDpbQlcCsFRHJIaHJeO05i3j3qjpKYU8Shvdx
         x4M7cfz8LghzqUz2o3AszuOlM2xhcUioIGgTNGvkou6M+4ARxUJFOKtmKX5nIZtaykEw
         9GOw==
X-Forwarded-Encrypted: i=1; AL+hErERy3MTdKbjdMYOYldtKFXgU9aLdqzNkXJtxelFa6rwLRP4gbDtWZKJ/YtJxtkM9Y2UmXs1yXD5jWMM0Q==@lists.infradead.org
X-Gm-Message-State: APuU4Z9JWH8ZxhjHQzinMqrVxSfTYpYN5wQKHcCTfj/CE4kIJCn3+s57
	EsTfrr/VodS5SW7R/w1Ncuplt2gViX+2sPCodUgSl7l5l0NUDybr1uuwkOIWplWNf4s=
X-Gm-Gg: AZFdTZdqViGw4dNyCiHvso8ypNYMV5lARvZ597trGv/k2FnjldHaUV5Yy+1MplxMJuA
	OZIdZzJtZwCxymds0fnBsUEAHFCEJCHM3nWF6147XPiqUH6zGb/PmfMDCfESgW6S0P0xb3/sx8Y
	pc0AATXgZHXbklPZnbdKgs8TCx+GshbgiEWo5x06RWvlYlX+LMmCtJJUD/2U+VfVmy3Gj7TrXHD
	Ps2tzB4CYA62d78CWNaCxyVhLjlGKq5zCNxfp6Ul09PKaDldqZ0dtt6AEHHwEhiBIeSzu1W9iaR
	rsCgRkN2zcIVetdBuSAkAxEPdFLYEL26QUWmIevLQGgPiKM7rxF9kH4drJy9KdT4ENe5fnvyW5p
	T4El+KNmvihBm27EeF1UgPrnsU3QIx37SLSDWN27cVH+TcEAZATtCJL4X1Hp++YiWMr81jNGUWr
	D63788b20EjW7Va9CfCLV7A+OnDo+VO7IV4wgf6yK0mr19D5Uh1krh+G7WgrbZ6U80VO1rlaBM0
	j4F7FZdzPJL+pztDltK0VXZYDlAf/GjG9BDyPKN9yzO0z5I4VOy0CctTVctDb0Hec+qSwoRZCut
	6cgl8M4jCxHXWzE5dgXmO7Xhmw5w0f6e4OkH8vuy58OfqVViFoNB48b4nn90+NO/S0Qv
X-Received: by 2002:a05:6a21:328b:b0:40d:5157:feda with SMTP id adf61e73a8af0-40d515808e1mr19546426637.3.1796306187148;
        Thu, 03 Dec 2026 05:56:27 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.244])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e4aca2sm23807023b3a.32.2026.12.03.05.56.10
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 05:56:26 -0800 (PST)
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
Subject: [PATCH v11 04/10] riscv: implement preemptible this_cpu read and write operations
Date: Thu,  3 Dec 2026 21:53:22 +0800
Message-Id: <20261203135328.32990-5-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261203135328.32990-1-cuiyunhui@bytedance.com>
References: <20261203135328.32990-1-cuiyunhui@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_055628_232151_4567FAD3 
X-CRM114-Status: UNSURE (   5.74  )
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

Apply the recoverable per-CPU address handling to read and write
operations so they can remain preemptible across CPU migration.
This avoids the preemption or interrupt masking required by the
generic fallbacks.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 arch/riscv/include/asm/percpu.h | 66 +++++++++++++++++++++++++++++++++
 1 file changed, 66 insertions(+)

diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/percpu.h
index a5ceedc934b54..cd88618889494 100644
--- a/arch/riscv/include/asm/percpu.h
+++ b/arch/riscv/include/asm/percpu.h
@@ -176,7 +176,73 @@ __percpu_##name##_amo_case_##sz(void __percpu *pcp, unsigned long val)	\
 	(TYPEOF_UNQUAL(*__pcp_ptr))op(__pcp_ptr, ##args);		\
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
+		__PCPU_GPRS_END("%[gprs]")				\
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
+		__PCPU_GPRS_END("%[gprs]")				\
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
+	_pcp_wrap(__percpu_write_8, pcp, (unsigned long)(val))
+#define this_cpu_write_2(pcp, val)					\
+	_pcp_wrap(__percpu_write_16, pcp, (unsigned long)(val))
+#define this_cpu_write_4(pcp, val)					\
+	_pcp_wrap(__percpu_write_32, pcp, (unsigned long)(val))
+
+#ifdef CONFIG_64BIT
+#define this_cpu_write_8(pcp, val)					\
+	_pcp_wrap(__percpu_write_64, pcp, (unsigned long)(val))
+#endif
+
 #undef __PERCPU_AMO
+#undef PERCPU_RW_OPS
 #undef __PERCPU_AMO_OP_CASE
 #undef __PCPU_AMO_OPTION
 #undef __PCPU_AMO_OPTION_END

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
