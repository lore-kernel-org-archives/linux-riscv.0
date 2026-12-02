Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 777DF606A322
	for <linux-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 02:22:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=C6T30729;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=hUT4Ghij
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8rR1MY5Wj33a7JL09Yu6aC5AlnunshXEljVEl5U1afQ=; b=C6T3072901sCG+yEHsUbEP64ts
	Db+mnrxVSZQtG6sEpH6rEQ9uxr0Up7eq2pUcKTNUzb7CUcWsvQGSAaLstGNUAnFlLe93SGO4veGo6
	ljJI9gwp025/FT0SYpLZ/p0VKZ9fUkv8wqoTZWgLlhc8lgvJ+PIIvmSbhVXx0zJ6bYHUdiOlK9IId
	7RoaSV1g3HigxRIUXByLBiaU3tdc1wp2uJswOU1364gnFFhKZe+uyMtWefjLKy6vZaXOz3OL8itKW
	JmHcbDRcpnMsHr4EwMr0dvGL4xQf0RCoEMLbIWfT25y+zLSpWXbtI/JjhMKioBv5RcbYz4NHNKzVi
	JKKDkqbw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYZz5-00000009wrg-0Fmk;
	Wed, 02 Dec 2026 02:22:15 +0000
Received: from mxhk.zte.com.cn ([160.30.148.34])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYZz1-00000009wq4-3SX0
	for linux-riscv@lists.infradead.org;
	Wed, 02 Dec 2026 02:22:13 +0000
Received: from mse-fl2.zte.com.cn (unknown [10.5.228.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxhk.zte.com.cn (FangMail) with ESMTPS id 4jfM3013PCz4yjjB;
	Wed, 02 Dec 2026 10:22:04 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1796178124;
	bh=AWyHGe5tF1WTIJdzXCPfsKH6Ucbip1//D/fLCP27zCk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hUT4Ghijw+xFu0++EG7/ztupbKbA9E1VtfDehhj9jmJeF4YuPgd/zTq557EC1Ziqw
	 DKHuHZNydvBcbm5/77fe7AisNNdIK/Pv2O2vvxHQuj5rA23KqVjVEkOu4QsQJlKqr5
	 S2zl4p8ZJaCejmTx91LbfVhM7SYIvnv0y9oHVk+9Mv1k8uaOGdT5wFtmOcBXj7RG50
	 a/PlUrpoeDCbOqHWKP0Jya+nBGQPDm9AgKh7VKlmOa2CJMkBVoBP7kTz701GTnbcXO
	 u+yGMAH2m0N08sBjR7P29DRvRila0p87CpRqAr9BwQ0QlWjNhoqgOd1rctjsr3YxXN
	 L4a7WHCqdcwCA==
Received: from szxlzmapp04.zte.com.cn ([10.5.231.166])
	by mse-fl2.zte.com.cn with SMTP id 6B22Lt3X034336;
	Wed, 2 Dec 2026 10:21:55 +0800 (+08)
	(envelope-from wang.yechao255@zte.com.cn)
Received: from localhost.localdomain (unknown [10.234.74.162])
	by smtp (Zmail) with SMTP;
	Wed, 2 Dec 2026 10:21:56 +0800
X-Zmail-TransId: 3e816b0f80c3033-e9ca2
X-Zmail-LocalSMTP: 1
X-ZMAIL-USEORIGINALEMLTOOUTBOUND: 1
X-Zmail-RealSender: wang.yechao255@zte.com.cn
From: Wang Yechao <wang.yechao255@zte.com.cn>
To: pjw@kernel.org, nathan@kernel.org
Cc: alex@ghiti.fr, aou@eecs.berkeley.edu, lenb@kernel.org,
        linux-acpi@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-riscv@lists.infradead.org, palmer@dabbelt.com,
        pierre.gondois@arm.com, rafael@kernel.org, viresh.kumar@linaro.org,
        wang.yechao255@zte.com.cn, zhanjie9@hisilicon.com,
        zhenglifeng1@huawei.com
Subject: Re: [PATCH] ACPI: RISC-V: Fix false warning in cppc_read_ffh() for same-CPU reads
Date: Wed,  2 Dec 2026 10:16:45 +0800
Message-ID: <20261202021653.1296890-1-wang.yechao255@zte.com.cn>
X-Mailer: git-send-email 2.41.0
In-Reply-To: <20261201205809.GA1860806@ax162>
References: <20261201205809.GA1860806@ax162>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MAIL: mse-fl2.zte.com.cn 6B22Lt3X034336
X-TLS: YES
X-ENVELOPE-SENDER: wang.yechao255@zte.com.cn
X-SOURCE-IP: 10.5.228.133 unknown Wed, 02 Dec 2026 10:22:04 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B0F80CC.001/4jfM3013PCz4yjjB
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_182212_384041_DE90ACFD 
X-CRM114-Status: UNSURE (   8.28  )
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi, Paul

This patch may need to be updated as follows (Put the ret check inside the else branch):

diff --git a/drivers/acpi/riscv/cppc.c b/drivers/acpi/riscv/cppc.c
index 74a5e484f809..f33724c1bb76 100644
--- a/drivers/acpi/riscv/cppc.c
+++ b/drivers/acpi/riscv/cppc.c
@@ -108,9 +108,17 @@ int cpc_read_ffh(int cpu, struct cpc_reg *reg, u64 *val)
 
                data.reg = FFH_CPPC_SBI_REG(reg->address);
 
-               ret = smp_call_function_single(cpu, sbi_cppc_read, &data, 1);
-               if (ret)
-                       return ret;
+               if (irqs_disabled()) {
+                       if (WARN_ON_ONCE(cpu != smp_processor_id()))
+                               return -EPERM;
+
+                       sbi_cppc_read(&data);
+               } else {
+                       ret = smp_call_function_single(cpu, sbi_cppc_read, &data, 1);
+                       if (ret)
+                               return ret;
+               }
+
                if (data.ret.error)
                        return sbi_err_map_linux_errno(data.ret.error);
 
@@ -120,9 +128,17 @@ int cpc_read_ffh(int cpu, struct cpc_reg *reg, u64 *val)
        } else if (FFH_CPPC_TYPE(reg->address) == FFH_CPPC_CSR) {
                data.reg = FFH_CPPC_CSR_NUM(reg->address);
 
-               ret = smp_call_function_single(cpu, cppc_ffh_csr_read, &data, 1);
-               if (ret)
-                       return ret;
+               if (irqs_disabled()) {
+                       if (WARN_ON_ONCE(cpu != smp_processor_id()))
+                               return -EPERM;
+
+                       cppc_ffh_csr_read(&data);
+               } else {
+                       ret = smp_call_function_single(cpu, cppc_ffh_csr_read, &data, 1);
+                       if (ret)
+                               return ret;
+               }
+
                if (data.ret.error)
                        return data.ret.error;

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
