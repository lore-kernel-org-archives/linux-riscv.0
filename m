Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A333606A6A5
	for <linux-riscv@archiver.kernel.org>; Mon,  7 Dec 2026 02:40:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QslW84E6;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=Lk1K1b6B
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:To:From:Reply-To:Cc:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=FISyq+LnQvr547FBN+SZZbSNqsGuKyBOhgekQc2IPyY=; b=QslW84E67hifll3H6tcMRtPN7t
	oIGvqpCrcTeAoWdmcOv7GnAOVIf7T+V7Obykfrree/Z2EK9LRoxNUsWuYK3V/93e3ExTGpKyo5jBd
	4x4hdFJ49zBMQKnS4AGKDBTdG74dalrBJPnypMZiATawEBifvfS5OVboTAyPa8oGx+PNwIKrHXzjW
	GZjlcLGkm2ugDUjd4F/ikleWR9Ip4bVzj/Ye+0F5zBcvLbcop4CyikhFrOZSCW0NBXW+JVO1TmlXn
	G335uoLrdRUaylnJ6t2mM5uKNmQrz72D7P7l5uxV2nFpP8jcO/cSNoj1M56Bx5jy5w0FQ6iGPExqu
	xdD2OjIg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaOeD-00000004S7b-25XB;
	Mon, 07 Dec 2026 02:40:13 +0000
Received: from mail-dy1-x132e.google.com ([2607:f8b0:4864:20::132e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaOe9-00000004S4X-2ug3
	for linux-riscv@lists.infradead.org;
	Mon, 07 Dec 2026 02:40:12 +0000
Received: by mail-dy1-x132e.google.com with SMTP id 5a478bee46e88-385d8a00598so3999900eec.1
        for <linux-riscv@lists.infradead.org>; Sun, 06 Dec 2026 18:40:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796611207; x=1797216007; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tYKLvDe2ra4KSkJd/FvRetPzHpTLbtLVmIFebOGCXcQ=;
        b=Lk1K1b6BjHfFiOD6vM7qYm6OJuINy95yYgEQfeirEdAHcUlTOonGXNquxAbZbnBBDm
         BtnRPqTq6MuNwtlRY0GJz/oTJksziE5IG38JZNrTEzEa3PJcTwV9dj4d1+04WCl5Pv/J
         OYxUNhBc0rOGKGTWPULhiC2Ej0lO7zsi+rVxa3iuj+wPKbLj03AW+ouCKjvZQDQuMkqA
         rAv7kXPOlZZhUdMS20dLM/oqW0A87LFQ/28EvhoWu1hM1JzN3See+UJ8PFHX6Qb/IX+P
         RzUXa/a/4HaCoxAkIogc9W9cxdSgyicaePNLushx7JQRl12QFsT3BVwFwwqbGeKrqFU1
         XFsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796611207; x=1797216007;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=tYKLvDe2ra4KSkJd/FvRetPzHpTLbtLVmIFebOGCXcQ=;
        b=fK5G5hMi0fL2vTENeysmxhCpeKfyeaSH24UV50Fvu28xbsPLS2eTY852t/rrxQvxlL
         1JcSxary0v0Y3aC0fQI2S+HVTwOu4+vBIGj5RVif9l1BCFNz354+mZf6Tm+QEDoaxDwI
         RW7KNPbR+YR6RwqiKAbi8ubVaVW3gpjDn01beWO/ydAr9Yv1aVLNtN7WQ4sZcbQXdV46
         /gJY7Cp34aPbqqlG0hNQU/Egq9Z6X/SNKVm0t/CaQ8E8TnqL/fT0ZNb+SRbhCzlzYhXU
         G6XCtbrwu5HaCcKEk3mNSEFenMLAqwLW0yVH8p+u/Vxi+AXHWmc2M2eL81L8Exh2LNE0
         tt6w==
X-Forwarded-Encrypted: i=1; AL+hErH5qU30hB6vNadcCH8AbiWX1qSq4J4td0WaIkX4WPPbS+V/pXs9fM9dvnriCrlEsU4ozrn42jQeyMo40w==@lists.infradead.org
X-Gm-Message-State: AB4q+uHp0IW1sUP649a+jrmCrBxmly5vgxBX50LbmI45Zn8FD+MpXX2f
	HUNBWJRM6geF9UgHUTk7eMduydajkJvS15x/NRRwck8fJBmzFVqGaAyHqJrocRcqIO4=
X-Gm-Gg: AZFdTZcwDIm8d024js9wq+HrU1pbnO4ARo4iF/tPo5HrlzoQrvcpVdlippAuMGGDY24
	0ODLP63EGb66R8jDqIxmXTMN9DRjOIgtow29l1cxYzAtF/K6EnADN7MYMO3nk5cYNv9cPS424+C
	Dq5yIaZhG1ozDlZIzFyoQ2kD1UfRDqeVlJStXS95WKBHfyAR7skC9bV7Ckh4m86wZ7KxHfnDNvB
	cGX4+6R7VjACX0nXB9bwEmQ5PgwdB49N2DO0TkW++HlMEmy5FOjh7oMKc8Uzp0KuD0AQ3vqwyXH
	cOm/VZyGjb2iBbSZLQPehf7RW1ymrA1bk9RgWOwYlmeL60ziambmZrFUsoTzRJs4Zi2nHWAqFAE
	uB5iJh6f9YuIPmjXQkOPnVwd+T557IBMV3v0kafYrqZvjhLNJQ/Ozsq4msebJ0hO0PghsIPHLWl
	eMgeOOLxszpNO/mZCp3yjfRZna/3OKFHANa3ZHTwLBjo5DX5F0TaTjQcwKuwSdPhzAuoUnuOBwS
	4Iekg+o454RHmNM1+Zlup/HqYmumd+P2nK+Th8ngrE0OVCwB+wGibSNyXB9xwboNddydIoyH6wd
	oADhAY3yac3nw+fC7m67jrSne/r0L/qF52OYAevHVs3hTChs0q56mTzrQy7NDMa9pPSO
X-Received: by 2002:a05:693c:8116:b0:373:5561:8d06 with SMTP id 5a478bee46e88-3875220dd6dmr10308143eec.37.1796611206390;
        Sun, 06 Dec 2026 18:40:06 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.245])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224895asm36386314eec.27.2026.12.06.18.39.50
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 18:40:06 -0800 (PST)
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
Subject: [PATCH v13 09/10] riscv: implement preemptible this_cpu cmpxchg128
Date: Mon,  7 Dec 2026 10:35:52 +0800
Message-Id: <20261207023553.4591-10-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261207023553.4591-1-cuiyunhui@bytedance.com>
References: <20261207023553.4591-1-cuiyunhui@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_184011_130240_A61C0AFA 
X-CRM114-Status: UNSURE (   6.93  )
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
 arch/riscv/include/asm/percpu.h | 49 +++++++++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)

diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/percpu.h
index fc8b0c69e13f4..275abdd1c5a76 100644
--- a/arch/riscv/include/asm/percpu.h
+++ b/arch/riscv/include/asm/percpu.h
@@ -397,6 +397,38 @@ __percpu_cmpxchg_case_##sz(void __percpu *pcp, unsigned long old,	\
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
+		__PCPU_GPRS_END(gprs)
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
+#endif
+
 #define this_cpu_read_1(pcp)	_pcp_wrap_return(__percpu_read_8, pcp)
 #define this_cpu_read_2(pcp)	_pcp_wrap_return(__percpu_read_16, pcp)
 #define this_cpu_read_4(pcp)	_pcp_wrap_return(__percpu_read_32, pcp)
@@ -476,6 +508,23 @@ __PERCPU_8_16_CMPXCHG_CASE(16, .h)
 #define this_cpu_cmpxchg64(pcp, o, n)	this_cpu_cmpxchg_8(pcp, o, n)
 #endif
 
+#ifdef system_has_cmpxchg128
+#define this_cpu_cmpxchg128(pcp, o, n)					\
+({									\
+	__auto_type __pcpu_cmpxchg128_ptr = &(pcp);			\
+	u128 __pcpu_cmpxchg128_old = (u128)(o);				\
+	u128 __pcpu_cmpxchg128_new = (u128)(n);				\
+									\
+	system_has_cmpxchg128() ?					\
+		__percpu_cmpxchg128_case(__pcpu_cmpxchg128_ptr,		\
+					 __pcpu_cmpxchg128_old,		\
+					 __pcpu_cmpxchg128_new) :		\
+		this_cpu_generic_cmpxchg(*__pcpu_cmpxchg128_ptr,		\
+					 __pcpu_cmpxchg128_old,		\
+					 __pcpu_cmpxchg128_new);		\
+})
+#endif
+
 #undef __PERCPU_AMO
 #undef PERCPU_RW_OPS
 #undef __PERCPU_AMO_OP_CASE
-- 
2.39.5


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
