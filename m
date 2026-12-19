Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEC9E606A32F
	for <linux-riscv@archiver.kernel.org>; Sat, 19 Dec 2026 11:19:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=10gX9XL8;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=IFiKUm+F
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=FVdjF7c6Aor7dxIQsa67EUuuErD9VIHkYtY4x4dOcZM=; b=10gX9XL8uRGjewlSUTmoeqi1D+
	qvVtgBXMvP3GvD2hq5jzHJdq3u7CrTfSEvuiRAbt9urv2AqgcHJ5sYtv/giVqpe1hsfy5oG8lzKCS
	ggHE63Cv07Xr4+zeyq6PiSBe1qeNVcqqCntkXnTK8tupmLIr4HJXLhn3zzlsB1x7/agDkzUJ2fBgi
	q7IwyU+t6VxfhnD6kn2bMRDKe/qy70wW/4/ZwP47r4tVe21tR6UoadzczSgXQbBqIScJi9R6WW2Bt
	M3xncFUu6hppjV/X7ypLfoV8+C53ZcpoOotycTboUcIUjm0Rf3zj3PWs8tZxyH2TeZUdaQrLZ0/5b
	61QDM9Aw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xesSj-00000004f2S-1yus;
	Sat, 19 Dec 2026 11:18:53 +0000
Received: from out28-99.mail.aliyun.com ([115.124.28.99])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xesSf-00000004f22-3IM4
	for linux-riscv@lists.infradead.org;
	Sat, 19 Dec 2026 11:18:52 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797679124; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=RYQj+C7mfEbB0km0gfWlHy4Fr5WI3Pb1GqY5UiyMqEU=;
	b=IFiKUm+Fm6r0Om1lAXGgVBzTZdkvbNR+7wtGyKrW2KuBgc2hm3eksIS38wuyheexduPcYviZZisBLxnR6SP0cgmtQRmtAVdKXELDImpFbJGe3KzUHfZgxngpOfgFs++WBUCfRYhX52Trey2QfgoDYd92a2SC31OeZYY+T4lYEng=
X-Alimail-AntiSpam: AC=CONTINUE;BC=0.07689951|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_enroll_verification|0.0118106-0.000561081-0.987628;FP=13206245414831515091|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033032056217;MF=liuc63@xiaopeng.com;NM=1;PH=DS;RN=13;RT=13;SR=0;TI=SMTPD_---.kRcqmn0_1797679122;
Received: from localhost(mailfrom:liuc63@xiaopeng.com fp:SMTPD_---.kRcqmn0_1797679122 cluster:ay29)
          by smtp.aliyun-inc.com;
          Sat, 19 Dec 2026 19:18:43 +0800
From: Liu Chao <liuc63@xiaopeng.com>
To: Rahul Pathak <rahul@summations.net>,
	Anup Patel <anup@brainfault.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: Liu Chao <liuc63@xiaopeng.com>,
	Lin Qiaojie <linqj@xiaopeng.com>,
	Paul Walmsley <pjw@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	linux-riscv@lists.infradead.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] clk: rpmi: keep the number of discrete rates within the array
Date: Sat, 19 Dec 2026 19:18:41 +0800
Message-ID: <20261219111841.3283114-1-liuc63@xiaopeng.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_031850_150397_7CE8AEC3 
X-CRM114-Status: UNSURE (   9.48  )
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
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The discrete rate list returned by the firmware is stored in the
rpmi_clk_rates union, whose discrete array holds
RPMI_CLK_DISCRETE_MAX_NUM_RATES entries, and both the first reply and
the follow up replies are copied without comparing their counts with that
size.  A firmware that reports more rates than the array holds makes the
driver write past the end of it.

Refuse rate lists that do not fit into the array.

Fixes: 5ba9f520f41a ("clk: Add clock driver for the RISC-V RPMI clock service group")
Cc: stable@vger.kernel.org
Signed-off-by: Liu Chao <liuc63@xiaopeng.com>
Reviewed-by: Lin Qiaojie <linqj@xiaopeng.com>
---
 drivers/clk/clk-rpmi.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/clk/clk-rpmi.c b/drivers/clk/clk-rpmi.c
index 921296aafa68..a1bed834d927 100644
--- a/drivers/clk/clk-rpmi.c
+++ b/drivers/clk/clk-rpmi.c
@@ -243,6 +243,9 @@ static int rpmi_clk_get_supported_rates(u32 clkid, struct rpmi_clk *rpmi_clk)
 	if (rpmi_clk->type == RPMI_CLK_DISCRETE) {
 		rate_discrete = (struct rpmi_clk_rate_discrete *)resp->rates;
 
+		if (le32_to_cpu(resp->returned) > RPMI_CLK_DISCRETE_MAX_NUM_RATES)
+			return -EINVAL;
+
 		for (rateidx = 0; rateidx < le32_to_cpu(resp->returned); rateidx++) {
 			rpmi_clk->rates->discrete[rateidx] =
 				rpmi_clkrate_u64(le32_to_cpu(rate_discrete[rateidx].hi),
@@ -275,6 +278,10 @@ static int rpmi_clk_get_supported_rates(u32 clkid, struct rpmi_clk *rpmi_clk)
 			if (!le32_to_cpu(resp->returned))
 				return -EINVAL;
 
+			if (clk_rate_idx + le32_to_cpu(resp->returned) >
+				RPMI_CLK_DISCRETE_MAX_NUM_RATES)
+				return -EINVAL;
+
 			for (j = 0; j < le32_to_cpu(resp->returned); j++) {
 				if (rateidx >= clk_rate_idx + le32_to_cpu(resp->returned))
 					break;
-- 
2.50.1


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
