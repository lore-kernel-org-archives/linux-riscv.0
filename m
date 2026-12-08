Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06257606A6A1
	for <linux-riscv@archiver.kernel.org>; Tue,  8 Dec 2026 19:06:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tMtPQ19O;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Drep/K59
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=lDhNTcIrWs7wfrQ+ld74eJHBcsiSmgn1KJ8bqDonM08=; b=tMtPQ19Ole30MsIC7ULGEFSfy/
	GklN1WmaXhbC9edHJ2G4favBSZ3V36sRlTIBrKoonw/YokslAO9Q/UtDyGEGedXbnc7h26lrBpxTI
	HkceDpJWxgdplwEJDHcOJn0esYlbU2F546RhCfGJQH4+PxY4wVJRdh9OdXjdWr34khe2BWU7/z9un
	kgbhnPAH+P1dvdFdv0XMGu2cBpCKSlzj0AZuNvUN4Go7w8q+n/VsN1mA3Kv9dCyb72/tJK0rUg0TH
	WiiK5LTqv9K+e43sNNCH9TmuDalrUo1+S8FFwRG1SZB+NriI5PK9GHYbCeq+skkrBHZG/dMAEPq9C
	cJMHG4uw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb0WE-0000000A4Uk-27MZ;
	Tue, 08 Dec 2026 19:06:30 +0000
Received: from out-217.mta0.migadu.com ([2001:41d0:1004:224b::d9] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb0WB-0000000A4Tn-0ysQ
	for linux-riscv@lists.infradead.org;
	Tue, 08 Dec 2026 19:06:28 +0000
X-Envelope-To: linux-riscv@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=5cpYTLVZcVZtTvUU2NR/mm6PnurV/1MNJm8KPm8qnho=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796756785; v=1; x=1797361585;
 b=Drep/K59BmpguxNP3SRW2Xw1NqwAuKZh9sPW3kTTKeVGfPh8AwQbUSWzW0gzUTkRImK2mhAi
 wH9nwIdbuwO2uqXniZxF4cPjToKO33f/BCD5ypzIkoNLP2rzcy7yge0ZXWCJgH1Geqeq7Q1Mg8z
 xla800ZUleYvUR2EghsTk1uU=
X-Envelope-To: linux-riscv@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 4a8b19674ad7e1f1;
	Tue, 08 Dec 2026 19:06:25 +0000
X-Mizu-Trace-ID: 4a8b19674ad7e1f1
X-Migadu-Flow: FLOW_OUT
From: Ze Huang <huang.ze@linux.dev>
Date: Wed, 09 Dec 2026 03:05:35 +0800
Subject: [PATCH 1/4] dt-bindings: pinctrl: canaan,k230: Describe the APB
 clock
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261209-zehuang-k230-b4-pinctrl-iomux-clk-v1-1-1412e6c93649@linux.dev>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796756753; l=1202;
 i=huang.ze@linux.dev; s=20260704; h=from:subject:message-id;
 bh=5cpYTLVZcVZtTvUU2NR/mm6PnurV/1MNJm8KPm8qnho=;
 b=EpP3gInF0mYgs+yvckXwQD+0vQrbwR9UUbTK8ijMuJCxm/NfPkaC9kLzr7lalhG7f5PTw5pgK
 8x3fp1VbKCwD3xVckGcAGMXnFBf6+5SLSHrrPmTrUxyWXQgx2nRpvVD
X-Developer-Key: i=huang.ze@linux.dev; a=ed25519;
 pk=pSsISLZF2ubEjJRmslsa6Ps4W3yAuPY7yaircQTlQQU=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_110627_580835_6499B2DA 
X-CRM114-Status: UNSURE (   6.41  )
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

Describe the clock used to access the IOMUX registers. Leave it
optional to allow existing DTBs without a clock specifier.

Signed-off-by: Ze Huang <huang.ze@linux.dev>
---
 Documentation/devicetree/bindings/pinctrl/canaan,k230-pinctrl.yaml | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/Documentation/devicetree/bindings/pinctrl/canaan,k230-pinctrl.yaml b/Documentation/devicetree/bindings/pinctrl/canaan,k230-pinctrl.yaml
index 0b462eb6dfe1..e7b7cdd3d872 100644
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
@@ -108,9 +112,12 @@ additionalProperties: false
 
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
