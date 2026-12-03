Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3532606A32C
	for <linux-riscv@archiver.kernel.org>; Thu,  3 Dec 2026 13:57:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kYZ4mR9a;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=PNu2YHnw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:To:From:Reply-To:Cc:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=pJuybsCBco3JnhIkH4alZEm9S8i0GftJqEhx+VJK4ew=; b=kYZ4mR9aDSipwAgpPmGjMOGt7Z
	Nk4X2XqUuTQ0T/X5sbmtne//HTysNRJ+m17h2oGTiZciTZUtV21lY56IDqh3HDBKQPGwMt7/ap+EF
	PeBfAHbinF3Vc061ayQ9hS1CXnaIdImPBzalDlf/awYBIeExveJ/2vjscacFqpa8oUhOhnhWrp5gG
	+l1no7d+43utf7/DDI7M5AJAfXuV3ccS3KYNS8hnBxbT4r2FXPeQJTAHWGWlrLsRUVPD9ks7EpiDF
	JMmgu101dwvFMyLWydIkjert65u+YGH9TPczaACrKNY2XiGCCIxjIoT+ye2yuye8mbA7+MlTTCjU2
	M25qfKHQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ7Im-0000000EpZv-34DW;
	Thu, 03 Dec 2026 13:56:49 +0000
Received: from mail-pg1-x52f.google.com ([2607:f8b0:4864:20::52f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ7Ij-0000000EpYN-2VHx
	for linux-riscv@lists.infradead.org;
	Thu, 03 Dec 2026 13:56:47 +0000
Received: by mail-pg1-x52f.google.com with SMTP id 41be03b00d2f7-cdece95eca4so3153221a12.1
        for <linux-riscv@lists.infradead.org>; Thu, 03 Dec 2026 05:56:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796306205; x=1796911005; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=3EC8n9xv81a5pvCkA6n8xjKUjUhx2vN8/fGE7IrAyBo=;
        b=PNu2YHnwXLT8fRFpC4FtMi+ICByH52TmjDnvJfWj+6YrB2VPuSVNNbGhM4VE0qTTRN
         fRkO/zjwq6hbh67yhthry/ExXKLu3kw1Cx1qIRKl4P8YKIM51Zm/HiP0GiTBaJohaVKh
         Ea2sr46HB1Fa7ZgS6MxDRS1Qmq5eMKIWg5mIuD6s3/V08MeGkzDJyoko8AAbK3qJsVCc
         k7kZEw+FmYauHzEKz2/IA7B5vv3lzFFPqhg9vtDhHyJksEE4L1hw1qchYPMl7/ZXNlIO
         z/ldg4OMrTM1BSoFOOuSmrtF8frHqZcfppg6SYcgjpHV2d40gSyRxwLyxjR0ocRuaG6y
         O3Ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796306205; x=1796911005;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=3EC8n9xv81a5pvCkA6n8xjKUjUhx2vN8/fGE7IrAyBo=;
        b=nHFbTjMJqN6ILSTre+CseUFtPc3ChEY29x3JhCr6RUV6HN4EtSQtf8w2nUpbrvqhUv
         ytUhLO7U+9ozoL2ejDI7XvXx9ZBbPludHCgMVvwLPZStfwH4irbb0wXdTwiJNfTzM1uP
         tE2JJzlmkC8Cr3I4nP2g7/MczO2rOqfAbYTW+BdNIqkaprg2Yg+rQMiKflKpmKqX+c0d
         Se84OzI0uPCaLsZIw9EB+3bwYeb3MorsXr1IXXewdmFSJ8yFmVifZ/NfEs4OIBtvFWsp
         W1wg/WpDPxGaJryTypbrJGpKaYWI3DBlkbuxl8jmU2JmXvw59mspSSbFYngUGOOFLKmu
         y1bg==
X-Forwarded-Encrypted: i=1; AL+hErGvJkLhrbSVNqPmXvN1P50fwSQ1HMn7dXQAUS9BLS3TEWPiTPioIU/lsLLu4OYe5N2EbslEfVNgWT1BjA==@lists.infradead.org
X-Gm-Message-State: APuU4Z8KCv0FqIda63wFqjBb4wXCodPFyeTLGJbRPKP0KAORrDZVvkkq
	1AqukrKu87Q9tW03o+iDUZAYOcOedVksK2cj5XLAGyfBD/57nEsZShFZxCTwDmgg3MU=
X-Gm-Gg: AZFdTZdAHeSFVusnpUUOvivq4//9zdAXOAy9IDzR/gPh1+ldNKEKa8EoHakPJyOJEP4
	p4DMWFYAdiZb9kNeBQ+zaEeG98QcYvQWpeodDb400r8cbb2OfdPt4U8543EiZbNvkVogQsJo90Y
	63WxUUzmYZW0b5fijLZg/yTwbBkfWM8OuUyBjYvrpJUwrLfdH6VndEz+qble8GEze+Kf7B1InyI
	ctuwzTwynYXPzaTDzyTBhE3bYbvqoaHucmNSPcwqROjFLgImdWIoDwEAB/NKLBCYDFLml1I1Gnu
	eukZS4w5Ou6mOPQQ4AQLGUR3Cgyc6W7T+UecqY2rZgO01pbVJyi6Z6txlEHg4NM4GuRyZIimbIc
	eMQjJdejQLNjvin8mQM7gqIYzk9kIRiURPmbABhFbscXUmWUF4EELhNUpNvlJ+LO9GG4fItoFi0
	LiPJ0m8+S7K94vGq3gcGWOMQ+zI+cibX6rjic+61OXXBBbK9rTN2GW6Lyid4MyWcYLJuQNOqiYQ
	xqwHfBj6JVUPmrmLeqvyhk+VH7EKD3d2r+ilYrBorLorkz7qvhrfwf57i38ujcHdyMrpQbpDTz4
	1aulpT2+A+Q0mJMA2bH2ovgi3WsJ01CoZdWfSATYsC22PT/8NgrIdl8kbSB7NGKopcvlS5RoxlG
	f/eMCLonpd3H70g==
X-Received: by 2002:a05:6a20:a10e:b0:3d3:adbf:7781 with SMTP id adf61e73a8af0-4014c94a78bmr45960052637.22.1796306204649;
        Thu, 03 Dec 2026 05:56:44 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.244])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e4aca2sm23807023b3a.32.2026.12.03.05.56.27
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 05:56:44 -0800 (PST)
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
Subject: [PATCH v11 05/10] riscv: implement preemptible this_cpu void RMW operations
Date: Thu,  3 Dec 2026 21:53:23 +0800
Message-Id: <20261203135328.32990-6-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261203135328.32990-1-cuiyunhui@bytedance.com>
References: <20261203135328.32990-1-cuiyunhui@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_055645_639731_7CC6F8B7 
X-CRM114-Status: UNSURE (   5.19  )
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

Apply the recoverable per-CPU address handling to addition and bitwise
AND/OR operations. Use the common RMW helpers through the void wrapper
to make the updates atomic against interrupt handlers without masking
local interrupts or disabling preemption.

Link: https://lore.kernel.org/r/20260826010748.zphu3wh2hlm4t4o2@offworld
Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 arch/riscv/include/asm/percpu.h | 38 +++++++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)

diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/percpu.h
index cd88618889494..e39210ddd5026 100644
--- a/arch/riscv/include/asm/percpu.h
+++ b/arch/riscv/include/asm/percpu.h
@@ -221,6 +221,23 @@ PERCPU_RW_OPS("ld", "sd", 64)
 PERCPU_RW_OPS("lw", "sw", 32)
 #endif
 
+__PERCPU_AMO_OP_CASE(add, 32, .w, +)
+__PERCPU_AMO_OP_CASE(and, 32, .w, &)
+__PERCPU_AMO_OP_CASE(or, 32, .w, |)
+
+#ifdef CONFIG_64BIT
+__PERCPU_AMO_OP_CASE(add, 64, .d, +)
+__PERCPU_AMO_OP_CASE(and, 64, .d, &)
+__PERCPU_AMO_OP_CASE(or, 64, .d, |)
+#endif
+
+__PERCPU_8_16_OP_CASE(add, 8, .b, +)
+__PERCPU_8_16_OP_CASE(add, 16, .h, +)
+__PERCPU_8_16_OP_CASE(and, 8, .b, &)
+__PERCPU_8_16_OP_CASE(and, 16, .h, &)
+__PERCPU_8_16_OP_CASE(or, 8, .b, |)
+__PERCPU_8_16_OP_CASE(or, 16, .h, |)
+
 #define this_cpu_read_1(pcp)	_pcp_wrap_return(__percpu_read_8, pcp)
 #define this_cpu_read_2(pcp)	_pcp_wrap_return(__percpu_read_16, pcp)
 #define this_cpu_read_4(pcp)	_pcp_wrap_return(__percpu_read_32, pcp)
@@ -241,6 +258,27 @@ PERCPU_RW_OPS("lw", "sw", 32)
 	_pcp_wrap(__percpu_write_64, pcp, (unsigned long)(val))
 #endif
 
+#define this_cpu_add_1(pcp, val)	_pcp_wrap(__percpu_add_amo_case_8, pcp, val)
+#define this_cpu_add_2(pcp, val)	_pcp_wrap(__percpu_add_amo_case_16, pcp, val)
+#define this_cpu_add_4(pcp, val)	_pcp_wrap(__percpu_add_amo_case_32, pcp, val)
+#ifdef CONFIG_64BIT
+#define this_cpu_add_8(pcp, val)	_pcp_wrap(__percpu_add_amo_case_64, pcp, val)
+#endif
+
+#define this_cpu_and_1(pcp, val)	_pcp_wrap(__percpu_and_amo_case_8, pcp, val)
+#define this_cpu_and_2(pcp, val)	_pcp_wrap(__percpu_and_amo_case_16, pcp, val)
+#define this_cpu_and_4(pcp, val)	_pcp_wrap(__percpu_and_amo_case_32, pcp, val)
+#ifdef CONFIG_64BIT
+#define this_cpu_and_8(pcp, val)	_pcp_wrap(__percpu_and_amo_case_64, pcp, val)
+#endif
+
+#define this_cpu_or_1(pcp, val)		_pcp_wrap(__percpu_or_amo_case_8, pcp, val)
+#define this_cpu_or_2(pcp, val)		_pcp_wrap(__percpu_or_amo_case_16, pcp, val)
+#define this_cpu_or_4(pcp, val)		_pcp_wrap(__percpu_or_amo_case_32, pcp, val)
+#ifdef CONFIG_64BIT
+#define this_cpu_or_8(pcp, val)		_pcp_wrap(__percpu_or_amo_case_64, pcp, val)
+#endif
+
 #undef __PERCPU_AMO
 #undef PERCPU_RW_OPS
 #undef __PERCPU_AMO_OP_CASE

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
