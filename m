Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57E74606A31F
	for <linux-riscv@archiver.kernel.org>; Mon,  7 Dec 2026 02:39:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2I0Z07Z3;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=cUeI8WPf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:To:From:Reply-To:Cc:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=RVAXJklQPRGTpp2LFVfZ2/rau6crMTaLG6N/u8kIud0=; b=2I0Z07Z3K8eDLxk0smVdqr6Jyz
	DbuXQE4HFiIuVIul4Ew5hQPDW/zESH64Xt5TG5f+tokvnZc1Zia23EUvz9yqUtfEbrP6mho9ldV4f
	rwobdNNCtWQLXHHimeOtFGg0jHm2smIM7DflmrSfsup8b2FwkaQmkKArcZQnV9lJsH1wfN6sSMmMg
	Gy1pWLsneGz/bVMMRB+eoPAfi4ed1HScnzmf01AZp7HFI/2NpcuDMGIshtyiLx2G1XvZXVSAh8cUJ
	ZTrePkdW0DfjJ3kPkqPRAqRnGW23kHbGcoNJocgShZoHiNw++5f4kvwF0MbE7HWIJdMmG/VkyUv2b
	VcYfRHVA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaOcu-00000004RVg-0SFF;
	Mon, 07 Dec 2026 02:38:52 +0000
Received: from mail-dy1-x1334.google.com ([2607:f8b0:4864:20::1334])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaOcq-00000004RRn-0oxC
	for linux-riscv@lists.infradead.org;
	Mon, 07 Dec 2026 02:38:51 +0000
Received: by mail-dy1-x1334.google.com with SMTP id 5a478bee46e88-387486ad5abso4847946eec.0
        for <linux-riscv@lists.infradead.org>; Sun, 06 Dec 2026 18:38:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796611126; x=1797215926; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=yDRq7om2ZeDywF5Nf1ZMuJpiaIkLsBvqYWZkso3B05U=;
        b=cUeI8WPfdP90oq7W9nJr9HKyYUwsbB8CsybjQI5mhocWoSIYHEL0DJd511KPA1MC40
         5Ec3xB+dJmUwQbRjalryKMiT+n9rhgKv90Kc6G0x9PtRNK78kdKBL1YqyWiEQMrQkQPN
         ekG7U0rmEWAcJaH+vPHpdDzro+TNdEy9h5mACUwnKG3gklkwknRuWxydLP5ThcDmIfl1
         3hHSpt97zmh6uOIPvLXY/ovIpD+vSRd0xyPORUNFx/m2N66FNQ3obdIY4t6EgQtmnWMF
         XN2NuSyCcfB9umdBxeBCvG0BpOxHrRUCcRVIbHnFEyx48NiXDDwKFZNWbMWZVfVEKqZg
         qumg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796611126; x=1797215926;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=yDRq7om2ZeDywF5Nf1ZMuJpiaIkLsBvqYWZkso3B05U=;
        b=vtsdpQZZ164UY83SJZb6G7aZ32Js4VhgYhLLveh6oCAATZbR31jHtyzVQTAel4bwiH
         obw+eB3prJS0whSUS62nSf9ROWyPNyBcsdWPYdx//36gqAunjCuVccVjio4VTb91fd7b
         FEQlYC4JB7z4g3BaBT9d/p7+hSLXUul8wf4SPmoj7HVv82fFzrnKf+GOq94rj8UW+Dwd
         YKq5Jnwq0jferyANbRIUBhHiJK98S34Ui34R13KaoxwKeScsdEs75s7eQn3rWw9KDP/p
         v3dpgVTGV7cBQhDIk1QWhKjR1TaQdHgLeGSQUa34lCk9MgVypkV7s6LjkLuU3CEnn1WN
         ihUQ==
X-Forwarded-Encrypted: i=1; AL+hErGDdkfWXVjjD7252ccqW4PnwCcEk8KL7oM1XebmvATo20E5BfB44DxIYloUp0VXpSUebicOjSwuGX6Ghw==@lists.infradead.org
X-Gm-Message-State: AB4q+uFKN3RQxOlZcmEpCe8gIHJ1H/JeJuOoxvthT3its1NR3H6zhBSU
	uHBhKMx4yNKZqUl42hQrRE611jJljw3UB06iKNq5mLA6JbAR7jxpI2UC1hEt/9Z0fos=
X-Gm-Gg: AZFdTZft16i0cSMnd8svtKHPRNDvapNrULGKZ5STgOkeSsZrz0KdaVvcCnEMuZbHhZW
	c6oAYxdas1kDXzv6qgksn/jOA5e2279XCBa6zn/JI4Feb8u2Lw2H2f9zZWLhuq6O34vvOJiZCZZ
	nOzQygZim9vU/niishjGugPeUoELiU5GwurQv6H3lrQN/jo5vdqtyvSqYLp/LVVzTC+Oi4VG15Z
	OBnXR+Oj2Iynd6fsemG8baHWncIEEBNTbgToNqkHR/s17xXaNbT7eNSFTeGmvDff1Q9fNkdR9m2
	fIeDMrup6zS44VxkjZpDzet6Z1BLA7sgGd0mdGDE8oHe1jXTAr/UcO7QxB80ZiWRsuXWTIR7r7H
	Ik3sUGQIWIkOYMMWwgwU/3nvXfMurSyly5X8MLGIt6LwAHs8JD7Z5vnkz+Au9FCl534wu1dfIbB
	sub0jjHGxZKA8B0K0IeDwnGahtpPlaTO6g5KNY4lFZN+8IxD1PnjL7vCJBBb/3GgWeAd8csIDqo
	L+qEYIu4Sf44sxk4c8YRVc3g4CWIPwPEmVkgk8X2utec0xWLQ/ErTQTDoUaoznyAfPhLX4/VztW
	w2zOKg5rYOWr3y/VM3nfN4hDWWO9i5V8IioC9rBl7gED+DV51/ldAATryEn4JJWzLnoX
X-Received: by 2002:a05:7301:424c:b0:386:b801:cd06 with SMTP id 5a478bee46e88-3875223ac41mr8125813eec.40.1796611125967;
        Sun, 06 Dec 2026 18:38:45 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.245])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224895asm36386314eec.27.2026.12.06.18.38.30
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 18:38:45 -0800 (PST)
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
Subject: [PATCH v13 04/10] riscv: implement preemptible this_cpu read and write operations
Date: Mon,  7 Dec 2026 10:35:47 +0800
Message-Id: <20261207023553.4591-5-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261207023553.4591-1-cuiyunhui@bytedance.com>
References: <20261207023553.4591-1-cuiyunhui@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_183848_630397_DAC66E7D 
X-CRM114-Status: UNSURE (   5.29  )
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

Apply the recoverable per-CPU address handling to read and write
operations so they can remain preemptible across CPU migration.
This avoids the preemption or interrupt masking required by the
generic fallbacks.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 arch/riscv/include/asm/percpu.h | 66 +++++++++++++++++++++++++++++++++
 1 file changed, 66 insertions(+)

diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/percpu.h
index 5f5ea62566350..b1ae9dd7f8b27 100644
--- a/arch/riscv/include/asm/percpu.h
+++ b/arch/riscv/include/asm/percpu.h
@@ -183,7 +183,73 @@ __percpu_##name##_case_##sz(void __percpu *pcp, unsigned long val)	\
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
+	_pcp_wrap(__percpu_write_8, pcp, val)
+#define this_cpu_write_2(pcp, val)					\
+	_pcp_wrap(__percpu_write_16, pcp, val)
+#define this_cpu_write_4(pcp, val)					\
+	_pcp_wrap(__percpu_write_32, pcp, val)
+
+#ifdef CONFIG_64BIT
+#define this_cpu_write_8(pcp, val)					\
+	_pcp_wrap(__percpu_write_64, pcp, val)
+#endif
+
 #undef __PERCPU_AMO
+#undef PERCPU_RW_OPS
 #undef __PERCPU_AMO_OP_CASE
 #undef __PCPU_AMO_OPTION
 #undef __PERCPU_8_16_OP_CASE
-- 
2.39.5


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
