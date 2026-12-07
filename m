Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BC1B606A31F
	for <linux-riscv@archiver.kernel.org>; Mon,  7 Dec 2026 02:39:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZVqfgSac;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=aDyUMgPE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:To:From:Reply-To:Cc:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=uMgU4mpzzWdxpZWmwj4Qn2JAqM/6MTVBi0C6MsTFhig=; b=ZVqfgSac0fq4pmdckBxTzScBm6
	2DrliwXvbmi1nefjaY6YWnXeNCSrYD7oHnicuTGm9zROhjavUF4JdLHhWZv+qwzvoDjZvdJj15/Ea
	fE5IY534TPgUo3fWx9BbJKjtlkz2RvbDQq4iuPKhpL7eJW39+0X8c9MzwPXA+aqYXwWHTdY3hETIS
	HTU+wGGED9VdiXVjeoobrm3Xc1REEA9pmb7hxxAS4PIJ8fONND3e15ZO4QWi6ywHQPBtZFRDkfoBw
	xOPhKbzYxURByuaJPVffo0/Vi8rSxZlayBtniwI3f8LJd0xMSemBpEzufaQZSrMpSXAQCoXeEvcSW
	sV1xk72w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaOdO-00000004Rik-0MlL;
	Mon, 07 Dec 2026 02:39:22 +0000
Received: from mail-dl1-x1232.google.com ([2607:f8b0:4864:20::1232])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaOdK-00000004RhV-3yOP
	for linux-riscv@lists.infradead.org;
	Mon, 07 Dec 2026 02:39:21 +0000
Received: by mail-dl1-x1232.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso61767c88.1
        for <linux-riscv@lists.infradead.org>; Sun, 06 Dec 2026 18:39:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796611158; x=1797215958; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fBWC0Qj2xatogLPccIvah1GhZNBdWNLHS7523e6+g7A=;
        b=aDyUMgPEcm3PKIpSUgIYSez8szXOxw/9ZlygYyGJQSupUfeyem7/xI95OoUI1yfBeS
         iAp/mKEuiRC/nnI40OeP9FMjKLC0HP3YgssGtqz9yNhi5ooKWOCl1txHtQ3xj+LvOTJm
         lbop3vCzEwlMFQMNIk3H9dRvJ4SkiY2nEUo/HKCJ/TtH0dwsaEgJNYL1FqY+ptEI0KfD
         NOURQ3CNklVv3Oia6R8LzUSkgjQR30jzUrXJ6xd7gVhAhWVJyazQbypdacW9LbYxcnkC
         MDp/G5VOUmKp/3REs7YzAytACamXYzjcx9UwIdKsbNifhCIb6nglROhxAoy1FJoNYeFA
         v9hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796611158; x=1797215958;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=fBWC0Qj2xatogLPccIvah1GhZNBdWNLHS7523e6+g7A=;
        b=bkcLDtCY8+OMVDO7lHRjqX7FBL6oBPxLCJ95Jg8aQMMX0nGHbM2DBPJlD5CYh6AATa
         wSxZFAxlC6tpU5TmmrGa28lc/537hqwH5BEqpSJEULKXt57A1JBHYmr6t3o27ou6V4NZ
         JnbqrYN1eH4Cni+6MrdD0TbQa/Z0+sOgn7pMfV3ML4J0TSg/xVqcV6MXRgfpiEKtUPhB
         mfvHDsNZxxJab/HI2gCwBPwYtRUez+1gFlNSW1Xdazn+8nIIMha1cMLzTQJ36lYLDveN
         eG2JDccyOisBeLFH1f2ZufO7xWyCR9V+cNwuBW1NE7hufRLZe4Aw/JzDE3h0DIfHcd0l
         OsQQ==
X-Forwarded-Encrypted: i=1; AL+hErEbi78Pd55nd+yjW3j7mlcFPQNrLiZ6ZQRT07UH/7vN68bg04rnu0zetgDA3RFROmDKHhdHjeisGkWQjQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z9RYm3IIU5F7ZxgtDlaleHmDso4MS1ygZIvVRygRfYMTruhglUx
	TLpUmxKMBGxPqucKQBw9XNa01zaOrZNjew9afWbj8FTR7VYpMDXNg65Wb55PdYCzBOY=
X-Gm-Gg: AZFdTZfQjOcvp+Ht75oUgByZvOgdVk4s8rV6mBx5oxZPES4tcvEyCiZcC3RfJeJCSdW
	77PfINq/rHUolp0UWQ94VYiiCEx/lLZj7ibA9wC5PTEGbe14uKqfDWMC/2H6PFAeMEtCxTiHZZk
	J1Y0jS1Fe0KO6pGnIUQBUin22ddkavMF2ENawD3JxHuT4t7rDylGHpSWk3zl+bDmwxu6AxAdhot
	9ojdraSzOQsorQVs0x7D8wfebRPv0X8jcP6O8bryxQP6DA6Wfzqsxw9v204JJa+hTvA/hMbw/J6
	pubgr6qHeWoNv3QvqqINcJoxQPbVrPSgrzQaeFmn/19hx3LhzgVVAa4nN+DkgtxYf3CMac7zZ+1
	81Iv2IDQwN0NkB4JS/G/h2TgGrP6Lrc4gTeMw+BQyMKB3X+4O5sldcTnwo6vH/1fnuH9MZ9c0As
	+fk5LJGn/QJ4ZRkCBlbRPrtPgIZgMl7Kh/4HVMjdM2pVbNBu4Umx3/QQYQaH/yU1F5LMUesW852
	xuuIDS5hzaqxJYv5Q1T/M6ruES80GpOJozDWsupnxZkntfrT42SlCS3GTAfI0hE31Ma+5wwrXN6
	BjyWJCad3tmFUFakuKoJDCrZsI9jqCFjJm5VA8Wk7JVHCd7GFylm76HS3pXmmEPAK0hh
X-Received: by 2002:a05:7023:a4d:20b0:1a7:78a3:bda8 with SMTP id a92af1059eb24-1b5d70f8d2cmr8782114c88.27.1796611157603;
        Sun, 06 Dec 2026 18:39:17 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.245])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224895asm36386314eec.27.2026.12.06.18.39.02
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 18:39:17 -0800 (PST)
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
Subject: [PATCH v13 06/10] riscv: implement preemptible this_cpu add_return operations
Date: Mon,  7 Dec 2026 10:35:49 +0800
Message-Id: <20261207023553.4591-7-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261207023553.4591-1-cuiyunhui@bytedance.com>
References: <20261207023553.4591-1-cuiyunhui@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_183918_992243_F64783DF 
X-CRM114-Status: UNSURE (   4.82  )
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

Apply the recoverable per-CPU address handling to add-return operations.
Use the common add helpers and value-returning wrapper so void and
add-return operations share the same atomic implementation.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 arch/riscv/include/asm/percpu.h | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/percpu.h
index b31bcedbf55dd..cda5c143a7cdc 100644
--- a/arch/riscv/include/asm/percpu.h
+++ b/arch/riscv/include/asm/percpu.h
@@ -286,6 +286,17 @@ __PERCPU_8_16_OP_CASE(or, 16, .h, |)
 #define this_cpu_or_8(pcp, val)		_pcp_wrap(__percpu_or_case_64, pcp, val)
 #endif
 
+#define this_cpu_add_return_1(pcp, val)					\
+	_pcp_wrap_return(__percpu_add_case_8, pcp, (__force unsigned long)(val))
+#define this_cpu_add_return_2(pcp, val)					\
+	_pcp_wrap_return(__percpu_add_case_16, pcp, (__force unsigned long)(val))
+#define this_cpu_add_return_4(pcp, val)					\
+	_pcp_wrap_return(__percpu_add_case_32, pcp, (__force unsigned long)(val))
+#ifdef CONFIG_64BIT
+#define this_cpu_add_return_8(pcp, val)					\
+	_pcp_wrap_return(__percpu_add_case_64, pcp, (__force unsigned long)(val))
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
