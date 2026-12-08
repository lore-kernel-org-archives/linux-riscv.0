Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5561C606A6A2
	for <linux-riscv@archiver.kernel.org>; Tue,  8 Dec 2026 19:06:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MWUHwN/w;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Gr77nKcF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=5pHp+7fT4MThSxgzGa7P7/padYaCZ+4YHQygElni/G0=; b=MWUHwN/wqoc5CvZYXEZ2cy4lJK
	MHNndXihH1ktCZJkwX4004uDgfBkZx/IPvsShxyTO5toOPtQYE850B/RknKuu6Led7wMCjTVE5chr
	eAgQcZopZweJxcofQcpWIgA3MBXErLN8QuMk9y1gxFpP2C+FuKL7uMeKJXwGOG2uupXyJpvcuLNSc
	rWiz/cN0v3NfiPKesVyPqCa3YWjnTwoAC2XryIDLBfFFXd1jAvUck8Z7IrY0oQKidbPzJzzuOVv7k
	S+NqzC+HBruzYvSZztmdWLSxP4NxH6puIsu7sFyq+Nmy2YekOABznQ+TvCHrRlBqhogQecTk/hu5Q
	a0HkNueg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb0WM-0000000A4YK-2aZC;
	Tue, 08 Dec 2026 19:06:39 +0000
Received: from out-151.mta1.migadu.com ([2001:41d0:203:375::97] helo=mta1.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb0WI-0000000A4WP-2o99
	for linux-riscv@lists.infradead.org;
	Tue, 08 Dec 2026 19:06:37 +0000
X-Envelope-To: linux-riscv@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=Wb5kodaGkPYUpKoYyagYYv000io6fyANiwzCaWTG4/0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796756792; v=1; x=1797361592;
 b=Gr77nKcFU35V/TE/CcW/VTA3wsaDisl6M3EIYZC8C8xFI04lbo58Q8Mgyw4GBQvyjSbZnKaY
 x6eLY4i7gTceEYbAAe7gAwnY6cNBR65KoDxGC6doTlHx7+ZagHynhhMY9j0cRBtoSE+F+0mKfOv
 KUP7c1krRcxTrJwD0kAMIuAA=
X-Envelope-To: linux-riscv@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 22555825fd1152e5;
	Tue, 08 Dec 2026 19:06:32 +0000
X-Mizu-Trace-ID: 22555825fd1152e5
X-Migadu-Flow: FLOW_OUT
From: Ze Huang <huang.ze@linux.dev>
Date: Wed, 09 Dec 2026 03:05:36 +0800
Subject: [PATCH 2/4] pinctrl: k230: Enable the IOMUX APB clock
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261209-zehuang-k230-b4-pinctrl-iomux-clk-v1-2-1412e6c93649@linux.dev>
References: <20261209-zehuang-k230-b4-pinctrl-iomux-clk-v1-0-1412e6c93649@linux.dev>
In-Reply-To: <20261209-zehuang-k230-b4-pinctrl-iomux-clk-v1-0-1412e6c93649@linux.dev>
To: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Ze Huang <18771902331@163.com>, 
 Conor Dooley <conor@kernel.org>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>
Cc: linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org, 
 Ze Huang <huang.ze@linux.dev>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796756753; l=1461;
 i=huang.ze@linux.dev; s=20260704; h=from:subject:message-id;
 bh=Wb5kodaGkPYUpKoYyagYYv000io6fyANiwzCaWTG4/0=;
 b=3VyjvO6OHks39BoBHHFGkoO7pxYY5ThIpu8KygSj8qdkwn7N9WneiMy/OZDc35XjL2sqiGReR
 4lrotBjx24nAVpWDWEFVGh6JERonzYjrWV20nCxxg1rrtd3UyOawY9l
X-Developer-Key: i=huang.ze@linux.dev; a=ed25519;
 pk=pSsISLZF2ubEjJRmslsa6Ps4W3yAuPY7yaircQTlQQU=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_110635_824972_04C366B8 
X-CRM114-Status: UNSURE (   9.83  )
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Keep the IOMUX APB clock enabled for register access. Allow older DTBs
to omit the clock and propagate failures for a supplied clock.

Signed-off-by: Ze Huang <huang.ze@linux.dev>
---
 drivers/pinctrl/pinctrl-k230.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/pinctrl/pinctrl-k230.c b/drivers/pinctrl/pinctrl-k230.c
index 668bb3c4dfbd..aa9c57c42dba 100644
--- a/drivers/pinctrl/pinctrl-k230.c
+++ b/drivers/pinctrl/pinctrl-k230.c
@@ -3,6 +3,7 @@
  * Copyright (C) 2024 Canaan Bright Sight Co. Ltd
  * Copyright (C) 2024 Ze Huang <18771902331@163.com>
  */
+#include <linux/clk.h>
 #include <linux/module.h>
 #include <linux/device.h>
 #include <linux/of.h>
@@ -587,6 +588,7 @@ static int k230_pinctrl_probe(struct platform_device *pdev)
 	struct device *dev = &pdev->dev;
 	struct k230_pinctrl *info;
 	struct pinctrl_desc *pctl;
+	struct clk *clk;
 	int ret;
 
 	info = devm_kzalloc_obj(dev, *info);
@@ -609,6 +611,12 @@ static int k230_pinctrl_probe(struct platform_device *pdev)
 	if (IS_ERR(info->base))
 		return PTR_ERR(info->base);
 
+	/* Older DTBs do not describe the IOMUX clock. */
+	clk = devm_clk_get_optional_enabled(dev, NULL);
+	if (IS_ERR(clk))
+		return dev_err_probe(dev, PTR_ERR(clk),
+				     "failed to enable IOMUX APB clock\n");
+
 	info->regmap_base = devm_regmap_init_mmio(dev, info->base,
 						  &k230_regmap_config);
 	if (IS_ERR(info->regmap_base))

-- 
2.56.1


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
