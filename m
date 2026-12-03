Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCC72606A336
	for <linux-riscv@archiver.kernel.org>; Thu,  3 Dec 2026 12:24:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Kid97f7H;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n8+snafc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=oQk8hYEAAvmW8EwyWUM6puotwTKnmQ9Qze14856fFTQ=; b=Kid97f7HcJv3FGHQBCzOQ2pkt8
	1HukTqnXKyTDV0t8nrxaJ6ohQNlVr4mqlj/MfB4cwk+QTw8mx4DQoYwoQXZqOjvNOjzjRzWUN7vca
	GXWJgndBmPf7UMVqpDw0a6NUiqZmSqrcA9RbZLjHUATqSh56ChzalOoIJvW4SOIOJT4SVhp+kiPDu
	Z+UtwkVrVExCUZlq9T2k4bc/cPo756k7830Hl0C2qEuyQMjZaClrC8rqygFgDx8fN9IJpRWVxYorh
	KUnAFitHi4eq2QafioNGU6DesXKwHmTGyUZRKcJDGX1Mc8jeMRVmfRMwhzgp8Qc+Ur9QN2HRihnda
	eoO0gXUg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ5rh-0000000EZRw-0eg8;
	Thu, 03 Dec 2026 12:24:45 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ5re-0000000EZR6-2fqg
	for linux-riscv@lists.infradead.org;
	Thu, 03 Dec 2026 12:24:43 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 83CE043E52;
	Thu,  3 Dec 2026 12:24:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 501A91F00893;
	Thu,  3 Dec 2026 12:24:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796300681;
	bh=iVr4bFZjUbEOpKhhfNrirlv8oZkgQUM1ND9iD48XUCg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=n8+snafcYcZw2Cjwz8TihCJkHrIietHlaNkrv2THamEavl3Zy9WpNCmTjHxktzQOH
	 qTVjAWR5j+LwM0U7TCC/oLhlTa3CZbM3YcA49+GwSu7680dVNuiy2DljkkMj54zZ4V
	 PLe568TIje2mMVYqn8pmt1Kni4n0t2S1nhDwkL2phYbIVwsnqtpwpU07OkZsW9sYZk
	 Xg/wDfeoulkPbee8TCwAKHrsJzs0na72YdC8Sbfg7MTLxu/w0ZeYgxTX/fbjctzkdr
	 MakehvI7M5BMt5mWtQDP0BG9KgDM19B9rZa2blfG0u29Wt3sTzExgvxnBMQt5FRbVs
	 ovOP387oUReuA==
From: Yixun Lan <dlan@kernel.org>
Date: Thu, 03 Dec 2026 12:23:52 +0000
Subject: [PATCH v10 1/2] scsi: ufs: spacemit: dt-bindings: Add UFS
 controller for K3 SoC
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261203-08-k3-ufs-support-v10-1-d7120b1be330@kernel.org>
References: <20261203-08-k3-ufs-support-v10-0-d7120b1be330@kernel.org>
In-Reply-To: <20261203-08-k3-ufs-support-v10-0-d7120b1be330@kernel.org>
To: "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 "Martin K. Petersen" <mkp@kernel.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, 
 Avri Altman <avri.altman@sandisk.com>, Bart Van Assche <bvanassche@acm.org>, 
 Bean Huo <beanhuo@micron.com>, Stanley Jhu <stanleyjhu@google.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>
Cc: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>, 
 Aurelien Jarno <aurelien@aurel32.net>, 
 Jennifer Berringer <jberring@redhat.com>, 
 Trevor Gamblin <tgamblin@baylibre.com>, linux-scsi@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-riscv@lists.infradead.org, 
 spacemit@lists.linux.dev, linux-kernel@vger.kernel.org, 
 Yixun Lan <dlan@kernel.org>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2543; i=dlan@kernel.org;
 h=from:subject:message-id; bh=ivooKM96SljHLqxL87Ozdq/dzkstOfA1jTQwgvew77U=;
 b=owEB6QIW/ZANAwAKATGq6kdZTbvtAcsmYgBrEV9yYDosGNrGKg2l7bLwcr9eP2XGJHaYxLPnl
 tzdQPnDr7eJAq8EAAEKAJkWIQS1urjJwxtxFWcCI9wxqupHWU277QUCaxFfchsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDJfFIAAAAAALgAoaXNzdWVyLWZwckBub3RhdGlvbnMub3BlbnBncC5
 maWZ0aGhvcnNlbWFuLm5ldEI1QkFCOEM5QzMxQjcxMTU2NzAyMjNEQzMxQUFFQTQ3NTk0REJCRU
 QACgkQMarqR1lNu+3C5A/+I8DXcpnVpyn7ymFr4MNifPSCyVJ3z0Q0EcGr27+1R8XcZNsR5eshn
 ckV2pZ/7qf+1jQBkUdSoGqUjDIQ8aX6O8EYHedH/ys615rIWmZ/ct/heUyd9+/Lk75OrMw/cZcN
 j4b0QffHS5C4XdN76MxDTDu9UUJJ3sYC95rBzecuCH7jtyvqbsyEQfxRJnXldMKeiED5N+7xp4/
 wub9JQbE4VVvLWJ1E6S47STcZOKcTr2mkW59q2XcJlv/Bu4AyNOxUNWyWxeoGtA/mXX5mwg3MLo
 YbcwfI3yt04BvUsDgKF+NTYf8Yo9OSjR98yWJHyiGycO6ZOdKecWNiyla1fVHKHXY+C2Mw06b2j
 MTHPe/x2GFEdKgbC4FGNx37G12b/q9iThj1ikA5uyLauZSG376ET2QsvOy324gTVj6S8ttaf750
 v25Tv8IWRfKM6wfP1+3bDfuqxFqP26AUCdhdlWv7veEVliwuiqbiTB3AkQj7pAUEY9hThndWVAa
 KJ/lpbMy5wUxKCdTgNHT620yzTgaL5p5yocJfqOlTJVXDxsPdgaEn8pEx+8eIFOFFCFF9nCIecN
 uqdaeX8Yd0a5qzK8sFacctAKhbOCTob+wbwsT3gn4E1xkpivZHPgDrK8Db6F+yhQ/E2zXWUvi+Z
 TViDe7nf+7Qozm+sx6ZFwrtsCzavQQ=
X-Developer-Key: i=dlan@kernel.org; a=openpgp;
 fpr=50B03A1A5CBCD33576EF8CD7920C0DBCAABEFD55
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

Document the compatible for UFS (Universal Flash Storage) Host Controller
which found in SpacemiT K3 SoC chip. Its features are listed below:

- Compliant with MIPI UniPro v1.61 specification.
- Compliant with M-PHY v3.0 specification.
- Compliant with UFS HCI v2.1 specification.
- Supports up to 2 Tx and 2 Rx lanes, up to HS-GEAR3 5.8 Gbps per lane.
- Supports standard low-power hibernate to reduce power consumption.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Yixun Lan <dlan@kernel.org>

---
Changes in v8:
- rename to "ref_clk" clock
  UFS core will search specific "ref_clk" clock, retrieve the frequency,
  and then set bRefClkFreq, see ufshcd_parse_dev_ref_clk_freq() and
  ufshcd_set_dev_ref_clk(). It will also set keep_link_active feature.
---
 .../devicetree/bindings/ufs/spacemit,k3-ufshc.yaml | 56 ++++++++++++++++++++++
 1 file changed, 56 insertions(+)

diff --git a/Documentation/devicetree/bindings/ufs/spacemit,k3-ufshc.yaml b/Documentation/devicetree/bindings/ufs/spacemit,k3-ufshc.yaml
new file mode 100644
index 000000000000..2d1b066b4187
--- /dev/null
+++ b/Documentation/devicetree/bindings/ufs/spacemit,k3-ufshc.yaml
@@ -0,0 +1,56 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/ufs/spacemit,k3-ufshc.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: SpacemiT K3 SoC UFS Host Controller
+
+maintainers:
+  - Yixun Lan <dlan@kernel.org>
+
+properties:
+  compatible:
+    const: spacemit,k3-ufshc
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    maxItems: 2
+
+  clock-names:
+    items:
+      - const: axi
+      - const: ref_clk
+
+  resets:
+    maxItems: 1
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - clock-names
+  - resets
+
+allOf:
+  - $ref: ufs-common.yaml
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/spacemit,k3-clocks.h>
+    #include <dt-bindings/reset/spacemit,k3-resets.h>
+    #include <dt-bindings/interrupt-controller/irq.h>
+    ufs@c0e00000 {
+        compatible = "spacemit,k3-ufshc";
+        reg = <0xc0e00000 0x40000>;
+        clocks = <&syscon_apmu CLK_APMU_UFS_ACLK>,
+                 <&syscon_apmu CLK_APMU_UFS_REFCLK>;
+        clock-names = "axi", "ref_clk";
+        resets = <&syscon_apmu RESET_APMU_UFS_ACLK>;
+        interrupts = <135 IRQ_TYPE_LEVEL_HIGH>;
+        lanes-per-direction = <2>;
+    };

-- 
2.56.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
