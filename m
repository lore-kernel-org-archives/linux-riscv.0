Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61104606A336
	for <linux-riscv@archiver.kernel.org>; Fri,  4 Dec 2026 06:02:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=feKlDqd2;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=dAKgfvV/;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=ieCzfFGZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:To:In-Reply-To:References:Message-Id:
	MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=vlkMBFAX4t/4ZofLYxICCFsZvRWHb5Zk+XdnlNV/dig=; b=feKlDqd2jk5xgalc9+2TLh3Qak
	Tqanu1GGNlCSeASFdB3adgb9F0XdbyUbamjA0xuYKCwHtD5uqYJsYxEn8FiV5lQyRLnm9BhO33Jpp
	+pG2fwYTlRbPBY6xpdM1gMEU8nCs4pRwzuEPAG4U0ItFeSCce5RKINU1hQ65xAbxuCjGXoazA6IFS
	ygB5rYKJZFkTTS6TmqsONBKJu12paTJsIr82OWArmVwch5+pULe+R3IDtN0sbWoCKy+yevEDN7MQQ
	pxKLxxckBLMv31Ps5yKRZY+3uIMjBSCo79C3TgmbltCnmZiQwebr8qsdc0rSRA5XwulPZBlTh5fHu
	3xJChGoA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZMNQ-0000000Gk0B-2js0;
	Fri, 04 Dec 2026 06:02:36 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZMNN-0000000Gjyy-1kQA
	for linux-riscv@bombadil.infradead.org;
	Fri, 04 Dec 2026 06:02:35 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=oIApzGuQ+Yv82wOB4uI8YaQOA+qTCrdwCi6LMP+ZId8=; b=dAKgfvV/C8O/XN28EbG/CSrqnb
	jpsFuYSrd2S3+0hU+iCOGJ54sMfreVLyLZpRDRyDfcliSIUWDH5YLzlJpVrC8pymDxV55wwuJ9s5Q
	+XMlYWiWgzMSgT5dTPadIPeSy4Uh1dQblauoRzIX5+gCumWUwqG7dh+nelf+7ahENnFdcaohrfvYA
	I7FXMdvTPjxnukKDBPMUSjUTvVwUzgTkhYfUOhGI097JOsEP2F7CBy+BKXcr/bQNotsNqBGUxQGnV
	IU4B8AlffuGtFuYIao0Qg37AH8tdIVforCznWza/V+Hw3MwDlKKXDxqt/h9PeO21KMTzzmzeZJvzP
	usmymlcw==;
Received: from smtpbgau1.qq.com ([54.206.16.166])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZMNH-0000000E1bS-0E6v
	for linux-riscv@lists.infradead.org;
	Fri, 04 Dec 2026 06:02:32 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.spacemit.com;
	s=mxsw2412; t=1796364103;
	bh=oIApzGuQ+Yv82wOB4uI8YaQOA+qTCrdwCi6LMP+ZId8=;
	h=From:Date:Subject:MIME-Version:Message-Id:To;
	b=ieCzfFGZbo6T1st3KbL1Of1ztdIEH+4bfrFEAjhTNncSKnlnIdpgU3cx5eWyq/YjO
	 mPEl9NiJDXAlv1Si4qm3N4FLnEH8gDpioOhuafRjHAlyT7h5OIY8chaE/qV0sH50x6
	 qoP8S83AIOEHKKvvKNYk4cs/pCw29CLIk1ThCcao=
X-QQ-mid: esmtpgz15t1796364102t3b98aab8
X-QQ-Originating-IP: 2N9jc/XZbYjMyqCRkMLgxEgbpqT6ZYGGVpL6BOr/bP4=
Received: from = ( [183.48.244.222])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Fri, 04 Dec 2026 14:01:38 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 10077798601688367238
EX-QQ-RecipientCnt: 18
From: Troy Mitchell <troy.mitchell@linux.spacemit.com>
Date: Fri, 04 Dec 2026 06:01:31 +0000
Subject: [PATCH v5 1/5] dt-bindings: timer: Add SpacemiT K1 timer
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261204-spacemit-soc-timer-v5-1-c863b6ffc645@linux.spacemit.com>
References: <20261204-spacemit-soc-timer-v5-0-c863b6ffc645@linux.spacemit.com>
In-Reply-To: <20261204-spacemit-soc-timer-v5-0-c863b6ffc645@linux.spacemit.com>
To: Troy Mitchell <troy.mitchell@linux.spacemit.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Thomas Gleixner <tglx@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Yixun Lan <dlan@kernel.org>, 
 Philipp Zabel <p.zabel@pengutronix.de>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2646;
 i=troy.mitchell@linux.spacemit.com; h=from:subject:message-id;
 bh=pobP7exYWnTaBrnQZQ4LzJSm5kx+ykJf1qMLPfyky+4=;
 b=owGbwMvMwCU2g/N9w09jE33G02pJDNlC4TaBt4Ti/tdbf91+UfLBjn9yeT9FfwYfqf66+rhi5
 N3E7SaJHaUsDGJcDLJiiizdD3i2FfhE2RYIFPrCzGFlAhnCwMUpABPR3MnIsISDUenqt0VMGz79
 6rjP56wQtfq90KUdUiJnNqbl/vm9Opfhf9DWsjO8cckPDzh2dGebti7Irjok0dOsZtbLXh1Z1Wj
 DAgA=
X-Developer-Key: i=troy.mitchell@linux.spacemit.com; a=openpgp;
 fpr=3FE5535CF1B0E658E57DB59BAE1C2FBEA7DB42E1
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpgz:linux.spacemit.com:qybglogicsvrgz:qybglogicsvrgz3a-0
X-QQ-XMAILINFO: N0yntFC9EIUMziUlJ7Je1wfdiSUz59WWlSzWKgF8lO1mnUKvrf0ywdqi
	SESDavxaZpqElAUCy8nxRy8aGUznE6iUuzxykBde29oaYOJV0aWBZAHayOnWFivypgu8UPR
	V48rR0Q3VHoQ1ZK/kZCH1YhplPo8mpAMeDXcYu2tzHNj2nLDJtRme2VQ73PBEAmroMBu9ev
	CSlkBh3kTLfwCSpALMKg0R0Z4SPYoD7jmT7G+lTu6SEgQQmqAm133ecH9nuS2RVbtV9X+bY
	oeyJEncIE5bjy8QldGV5wbgqG0k25tuEdXFvfPeJqOTuI/w/KuXJp7Qj8s5LKumMUwWD2wD
	VnF1nbEVnZ+1AF5bNPAmtomQMEDnRnxMiRHm6oeZIfvP6AEneHHMNK9w3s07j6/Jw9yHFKa
	HKWnKiSFL1esG0cCGtUIWuX8WI8/pQa8pXQjNV3Kga5XcJIkTTHdeqw6tiMlcnPnQGXKLwx
	vNNatkwDGfRjRroL96xp4ub2VR2NlveZjGH0qDmXR5ZpONiwglhLPyyf5/FtHoge5cGpa/o
	/ovyBsgW8Kr0jPZdItD6A5fzD4kOnlE3p9EtVk8ojwO21JSx/9AUp+QB3zje4LYz9214XCT
	7Tsm/vqoQd99sye3CI+vmZ7GSEbrDQtDan+XtOTnTtaHsYavsxXgXrTumFH7X0Le+ht7LIl
	1ibJy26mG130r58zrKSi+x4Per0OiIIfkohCCnf/dzw95Keek2q4APlW4E0/62vu3w8BQRM
	pXN0dKFkmMVl2CMPQAIlCxvMuTsspec8WbFFjPA3ERSrmtehLN2Pub+Vb9kFiY3y4kGyc7c
	0fobJab3RAsV1lkpCHDzd4DSrnGQ4bzhtsKVwnbddtwxHNVIbLPGrzCa8w5zJsMC6P0ijh5
	TC6Y9RCDnB3GBDCGo0Yc2XXGG3mLZeztk9z5xZHH0GcSgvXkCE/B+GQWnc7sLkjOWO73OeY
	T0BEa+m6l+AtGfap89JGxT36awcagsTUfpH58VWgvFouvrz83j2ErYAfV6BN8RsCcMVkNcw
	m34IQEU8vW8TDpI0uAJYF0VHY9J3vRYg3aD66M992R/FW8RyEuy7pU0XeSg+zlw8BbaESwN
	VDPwr4G1F2UopWKqfB3rDhtw6UZ66oi8aNFEMZS1sRFhmuWcTo0+0XEFrr7eq4oHlr3N7oq
	8RgJGhfzBud5P5cXg29m/Z2C9g==
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
X-QQ-RECHKSPAM: 0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_060228_694651_60D045FB 
X-CRM114-Status: GOOD (  10.50  )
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
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org, spacemit@lists.linux.dev, Iker Pedrosa <ikerpedrosam@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The SpacemiT timer block provides three 32-bit counters, each with three
match comparators and an interrupt output. Describe its register range,
interrupts, functional and bus clocks, and reset.

K3 uses the same register interface, so describe its timer with a
SoC-specific compatible followed by the K1 fallback.

Reviewed-by: Iker Pedrosa <ikerpedrosam@gmail.com>
Reviewed-by: Anand Moon <linux.amoon@gmail.com>
Signed-off-by: Troy Mitchell <troy.mitchell@linux.spacemit.com>
---
 .../bindings/timer/spacemit,k1-timer.yaml          | 71 ++++++++++++++++++++++
 1 file changed, 71 insertions(+)

diff --git a/Documentation/devicetree/bindings/timer/spacemit,k1-timer.yaml b/Documentation/devicetree/bindings/timer/spacemit,k1-timer.yaml
new file mode 100644
index 000000000000..769cb78a8487
--- /dev/null
+++ b/Documentation/devicetree/bindings/timer/spacemit,k1-timer.yaml
@@ -0,0 +1,71 @@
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
+  interrupts:
+    minItems: 1
+    items:
+      - description: Counter 0 interrupt
+      - description: Counter 1 interrupt
+      - description: Counter 2 interrupt
+
+  resets:
+    maxItems: 1
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - clock-names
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
+        interrupts = <23>;
+        resets = <&syscon_apbc RESET_TIMERS1>;
+    };

-- 
2.56.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
