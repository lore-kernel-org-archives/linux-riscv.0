Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1E12606A6A9
	for <linux-riscv@archiver.kernel.org>; Fri,  4 Dec 2026 09:02:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gsQf5tl9;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=ksmj+lLI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:To:From:Reply-To:Cc:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=RnqIwvAusbPnaS3flh0+4azyGQ8SgJ58S+rNGQT/IhQ=; b=gsQf5tl9fEQQM5fohy04A/cMRQ
	HLscSYz5ZIdvVC3a2IftoZqloWkG14+rn7q+sYbicsQMLW9wvGxwtNn7r3g0ks1ztnBrjSmCwrLnb
	NtF83eWhN7QSsDgwUQP+WzZ+zzXGTQTeUi116AfpZqqHn30yA+Eyud0t5cTdugFheCs+KQNxWIkZA
	J+WjK9ch+hhQdEOGw03Hanx4sX40EsmBHF2KQzI0IEPYBmAVZbmoLDhxVtoSIIJw2IJXLe1ZzrNzH
	HBdAxBVCzqQBGs8L+hvUWnP2mQIvBO+Fnbi2IujJqq+jL+dA0WVilRmolkLbkYgiCBRroQpzjqCZY
	n+ykSIaQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZPAt-0000000HGWu-3i4i;
	Fri, 04 Dec 2026 09:01:51 +0000
Received: from mail-pj1-x1034.google.com ([2607:f8b0:4864:20::1034])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZPAk-0000000HGRI-0xkC
	for linux-riscv@lists.infradead.org;
	Fri, 04 Dec 2026 09:01:50 +0000
Received: by mail-pj1-x1034.google.com with SMTP id 98e67ed59e1d1-3b413d04c93so491080a91.1
        for <linux-riscv@lists.infradead.org>; Fri, 04 Dec 2026 01:01:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796374901; x=1796979701; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=bB2yNYc3jNAvu/+j3C3eO6i4GKmXt7bVp+ROcxAV+Lo=;
        b=ksmj+lLIC8yUQs6UGOAfExyaMZLer6SCpqgMAby0N3zflqzfHidTrIy+sbwehIhWGd
         h4+q6lwYUXUl+KbKnRkgV3nB8rc43MDhKWSTKVVj091DyMW5olcBaiRaVZi0eXNGoLVI
         MdFHwAvijyfVZ5v0WRi9v/XE6h3sO6wNf8IYQkvja4zn74IcOjwnQV+qKQQvWGZIcxCH
         Mhz2bcHr1WcFf1wNFF6xKm5EEbdDMTcvm3vt1gOX1NPlx7bJcmPQreuEaaWgNTN3l6lC
         h6MO7ocXqc7Se2+eKx51tSJoKfnUaQ/0ZT8C2k+x99Zu8FwXcE2v5x/530EFOc76NpVF
         pcrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796374901; x=1796979701;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=bB2yNYc3jNAvu/+j3C3eO6i4GKmXt7bVp+ROcxAV+Lo=;
        b=KW0n2DYVtzJSnYr6zWPj+D7xZKAkFpb0VJUVhtnqe0h0WRahAxYrfLFxZadM+2ODRp
         GoSlSNSJZp6S+n0C8IMjhxY/Id1W1z1rnDJNwQ6lsg4dAw+6VgPiDTbFEdA1h7HyL79U
         RfFfQASDPNQT4JTg89ymmiMTAg2DnniB2tUuSZxaJcwIa3ek5cNS5WAceAkylQQxgNF0
         0G2Gk7N7udZ+yhNfLsUMxkEK58zwE05bswzKQ1VCtKA0Ln5YefgORLKws2ImOl1l8p3w
         Zvs8QWtbKeZ14YFRArWI3rGm9PAE2lOVGOxz1IRrQKQk4D7LGSqv4e3kcno82WCDPSf8
         EHjQ==
X-Forwarded-Encrypted: i=1; AL+hErF0BAtLcKPkj1JiLODvTsm7H5bpP/uvm4gncPwZ0I6fStz9xTP3Kok6eU1tAjoK9vOuVqMyaJYh9m9tjA==@lists.infradead.org
X-Gm-Message-State: APuU4Z8AfvZdB2ZQ3NVIsybXypjOCXZ0d5It+m74PiF87yuOVIZZS8Ul
	T14/HLHIyz4rwHd2bMBOpglkBXo1AIPNWsU2Wn4z8H/bzkJb071FbOmpoa2/KFJx3aI=
X-Gm-Gg: AZFdTZfyrr6gxTenXX+nRo8OtLBYRQaF/uxJhyJaZ0zfpOZtPEk0SzaMUoHFSQmcX/U
	vkRen7XiRpB0/98OVZb7QpkTrcDqGErTNnG+6XTeYcerg2bA+ZHo7PUyDZ6aZtUINARs90kUmuK
	4AhScBScjKhIqLEnc5zKNtXvYGMAejdb8ut06IfwnEMjg7Bs7nbuoGEF7NtY6A43fxahALi+scX
	zvHwrxwlDm+x263i4WfI2H7gD25r4D7Kfu71n5AQ8JTlr3+JVLE+gdO3kDGso/CSBPeV4gm4KfO
	jAIpkmR8ViuYlYY7eYMW54jucgvD3qnPUGpmBv1YaG6EZ/fRMIfHPckaCExhVVD/BDiPjzBEqky
	Qg7yxYC31OcJ6zHva4dZZ0LZ0B30vEQVs89AofzlSKUp8s3CKe2cmsdQ8bkw+1VQ9sHP/aJMv7e
	pGCSybx2d/XqSjBckkKk3A68ylkKJ2xe+cAoZrqP2/WCxxSo7UqvfG//6zWMgNjO654/dk5P6QH
	fwMSYXVBf/Yzd2AYtV5EU/FWCMUGgKWK4HjeG+4wIIENoj5AWbj974v8HAz+RQ/VfrYa6v+dgl9
	8HSTfmE8UVbPNsgVJZlYJW73d8noZ+wqG4qpdFScJCPFKDpyQH2gDJmiQ1jxcUDOfF0E
X-Received: by 2002:a17:90b:3d8d:b0:3b4:e19:e127 with SMTP id 98e67ed59e1d1-3b5e06be122mr1250230a91.63.1796374901041;
        Fri, 04 Dec 2026 01:01:41 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.244])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7843862sm8255173a91.2.2026.12.04.01.01.24
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 01:01:40 -0800 (PST)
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
Subject: [PATCH v12 07/10] riscv: implement preemptible this_cpu xchg operations
Date: Fri,  4 Dec 2026 16:58:55 +0800
Message-Id: <20261204085859.42277-8-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261204085859.42277-1-cuiyunhui@bytedance.com>
References: <20261204085859.42277-1-cuiyunhui@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_010144_525706_B47FE334 
X-CRM114-Status: UNSURE (   7.32  )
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

Apply the recoverable per-CPU address handling to exchange operations.
Use the shared AMO implementation for native-width and Zabha exchanges
to avoid generic interrupt masking. Provide an LR/SC fallback for subword
exchanges when Zabha is unavailable.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 arch/riscv/include/asm/percpu.h | 70 +++++++++++++++++++++++++++++++++
 1 file changed, 70 insertions(+)

diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/percpu.h
index f67dc601287eb..a6eb16cf2849c 100644
--- a/arch/riscv/include/asm/percpu.h
+++ b/arch/riscv/include/asm/percpu.h
@@ -240,6 +240,63 @@ __PERCPU_8_16_OP_CASE(and, 16, .h, &)
 __PERCPU_8_16_OP_CASE(or, 8, .b, |)
 __PERCPU_8_16_OP_CASE(or, 16, .h, |)
 
+#define __PERCPU_XCHG_AMO_CASE(sfx, sz)					\
+static __always_inline unsigned long					\
+__percpu_xchg_case_##sz(void __percpu *pcp, unsigned long val)		\
+{									\
+	u##sz ret;							\
+									\
+	__PERCPU_AMO("amoswap" #sfx, "a", ret, pcp, (u##sz)val);	\
+	return ret;							\
+}
+
+__PERCPU_XCHG_AMO_CASE(.w, 32)
+#ifdef CONFIG_64BIT
+__PERCPU_XCHG_AMO_CASE(.d, 64)
+#endif
+
+#define __PERCPU_8_16_XCHG_CASE(sz, sfx)				\
+static __always_inline unsigned long					\
+__percpu_xchg_case_##sz(void __percpu *pcp, unsigned long val)		\
+{									\
+	u##sz ret;							\
+									\
+	if (IS_ENABLED(CONFIG_RISCV_ISA_ZABHA) &&			\
+	    riscv_has_extension_unlikely(RISCV_ISA_EXT_ZABHA)) {	\
+		__PERCPU_AMO("amoswap" #sfx, "zabha", ret, pcp,		\
+			     (u##sz)val);				\
+		return ret;						\
+	}								\
+									\
+	__PCPU_OP_CONTEXT();						\
+	const u32 field_mask = PERCPU_8_16_GET_MASK(sz);		\
+	const unsigned long shift = PERCPU_8_16_GET_SHIFT(pcp);		\
+	const u32 mask = field_mask << shift;				\
+	const u32 new_field = (val & field_mask) << shift;		\
+	void __percpu *pcp32 = PERCPU_8_16_GET_PCP32(pcp);		\
+	u32 old, new, rc;						\
+									\
+	asm volatile (__PCPU_GPRS_BEGIN(gprs, pcp, off, addr, pcpu_offset)	\
+		"0: lr.w %[old], 0(%[addr])\n"				\
+		"and %[new], %[old], %[inv_mask]\n"			\
+		"or %[new], %[new], %[new_field]\n"			\
+		"sc.w %[rc], %[new], 0(%[addr])\n"			\
+		"bnez %[rc], 0b\n"					\
+		__PCPU_GPRS_END(gprs)					\
+		: [gprs] "=m" (__ti->pcpu_gprs),			\
+		  [off] "=&r" (__off), [addr] "=&r" (__addr),		\
+		  [old] "=&r" (old), [new] "=&r" (new), [rc] "=&r" (rc)	\
+		: [pcpu_offset] "m" (__ti->pcpu_offset),		\
+		  [pcp] "r" (pcp32), [inv_mask] "r" (~mask),		\
+		  [new_field] "r" (new_field)				\
+		: "memory");						\
+									\
+	return (old & mask) >> shift;					\
+}
+
+__PERCPU_8_16_XCHG_CASE(8, .b)
+__PERCPU_8_16_XCHG_CASE(16, .h)
+
 #define this_cpu_read_1(pcp)	_pcp_wrap_return(__percpu_read_8, pcp)
 #define this_cpu_read_2(pcp)	_pcp_wrap_return(__percpu_read_16, pcp)
 #define this_cpu_read_4(pcp)	_pcp_wrap_return(__percpu_read_32, pcp)
@@ -292,12 +349,25 @@ __PERCPU_8_16_OP_CASE(or, 16, .h, |)
 	_pcp_wrap_return(__percpu_add_amo_case_64, pcp, val)
 #endif
 
+#define this_cpu_xchg_1(pcp, val)					\
+	_pcp_wrap_return(__percpu_xchg_case_8, pcp, (__force unsigned long)(val))
+#define this_cpu_xchg_2(pcp, val)					\
+	_pcp_wrap_return(__percpu_xchg_case_16, pcp, (__force unsigned long)(val))
+#define this_cpu_xchg_4(pcp, val)					\
+	_pcp_wrap_return(__percpu_xchg_case_32, pcp, (__force unsigned long)(val))
+#ifdef CONFIG_64BIT
+#define this_cpu_xchg_8(pcp, val)					\
+	_pcp_wrap_return(__percpu_xchg_case_64, pcp, (__force unsigned long)(val))
+#endif
+
 #undef __PERCPU_AMO
 #undef PERCPU_RW_OPS
 #undef __PERCPU_AMO_OP_CASE
 #undef __PCPU_AMO_OPTION
 #undef __PCPU_AMO_OPTION_END
 #undef __PERCPU_8_16_OP_CASE
+#undef __PERCPU_XCHG_AMO_CASE
+#undef __PERCPU_8_16_XCHG_CASE
 #undef PERCPU_8_16_GET_SHIFT
 #undef PERCPU_8_16_GET_MASK
 #undef PERCPU_8_16_GET_PCP32
-- 
2.39.5


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
