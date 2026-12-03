Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48151606A334
	for <linux-riscv@archiver.kernel.org>; Thu,  3 Dec 2026 13:57:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mBRO3s0a;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=NAgi6ELj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:To:From:Reply-To:Cc:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=bxy/RnNlKSjI0YkrHiU/dfmCOlTxJSl2UaP1+jlr9aE=; b=mBRO3s0aRB5094FUeWbrzEhT9Z
	jb/eQW00B0psN6Cjp9KaEHP/dNTT2zlZJQogVQdxfO44ta7VMLy4mEGPoXtvd6tW18HBdUBA+OCEo
	WySNU4p0xbGwqtiL20zcQ4RouxvHpwAJNfYzJsCXRRmdpt0asd1lHKJSkVsTUHiXqnvElzZH8VRhP
	pyxZdW4XylNamgb23Tl5Jg5ozfwIRn75XO0pMqC8P9hm3bWj0dU9TRil4iq8UCUGQq29LOD8rztKk
	7VW2smClj+40Bbtft5rEN/znOGVtpBtVRXUGkb2QXoTi5Rw7vxXGqPQbEOCD5nktQW0ZpTr3a/ztw
	JJ5SjHcg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ7J8-0000000EpmT-1LYe;
	Thu, 03 Dec 2026 13:57:10 +0000
Received: from mail-pf1-x42b.google.com ([2607:f8b0:4864:20::42b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ7J0-0000000EphV-28kA
	for linux-riscv@lists.infradead.org;
	Thu, 03 Dec 2026 13:57:09 +0000
Received: by mail-pf1-x42b.google.com with SMTP id d2e1a72fcca58-8b271e573adso6268956b3a.2
        for <linux-riscv@lists.infradead.org>; Thu, 03 Dec 2026 05:57:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796306222; x=1796911022; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=7TrwTzAeN/u9RLNNK9oYQ9zEPccuROwXjOwG8xqxFT0=;
        b=NAgi6ELjX3sRejsOh2DtnQawIy63tfmYJurRVIBQc0njB9VJTKFwsxXvNQ3aWrEHf2
         bSIWYSkU6a07J3H1/emwiHljO/6pUW+m0jy5sli+VKUS4vjnOxXzkmhvFkMTCqs91B7J
         IJigudDSKiFTnwyBlHcVeGFIDA1GlA6tpDqXrmxnRiXCIaXJsGgoI5+4sNmI65ysJ4wx
         G//dm8U4BK2psyL/TSJSJ4eqIR8I0WA1f+IcQ93VypD1sVCQbqM/vkYn6MZqdxfTx2uj
         W75GL0moI8Huwfs0LrHtaY2cyvuouTJn0+nK3a6B+J9j+KcZ5yJ7UpQ8OKXDSXHNPWed
         LXXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796306222; x=1796911022;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=7TrwTzAeN/u9RLNNK9oYQ9zEPccuROwXjOwG8xqxFT0=;
        b=atbvwJV0XjaJnqqUIIjnFcwuJV5+WmRBU9s/ifPvwqRx8uqE6TvMh0ZDdrdP1pAwo5
         uL3FkT+awgC6CSyadymCHLC5EHRyrLpoggtiT5pjtrhm3GkNwiW87ELp8rZnfKaA71ta
         CBJ9pQFZbYmXo9GfEZe3auxGCLvXVG+qs5gdBJHqHKXr4QH2m0hPcxet721hRxvSYzxL
         HH0P8kLuXPGq3l4vdFECNACqCcVdOIFPxKcYIGkco67cofR7jp4rjD/Kdx47Z18eroIs
         3m7SdVlE8C9iVJFsdZ18qDamdXI+y+UYRQG2B1YYdAjmzqoMuybNpkh87Pc8MsJorbD+
         IVSw==
X-Forwarded-Encrypted: i=1; AL+hErEe97nJAiFjmuu9rU7OJ1rgIzdeq5cigSy/kUHNFR3wIqHidFBtBTdRYv/O14WSeNidMrHWa/gqsY/0cQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z+Svc8IXUBeFO7isV5lkFRf3BILLRRc3RjUo4jxHgSS9LroRz88
	dtaGVfgY/mgkmBwANmQDQkwmBerHgVolBTMlY6YYW+oTjNMYQcdkVhqjSgv214Oh1s8=
X-Gm-Gg: AZFdTZfTlUl/fg4UCU9rp6CTcNrQohr7cBrpprmZvJ11ixpr15WxD7QNJhqPRwCRAbz
	zKniUbQl0KHfmjclydqu0IQ2EZkU5Cvy4DuOhs5a34IHXLgNCq+saCeQKAdlPS9TnDzA84xSh+x
	5/oOYJ1uxa+bBRPX/z8DD7ucvHbOCvUd947Hot++vJxIhPU2N7W8XGloCi/1KQh4MBNN1nBtwiD
	6BnaBJGOnyH3L4j3HRHI4lQtZhbyvEAUhIck3f7bqXw1dAdlFfJuxFNUB/yj8lvbJLorIvgE8Ks
	cxvJHHQk2hnpGHxPgsOBMd3pQAYFw8pNhDv6uXTKqQItuuX3W3TdJkZck2Yt24s+waZz7DTweSX
	E6yZfLQrwv+QqDFE8kpAzHnIZCq/3rNxwzwLhIjoHt7/dDjvl+CDmFCvadonDTU4lmFvsxnUO4V
	IANpBXsL9LkNXhIdNqZIlnLI6M7I9IY+W6TXsBk99YZiC0CnRS5yynM1Tpq0uTrCGbX8OMblEfl
	v2aHDzDrpriX3vhNGOSQYj0ui4pPaUL6nH4j44mSz9a3XRU4YHII4CbDxehUV1Lc+91/NPMM9/J
	qf4ZaJMFWcOePuAkNy7WZMgnme4QQTMdgHzG5rqmvHWeyFAQr5HCVwWUf9aU6SiKuziL
X-Received: by 2002:a05:6a00:1820:b0:8b1:1b86:71d2 with SMTP id d2e1a72fcca58-8c87bfa766cmr43327675b3a.22.1796306221622;
        Thu, 03 Dec 2026 05:57:01 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.244])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e4aca2sm23807023b3a.32.2026.12.03.05.56.45
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 05:57:01 -0800 (PST)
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
Subject: [PATCH v11 06/10] riscv: implement preemptible this_cpu add_return operations
Date: Thu,  3 Dec 2026 21:53:24 +0800
Message-Id: <20261203135328.32990-7-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261203135328.32990-1-cuiyunhui@bytedance.com>
References: <20261203135328.32990-1-cuiyunhui@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_055702_579733_1FA2815B 
X-CRM114-Status: UNSURE (   5.22  )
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

Apply the recoverable per-CPU address handling to add-return operations.
Use the common add helpers and value-returning wrapper so void and
add-return operations share the same atomic implementation.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 arch/riscv/include/asm/percpu.h | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/percpu.h
index e39210ddd5026..939a0fef7246c 100644
--- a/arch/riscv/include/asm/percpu.h
+++ b/arch/riscv/include/asm/percpu.h
@@ -279,6 +279,17 @@ __PERCPU_8_16_OP_CASE(or, 16, .h, |)
 #define this_cpu_or_8(pcp, val)		_pcp_wrap(__percpu_or_amo_case_64, pcp, val)
 #endif
 
+#define this_cpu_add_return_1(pcp, val)					\
+	_pcp_wrap_return(__percpu_add_amo_case_8, pcp, val)
+#define this_cpu_add_return_2(pcp, val)					\
+	_pcp_wrap_return(__percpu_add_amo_case_16, pcp, val)
+#define this_cpu_add_return_4(pcp, val)					\
+	_pcp_wrap_return(__percpu_add_amo_case_32, pcp, val)
+#ifdef CONFIG_64BIT
+#define this_cpu_add_return_8(pcp, val)					\
+	_pcp_wrap_return(__percpu_add_amo_case_64, pcp, val)
+#endif
+
 #undef __PERCPU_AMO
 #undef PERCPU_RW_OPS
 #undef __PERCPU_AMO_OP_CASE

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
