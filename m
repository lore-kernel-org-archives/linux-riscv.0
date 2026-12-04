Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E843B606A6AA
	for <linux-riscv@archiver.kernel.org>; Fri,  4 Dec 2026 09:02:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Yg/qHsMV;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=Z4Updurn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:To:From:Reply-To:Cc:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=PRTZbiR0N7MuLdZM/haPTQx6ToypsfVmVVm6Z+DK/2s=; b=Yg/qHsMVCOyJ/L1+x/oQFwXg1C
	wKGDXWm0hjIT2sQItNkQkQRmRxfjFKTTeM2F8NOp4iUqb2y1sbPFOHdZBmDTxYNX5uFY/qEOjLyuY
	V5S4D5ZA30xB3WbOqzCySlbsglszBw8jysQDqK/0+M8IJrCCCgYlPszD4JhsoJNk6C+3OweisC3mo
	rwlfPo949Ba72GRKk77IVKx/2KeMMiemDMOWnFju2wjieKu+8S+mjUvLbwYyHnC3FO4D7DuTtUlqM
	EvK9Igvhlv4Aqf96CGWoRi0a5bs4M2ydse/scJWkryd219m7GGqj5Z7GjHY1rSrrTEcEfkeAlHsVC
	ndwMn79A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZPAi-0000000HGQL-3Auy;
	Fri, 04 Dec 2026 09:01:40 +0000
Received: from mail-pf1-x42c.google.com ([2607:f8b0:4864:20::42c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZPAT-0000000HGI2-2XCV
	for linux-riscv@lists.infradead.org;
	Fri, 04 Dec 2026 09:01:39 +0000
Received: by mail-pf1-x42c.google.com with SMTP id d2e1a72fcca58-8a06e79e152so375905b3a.0
        for <linux-riscv@lists.infradead.org>; Fri, 04 Dec 2026 01:01:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796374885; x=1796979685; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fEb+xMVhVq+FIRKfm9SWNHgiBLvi+Y7RakpYtaqIDLg=;
        b=Z4UpdurnmFQKDrD3gn6hVuG+6jguV8aiqykKXUQ3DCICgxh516WCyqEDqLnSF6kXZ+
         dxYyWf/blqjmZY4dW1RG8xHlYub/8h7g19q+ketD8Cborc9Y1A+/jEnkzudRLfpjI3BJ
         g78cUp203Ye9WdZampgN4RsK8gesGZJowOecWuTufdfA+9QUZ1t6Y7Ebn4w+sAVgDXXQ
         2Jb6RyImxHW+SCTlkexW1zv6xg4YDUfcbvIKQ+JzCV1TDl4xc0zWx17XJEmiZBw1J8xA
         sduPW8i7TNJuniLi9e5ar7xkie564vUqKczaL5q9kupW6Ccql2CdNEJJS6ac5ydyP+oq
         IWHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796374885; x=1796979685;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=fEb+xMVhVq+FIRKfm9SWNHgiBLvi+Y7RakpYtaqIDLg=;
        b=LVNaO1bTFqvwnI9YD9664GiSDxS/CM1JAFrTm2+OnLqmzR//F1fUh6p8peu5IuvS6l
         UHy4AXx7Zc9D3tktAklf5MYTizdEHmt4Cy6jNsEjhhaCotCzxuHEB72I9MeVzJknB4Ny
         tsXsK7Bvk+Rn7NxvOanKRGMWUVT7tHJejmDf1Tt1EXkuuitrOmwfhmIGZMRneaAEAu0M
         3YRDMXLvdqKCEYj9RQ+kBvFm3R7uwwQ8ZIbpdnWgBsPKdRlExKA8b/dCyKPmH79kVu9C
         dTYDnSCAPyR+0xU2Urry5Mcuz4Rr4u1aYvvSX6Z0Deo+FdyJm1PXCbiJF8E/LkHofVqY
         U95A==
X-Forwarded-Encrypted: i=1; AL+hErFD2kvVikivS2odSlhPP37Fd7aQs5rzXcR0aBvpnTkUI6hM1l6bQteNwo5bw7p9E9CeOpCgsP6ygkxDnw==@lists.infradead.org
X-Gm-Message-State: APuU4Z+gHJIoqQRMiMYHubIkml0gqH+NuWXwEOHZTCJwkyRrLTRHjzAl
	HIhkD6SvdivIcJw3SQbb6pPDlij2rYTA1vOr5547yzHv1BDd7kHDZnP4W1Z80GqmqsQ=
X-Gm-Gg: AZFdTZcwBmwMlvy6hUpU8Qe2gwsjaebgR8mAiykUKSRTaAkrtJqLaCSaZyspPTpLHRW
	VYhQotP11vGduDdtJ2QSjof9fouubCC2xoPwi+HswxI2vQuJlQtZbnLl4cETFHKThyizgmrafxg
	e3HxkWruZiaQQZVg3bnqF8ELvM6rVhFari7IOiaVmz+aXRtHoov+vpudJirQU+0wEKfUASSoe+F
	RmHXpH+rCo/LWHSTROHCN/Cb3WpOHT4+Zryji3wSnaDiDD4TXGr0exyODIasvlMTdYvcb+Bs4Ft
	ZRl4uoAysPxXyAsvfdf/g+lgUTc6Me6LayBAwmy+Jn9+3WVzDHIO228H+bVzmnngIEuyvzfSzm3
	AKX+XLqL7SWBqq+JtgP67Gm6aH1U9hCvNGPcXuWAsnS5AYIbm64ougVoV7d5B+H01paPwk1zn09
	RnodRRmifcg63RHz6eB0XikUJh/QdLYHrRv2LkbdFsk6h9VYKe8j6e9VvD80C8eqyfZuDt1i9iN
	hkE7a2dLmdD0Zx61Ir52E92STsTT1yUxgfPmRVEglHShmVs7YzzeexaYMN5R/QRTPIV8lOOLjND
	dJk49O1kIQCjCRI2MgYj2GZPwSdHvFNCJOMhpgPqWNQ1hjEYwJgI9t1XLjpajTjrJoA=
X-Received: by 2002:a17:90a:d885:b0:3b4:d6a6:e5b with SMTP id 98e67ed59e1d1-3b5e0622a5cmr985866a91.33.1796374884308;
        Fri, 04 Dec 2026 01:01:24 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.244])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7843862sm8255173a91.2.2026.12.04.01.01.07
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 01:01:23 -0800 (PST)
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
Subject: [PATCH v12 06/10] riscv: implement preemptible this_cpu add_return operations
Date: Fri,  4 Dec 2026 16:58:54 +0800
Message-Id: <20261204085859.42277-7-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261204085859.42277-1-cuiyunhui@bytedance.com>
References: <20261204085859.42277-1-cuiyunhui@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_010131_395092_27748324 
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
index 6d0a11b49563f..f67dc601287eb 100644
--- a/arch/riscv/include/asm/percpu.h
+++ b/arch/riscv/include/asm/percpu.h
@@ -281,6 +281,17 @@ __PERCPU_8_16_OP_CASE(or, 16, .h, |)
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
-- 
2.39.5


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
