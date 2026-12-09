Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA9C2606A335
	for <linux-riscv@archiver.kernel.org>; Wed,  9 Dec 2026 06:14:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=c6s+7Pqb;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=odaWFDNN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:To:In-Reply-To:References:Message-Id:
	MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=cfjmPvBH+1wtGYidbsOzQtRBu8DQihhV6WPc9btPUMQ=; b=c6s+7PqbU9aRBDArtOXJCyfe+8
	jVhCp6Vr8MampEuZa9tI0FuT9R2M24py5E3t4ffGhdDNJ4/Hub8G/KbUZjTXEaAaHPQQ/uFg/qJj+
	uF0wmTEQSJhHVTczRsoOLc/Kf/T5oFODdKe/Vf1Ia6YH5+QX6k6C1F6DBnTL8rn2KUlLVr24LTAyN
	rBzTfsYN53cNDwPO7db3F1Slj+Fj/0Vm7cQGkx75arcmTsROYfeEmG7i9JS6ijYOQ6peScdv/zb0C
	cSFKxz2pknx8q4I7AiVKrVzsCCDEXZb3azrrR8yixHBbBZ0TVV+p95QDgHPSk4pUKQKDHrn34jQEl
	WbOWE1Ug==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbAwK-0000000AwMz-1ZiD;
	Wed, 09 Dec 2026 06:14:08 +0000
Received: from smtpbgau2.qq.com ([54.206.34.216])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbAvq-0000000AwGv-0czp
	for linux-riscv@lists.infradead.org;
	Wed, 09 Dec 2026 06:13:59 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.spacemit.com;
	s=mxsw2412; t=1796796775;
	bh=ayIzo2Wc3g5fJllmFwMCP1Xy4j9c1Op2bdvU5ix+oQo=;
	h=From:Date:Subject:MIME-Version:Message-Id:To;
	b=odaWFDNNIBupxKC5rsGHd+K81RHYMi4059N8aEgQbRigtt2f1LflhE+qB55u7/KUw
	 2otQSxHsguSrVBJWhbAbCp7wpyfNhHEWIsNddEmuaqqfcnDJrNQLsSlT4ZX/AgVhF6
	 YZvjFxPjfITP6tCjcBiy7FkyGrnY4qV+cQvCL860=
X-QQ-mid: zesmtpgz5t1796796774t2f258afc
X-QQ-Originating-IP: x7EmivKHr4x3zL8dKaF9fYRipd2TInG8msR2u4asljc=
Received: from = ( [183.48.245.196])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Wed, 09 Dec 2026 14:12:50 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 14186793048291445957
EX-QQ-RecipientCnt: 18
From: Troy Mitchell <troy.mitchell@linux.spacemit.com>
Date: Wed, 09 Dec 2026 06:12:45 +0000
Subject: [PATCH v6 1/5] dt-bindings: timer: Add SpacemiT K1 timer
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261209-spacemit-soc-timer-v6-1-88c540359468@linux.spacemit.com>
References: <20261209-spacemit-soc-timer-v6-0-88c540359468@linux.spacemit.com>
In-Reply-To: <20261209-spacemit-soc-timer-v6-0-88c540359468@linux.spacemit.com>
To: Troy Mitchell <troy.mitchell@linux.spacemit.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Thomas Gleixner <tglx@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Yixun Lan <dlan@kernel.org>, 
 Philipp Zabel <p.zabel@pengutronix.de>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3236;
 i=troy.mitchell@linux.spacemit.com; h=from:subject:message-id;
 bh=RaLkPYeH5LWPT3SSaVjK01hMY+f0mpwOacYJ0+Ek80I=;
 b=owGbwMvMwCU2g/N9w09jE33G02pJDNkSH2MN3nc6XqxXcLx9JMhM09ruwe7yey+fhCkv3pcf5
 nerdQZvRykLgxgXg6yYIkv3A55tBT5RtgUChb4wc1iZQIYwcHEKwERuNzEyvE8V/X7qT9REDY+A
 l/W8901D1Z/MnCW+U33BUYdV1n8iZRkZzrR1XZIwsZucbsgZodsV57xf2jH2oOQrJbebFW8+zax
 lAAA=
X-Developer-Key: i=troy.mitchell@linux.spacemit.com; a=openpgp;
 fpr=3FE5535CF1B0E658E57DB59BAE1C2FBEA7DB42E1
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:linux.spacemit.com:qybglogicsvrgz:qybglogicsvrgz3a-0
X-QQ-XMAILINFO: OZOAzr6jUwl4cUjvJYJYq8V+pCB+de97BfASDnzEBBHD4N8lCBUYGRqj
	wX7cTi/jbZrnYhhUCYGryqty9Rq4zWwSb6CvbwzqnRphHV5PiWimuD3fjV9veZsBJhoP/x4
	p9X2tcyU8aL0NhW8+4+kiLDw2oo9+VpcXHxlniq1kIX6pk8N9dx8RorIVSyvU8amo+L6WjD
	b4POH8vQISLmDzqcvszOBdcouYi/srFGdU1fqwQvj62yKX3gtFNqDCi1WezjxnwTY7WMgIC
	UOUp7zwwuecczrUSautEV0oFu34xRZHHyV/KOC9Q203iHrCnIpSHzS5YQ14vX/na7Pef3Wl
	Vnqb2M9Cw+YuofXfJTQuuTCm4r5ka5L5jy/jHN6c0Uk9BVNtR+hzaPfNe67Xsb8TRLnlE7N
	mwFW3RDSGQXmttCRx0iBTpmJZmYylkLpfpUOM2LZ8pLwsQajxdo5Ak4TOEiUrQ70b6EjV07
	r/5bAMUx+FWTS0Pl0h32VnPJ9RTh322okCcmJJpM4h+YJE8FG8X30yRD9d2t1epWxDKIvrI
	ejEQoCpkxaS2cLcgir6c14GJdpP34xzrG3g8TJqGCfVnJvfq6NUPbu0K1k2uUfDAUl+aWL6
	E0mAgMUR3FPOPIEtXbk5K9wKk3boTNo5c6E2Pqt0eJlmO3gmEIWvGoFq8fwD/ogsa3LJhDj
	b/8TKJWDentl9lwIVzibagSMymBjwNlEZFilOjyUDQzoUQ90GScKNC0fnpgow04m+gnBR9e
	RUS4KTCPPCCP2GjwFVxRCWjPgva+vz9XtkjVv/++hrCJzXSvqHXcHr8Fu9OWkyopsP+2K6X
	pu9DVbvVSDXI7Lb4/8Ex7i5xKA7EIsddCoOukgSZsyH8JrG54XIzo0N1ar/CJSN+t12qgrs
	cORJdUs/47l1HZ0KvccpEsbpWkH8IPHU+bwoBdCFdeJQWYva0qIrv2YLd0JuLlK1c1VhBpY
	fQ8zVVkK7ESrTWeL5erjOY7Eym8mSK6uX/luFkOEx8v4m/oEMt1TtzwfGB7Y5cs3P1A5XtZ
	RO4lNVaV7XnZKdKKaITn8NVqCulUdQTz1eHCYqVowYWEXf9eL6HeAQNOFbRcpXtB6b3N6kK
	I3sQH5ENxVRY6NGywI9iTTxszmH29l2f4iJ4K0JwjIICBMRbEUxu3k=
X-QQ-XMRINFO: MPJ6Tf5t3I/ylTmHUqvI8+Wpn+Gzalws3A==
X-QQ-RECHKSPAM: 0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_221350_029700_67785C0E 
X-CRM114-Status: GOOD (  10.19  )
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
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org, spacemit@lists.linux.dev, Iker Pedrosa <ikerpedrosam@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The SpacemiT timer block provides three 32-bit counters with identical
registers, each with three match comparators and an interrupt output.
Describe its register range, counter selection, interrupt, functional
and bus clocks, and reset.

Each counter has its own interrupt output, and the three match
comparators of a counter share it. Let a node select the counter it uses
with spacemit,counter, so the node has exactly one interrupt. K1 and K3
use counter 0.

K3 uses the same register interface, so describe its timer with a
SoC-specific compatible followed by the K1 fallback.

Reviewed-by: Iker Pedrosa <ikerpedrosam@gmail.com>
Reviewed-by: Anand Moon <linux.amoon@gmail.com>
Signed-off-by: Troy Mitchell <troy.mitchell@linux.spacemit.com>
---
 .../bindings/timer/spacemit,k1-timer.yaml          | 78 ++++++++++++++++++++++
 1 file changed, 78 insertions(+)

diff --git a/Documentation/devicetree/bindings/timer/spacemit,k1-timer.yaml b/Documentation/devicetree/bindings/timer/spacemit,k1-timer.yaml
new file mode 100644
index 000000000000..9ff4768e93bd
--- /dev/null
+++ b/Documentation/devicetree/bindings/timer/spacemit,k1-timer.yaml
@@ -0,0 +1,78 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/timer/spacemit,k1-timer.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: SpacemiT K1 timer
+
+maintainers:
+  - Troy Mitchell <troy.mitchell@linux.spacemit.com>
+
+description:
+  The timer block contains three 32-bit up counters, each with three match
+  comparators and an interrupt output. Each counter can use the functional
+  clock or the internal 32.768 kHz clock and supports free-running and
+  periodic operation.
+
+properties:
+  compatible:
+    oneOf:
+      - const: spacemit,k1-timer
+      - items:
+          - const: spacemit,k3-timer
+          - const: spacemit,k1-timer
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    items:
+      - description: Functional clock
+      - description: APB bus clock
+
+  clock-names:
+    items:
+      - const: func
+      - const: bus
+
+  spacemit,counter:
+    $ref: /schemas/types.yaml#/definitions/uint32
+    enum: [0, 1, 2]
+    description:
+      Counter used by this node. The block contains three identical counters;
+      each counter has its own interrupt output, and the three match
+      comparators of a counter share that output.
+
+  interrupts:
+    maxItems: 1
+    description: Interrupt output of the counter selected by spacemit,counter.
+
+  resets:
+    maxItems: 1
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - clock-names
+  - spacemit,counter
+  - interrupts
+  - resets
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/spacemit,k1-syscon.h>
+
+    timer@d4014000 {
+        compatible = "spacemit,k1-timer";
+        reg = <0xd4014000 0x100>;
+        clocks = <&syscon_apbc CLK_TIMERS1>,
+                 <&syscon_apbc CLK_TIMERS1_BUS>;
+        clock-names = "func", "bus";
+        spacemit,counter = <0>;
+        interrupts = <23>;
+        resets = <&syscon_apbc RESET_TIMERS1>;
+    };

-- 
2.56.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
