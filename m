Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93384606A681
	for <linux-riscv@archiver.kernel.org>; Wed, 16 Dec 2026 17:01:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cuZKAI46;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=R/+vwuB0;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=s1F1qXYd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=L2NxUan8TMbFHkSKozS4KfRl4ujAqVf5PSiUvU5TspA=; b=cuZKAI46PmyOJlo7HL6erH6r/O
	TNqktF5XuKTvidK5woYzS8Qv17IIKYnKrxOOWnhgFiWty2auTe3Qokm8RaT/V/YXUiWYwEBCz6pnp
	ua3uAffDU3xLbKG/cf//gbslKGdL6YCQm5e/WlkOpbcIcn/Nft/HRZ5UKXK4xy+RM/uppxxFxKeQ7
	uJe3TzL+ldv+K3EWPxCSXrZqZPYt62j8vOej5iEWadg7iLPls5CWenbcjDZsBS4NHyX2Fr5Dpnmpc
	GwhzSWKA+5yNMeWrkWg583AZI3hll/Bt7hc4SdPowg/TytG22ZJhA2zVu63R7jDeBgykUoixJJ+2H
	Uc2wSYCA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdsNS-0000000EXDX-0iEp;
	Wed, 16 Dec 2026 17:01:18 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdsNQ-0000000EXCg-2l6U
	for linux-riscv@bombadil.infradead.org;
	Wed, 16 Dec 2026 17:01:16 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=Z+BZH3aL2l1Bi5QEtdEuq4sTm9atPhgb1rgprkADDq0=; b=R/+vwuB0DWCaEhW7CTOeQJOVR4
	H1NKf5r5/MGg2H9Z0fgoydAE0nJgQ1nZgChiphItw6xSqWDB32k0aEYlRvRcvYvD8k261q8IZF0M/
	gkOWiVUdddT+Sr/hCxahE0PtvTYDI66E6DqmofkdnCwK3cYx36K9r0UjtIkyrnyfjblBREqr6qsGA
	GJqcLG4uAO3kp4TISH0A38RQ/DahHELyoCU04AEPdXAb7xphBloK/M4977MJsWxkgwwgX2eZOKJ9r
	XnXG6H/gMgdEiOzBjMnbYE320GvGDW+Ge+F3+eyK2F11YAt7cVmjI6j1fbupDqpPqUpwZUlxemDyj
	bB1piDWQ==;
Received: from out-41.mta0.migadu.com ([2001:41d0:1004:224b::29] helo=mta0.migadu.com)
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdsNH-00000006mO4-1E6x
	for linux-riscv@lists.infradead.org;
	Wed, 16 Dec 2026 17:01:15 +0000
X-Envelope-To: linux-riscv@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=9tLFtVQ3lm7of4ibPzI/YpCKXnKaZIkqeOU8L5RL9Io=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797440462; v=1; x=1798045262;
 b=s1F1qXYdqaN6YPuXcb2za7UXVbuC6/IAx+i6VrCoD0QhflataJlZVWlNsivhFFMWglUgOLDh
 iofq3A+WwtBWLx7H85ATcktFJp04HcH35uBf/OzEbwaL5uzCQhkZ7Xr6UCq6KLPXmmeQuUD1THU
 DJDkLCAiqg4T4kFjVen03Kd8=
X-Envelope-To: linux-riscv@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id bfaa94573b1845af;
	Wed, 16 Dec 2026 17:01:02 +0000
X-Mizu-Trace-ID: bfaa94573b1845af
X-Migadu-Flow: FLOW_OUT
From: Ze Huang <huang.ze@linux.dev>
Date: Thu, 17 Dec 2026 00:59:48 +0800
Subject: [PATCH v2 1/4] dt-bindings: pinctrl: canaan,k230: Require the APB
 clock
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261217-zehuang-k230-b4-pinctrl-iomux-clk-v2-1-c22810a91272@linux.dev>
References: <20261217-zehuang-k230-b4-pinctrl-iomux-clk-v2-0-c22810a91272@linux.dev>
In-Reply-To: <20261217-zehuang-k230-b4-pinctrl-iomux-clk-v2-0-c22810a91272@linux.dev>
To: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Ze Huang <18771902331@163.com>, 
 Conor Dooley <conor@kernel.org>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>, Xukai Wang <kingxukai@zohomail.com>, 
 Troy Mitchell <TroyMitchell988@gmail.com>
Cc: linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org, 
 Ze Huang <huang.ze@linux.dev>, Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797440410; l=1380;
 i=huang.ze@linux.dev; s=20260704; h=from:subject:message-id;
 bh=9tLFtVQ3lm7of4ibPzI/YpCKXnKaZIkqeOU8L5RL9Io=;
 b=ywvngDmlIjCDPrIBk4r/tRqEj3Az9Dx6MsVUPzEOo8IzQIBeIa6zyhtdTzDVAWIT/JOpbfXls
 shotnWV2qWuB3cHzjOsnZ2sT9aMTmqYe8tt7J++DWThADasrKK1huMq
X-Developer-Key: i=huang.ze@linux.dev; a=ed25519;
 pk=pSsISLZF2ubEjJRmslsa6Ps4W3yAuPY7yaircQTlQQU=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_170107_262726_027102EC 
X-CRM114-Status: UNSURE (   7.88  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -0.2 (/)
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

The K230 IOMUX registers cannot be accessed with the APB clock gated.
Require the clock in the binding so DTs describe the hardware
dependency.

Fixes: 561f3e9d21a1 ("dt-bindings: pinctrl: Add support for canaan,k230 SoC")
Signed-off-by: Ze Huang <huang.ze@linux.dev>
---
 .../devicetree/bindings/pinctrl/canaan,k230-pinctrl.yaml          | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/Documentation/devicetree/bindings/pinctrl/canaan,k230-pinctrl.yaml b/Documentation/devicetree/bindings/pinctrl/canaan,k230-pinctrl.yaml
index 0b462eb6dfe1..ffc3a8e148b6 100644
--- a/Documentation/devicetree/bindings/pinctrl/canaan,k230-pinctrl.yaml
+++ b/Documentation/devicetree/bindings/pinctrl/canaan,k230-pinctrl.yaml
@@ -21,6 +21,10 @@ properties:
   reg:
     maxItems: 1
 
+  clocks:
+    description: APB clock for the IOMUX registers.
+    maxItems: 1
+
 patternProperties:
   '-pins$':
     type: object
@@ -103,14 +107,18 @@ patternProperties:
 required:
   - compatible
   - reg
+  - clocks
 
 additionalProperties: false
 
 examples:
   - |
+    #include <dt-bindings/clock/canaan,k230-clk.h>
+
     pinctrl@91105000 {
         compatible = "canaan,k230-pinctrl";
         reg = <0x91105000 0x100>;
+        clocks = <&sysclk K230_SYSCTL_IOMUX_APB_GATE>;
 
         uart2-pins {
             uart2-pins-cfg {

-- 
2.56.1


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
