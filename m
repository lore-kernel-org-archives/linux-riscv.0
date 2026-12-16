Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6243B606A324
	for <linux-riscv@archiver.kernel.org>; Wed, 16 Dec 2026 17:00:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mJYVLXt4;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ij3d1Mv0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=fnJSUj3g2vsuDL0RYKQWbiSLhQigpab3+L8ci5cjIQI=; b=mJYVLXt4h2c8e7OCFSkF5Yxlnv
	n8VXal5HCXxEJVYvJl/MjTPK5RpZrFdG8ru/ydLO/aw4a51ZE+BOcHD9+zzu5+5fKCT40pe8LLNII
	UoJeJMKdsMwke/L9wjSGexjbKXrONiP1M9KhVW5AmXUV6cC5imv6ReI9/n2jRwyWt3j3fhmq8E2sd
	jiWkpxS2slC72HRSDyZDznNq7s3BFZ92yePXx52tQPdz5ImrZYbi0LJDdRaBnIitdUaxb7OtMb92j
	+qscmDeO0/3YR2q0vdwnEEM/0eY9u2T+Skrf2qJgYWkFk67u+ABF3zFU5u2lFCbk+IMqgK2u9/I6/
	rCEIAiZw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdsMC-0000000EWQP-3CXw;
	Wed, 16 Dec 2026 17:00:00 +0000
Received: from out-253.mta0.migadu.com ([2001:41d0:1004:224b::fd] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdsM9-0000000EWME-3tKm
	for linux-riscv@lists.infradead.org;
	Wed, 16 Dec 2026 16:59:59 +0000
X-Envelope-To: linux-riscv@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=NQAWa97EbyHfN6k3JKcAGd5wmJOc6Rb05gyA+8G46tU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797440395; v=1; x=1798045195;
 b=ij3d1Mv0k6birWIstTquc78dlbk3IXob0zg4qKvYLSifbswgjWZPgCVAP07ESVFwfuc0qlte
 NPMb+ZqJ171dAguqa5TVDzLO5F/WE+nRfhKkDnGqxDA+w2M6ZJADGowcVxXmFX8s3SNr1wS/wfU
 LaC+OpBSaGhD9y9zRRpzfP1Q=
X-Envelope-To: linux-riscv@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id afe4552b5e296dc1;
	Wed, 16 Dec 2026 16:59:55 +0000
X-Mizu-Trace-ID: afe4552b5e296dc1
X-Migadu-Flow: FLOW_OUT
From: Ze Huang <huang.ze@linux.dev>
Date: Thu, 17 Dec 2026 00:58:44 +0800
Subject: [PATCH v2 2/4] pinctrl: k230: Select GPIO mode when a line is
 requested
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261217-zehuang-k230-b4-gpio-v2-2-e12d4ad43fe9@linux.dev>
References: <20261217-zehuang-k230-b4-gpio-v2-0-e12d4ad43fe9@linux.dev>
In-Reply-To: <20261217-zehuang-k230-b4-gpio-v2-0-e12d4ad43fe9@linux.dev>
To: Linus Walleij <linusw@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>, Conor Dooley <conor@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
 Hoan Tran <hoan@os.amperecomputing.com>, Conor Dooley <conor+dt@kernel.org>, 
 Serge Semin <fancer.lancer@gmail.com>
Cc: linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-riscv@lists.infradead.org, devicetree@vger.kernel.org, 
 Ze Huang <huang.ze@linux.dev>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797440336; l=2645;
 i=huang.ze@linux.dev; s=20260704; h=from:subject:message-id;
 bh=NQAWa97EbyHfN6k3JKcAGd5wmJOc6Rb05gyA+8G46tU=;
 b=1xFJrQ8AHzAdKKVCIfbhTIGEMR9ns45uYIJSwFlAJQkCTHn+xZwXWlnfw4h8w1DDcRLrXxWhg
 B0kA5EkQe9GBrdhkK2B0wKlC5zmHvouUG+dkQddQ9pAY4aIm1LyA2gU
X-Developer-Key: i=huang.ze@linux.dev; a=ed25519;
 pk=pSsISLZF2ubEjJRmslsa6Ps4W3yAuPY7yaircQTlQQU=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_085958_191904_612B9A3E 
X-CRM114-Status: GOOD (  12.28  )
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
X-Spam-Status: No, score=-18.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Select mux 0 and enable both pad buffers when gpiolib requests a line.
The DW APB GPIO controller controls the line direction.

Treat a nonempty function as GPIO when all its pins use mux 0, so strict
controllers accept GPIO-only DT states. Return -ENOTSUPP for unsupported
GPIO persistence.

Signed-off-by: Ze Huang <huang.ze@linux.dev>
---
 drivers/pinctrl/pinctrl-k230.c | 44 ++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)

diff --git a/drivers/pinctrl/pinctrl-k230.c b/drivers/pinctrl/pinctrl-k230.c
index 668bb3c4dfbd..48e9fab6a8d7 100644
--- a/drivers/pinctrl/pinctrl-k230.c
+++ b/drivers/pinctrl/pinctrl-k230.c
@@ -20,6 +20,7 @@
 #include "pinconf.h"
 
 #define K230_NPINS 64
+#define K230_MUX_GPIO 0
 
 #define K230_SHIFT_ST		(0)
 #define K230_SHIFT_DS		(1)
@@ -356,6 +357,8 @@ static int k230_pinconf_set_param(struct pinctrl_dev *pctldev, unsigned int pin,
 		else
 			val &= ~K230_PC_SL;
 		break;
+	case PIN_CONFIG_PERSIST_STATE:
+		return -ENOTSUPP;
 	default:
 		return -EINVAL;
 	}
@@ -458,11 +461,52 @@ static int k230_set_mux(struct pinctrl_dev *pctldev, unsigned int selector,
 	return 0;
 }
 
+static bool k230_function_is_gpio(struct pinctrl_dev *pctldev,
+				  unsigned int selector)
+{
+	struct k230_pinctrl *info = pinctrl_dev_get_drvdata(pctldev);
+	const struct k230_pmx_func *func = &info->functions[selector];
+	bool has_pins = false;
+	unsigned int i, j;
+
+	for (i = 0; i < func->ngroups; i++) {
+		const struct k230_pin_group *grp = &info->groups[func->group_idx[i]];
+
+		for (j = 0; j < grp->num_pins; j++) {
+			if (grp->data[j].func != K230_MUX_GPIO)
+				return false;
+			has_pins = true;
+		}
+	}
+
+	return has_pins;
+}
+
+static int k230_gpio_request_enable(struct pinctrl_dev *pctldev,
+				    struct pinctrl_gpio_range *range,
+				    unsigned int pin)
+{
+	struct k230_pinctrl *info = pinctrl_dev_get_drvdata(pctldev);
+	int ret;
+
+	/* Select GPIO and let the GPIO controller drive direction. */
+	ret = regmap_update_bits(info->regmap_base, pin * 4,
+				 K230_PC_SEL | K230_PC_IE | K230_PC_OE,
+				 (K230_MUX_GPIO << K230_SHIFT_SEL) |
+				 K230_PC_IE | K230_PC_OE);
+	if (!ret)
+		k230_pins[pin].drv_data = NULL;
+
+	return ret;
+}
+
 static const struct pinmux_ops k230_pmxops = {
 	.get_functions_count	= k230_get_functions_count,
 	.get_function_name	= k230_get_fname,
 	.get_function_groups	= k230_get_groups,
+	.function_is_gpio	= k230_function_is_gpio,
 	.set_mux		= k230_set_mux,
+	.gpio_request_enable	= k230_gpio_request_enable,
 	.strict			= true,
 };
 

-- 
2.56.1


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
