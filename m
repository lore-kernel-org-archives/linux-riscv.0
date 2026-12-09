Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2816C606A32D
	for <linux-riscv@archiver.kernel.org>; Wed,  9 Dec 2026 10:40:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ODaQyad2;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=aupt3wQR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-Id:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=exEPpd+gKUlMuA0P5uNVbRHhXh+LnUQzZc7AxWj4UVg=; b=ODaQyad2Zf5oZaStY8ro8CzhlW
	NlW+i/B72PTdr9ww+pi8ukGV1TfGIf+NKZqDHliGPH4O2YhgXVijRrvzRPtMeQPP6S1x6e9dnrxIl
	UcXmzBtZm4i5QYpTdDvhD7LzL2GHxHWVh41o1RFZQL/6zjnwOIbKFIke/MYDRF3r0842yMD84YnTO
	ZYWNBBVEgD4FdZ7AF2gGz+CJ/cg1GIbuVe4t2Lt/sL4737iZWlZQj+x+mZivT17XQ0Z1wS1ecGhBn
	aesizb3v2tu9q6vEP8y4m09nu8tDGXmZlSt35Qrf7qYSUucVzD1MTEIR8uNYR8cdMVotiMGSYlK2n
	wywZ0vsg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbF6I-0000000BbnB-3zNa;
	Wed, 09 Dec 2026 10:40:42 +0000
Received: from mail-pf1-x431.google.com ([2607:f8b0:4864:20::431])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbF6E-0000000Bbj4-2tDk
	for linux-riscv@lists.infradead.org;
	Wed, 09 Dec 2026 10:40:41 +0000
Received: by mail-pf1-x431.google.com with SMTP id d2e1a72fcca58-8a4c72951b8so401669b3a.3
        for <linux-riscv@lists.infradead.org>; Wed, 09 Dec 2026 02:40:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1796812836; x=1797417636; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ye/1lxo8ap271nq8PZRvNpWap3J2zTr40lhY9WPhxCs=;
        b=aupt3wQRYMtXE1/xJjOa08IXySCh8Eel6lp6m0Fq8QPbcxpWCEi22UkdanMEx0KHW5
         RnpxjGQZDv8axjdBZ9PmzAhDZoAOUd8mZ7zpOaYWhlIbVOgO3ue+0ys4tMorN7AhKGY0
         QwO3sQgMX5neJKAO6nvSM0/rg09kGDTXxeIoQOBchuJGHbAm0r/fXDsJkUEvTmcre3Ap
         LujHpmr08umY4jFmVicUIn7tM378S6PlGAA65pvLefj7djlQQNxsw2P5wloFMxf7BFFR
         XuhitwRDgA6+MjQigItFhcYKbrcgGSK97izAGVV0SUcz2I/CB0VWki1SsiLjIReI8rIi
         i9ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796812836; x=1797417636;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ye/1lxo8ap271nq8PZRvNpWap3J2zTr40lhY9WPhxCs=;
        b=BLo+3nPBBQ7MXIwncnKLeUxhQGKFExqS5BZreBPnLKWMM4y1E4VI1HdFN5+Vc28MaG
         a0IHYMppADCFT7Ixkjy0Zd3MhGc4hFoa06u1HAkz/u7LtKBbvYZR756j2grOL4lWPbaf
         2JlfjBdE+sERM3ghKTY81iaP6Lco1MMRTp1QgBh9qyN+eP7ZEQbKKnCydoZ0gPWuUR3X
         R+3xJMcWDKcF8zIppXXYQBubCICNeD4RftJCfZc7a7lwFN+3TGNfkRhPEnoSpfH6j3Sl
         dr4i8VhjUd9qRC/p9j6Btl24LQ64szDNuwbfjzB5kY63zIuShDP0GuGmix7+VXCo04mh
         wYzQ==
X-Forwarded-Encrypted: i=1; AL+hErGJFGT0vXMzd1yfE17PKmq17fCPgaDFfrRc8eytH4cW0Xw7RwlSeoNfMMisYeFU5khhfd4K58gDKBryLQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uEC8ECSOEnmo9xz7QEaKJcqUJPEIO4s5P8Y1Q9Gtcx8tqDj+utC
	fAdlrIAA777vM6OiNHQ7Oq2AuXu9ZGp/pSsgzgObo8aQWtE2hRAn4O98+aLxWPxCOWY=
X-Gm-Gg: AZFdTZc/dvPajnCnd5CMlwmg3/lMOg0aeYGrHHVfJOFhc2G6VjnBg9uGcLetOS1B3vK
	28po1j0rVxPrIKQX5Ix6aRm0g1AxTSLoXSLBagFqHmEqLQHOsnMb8k8SAXDneKbBrraF/CfzL9c
	98cscd0AzDzTNfATHzhDJ9vKcZO7xzTE99R20+gnRvyC9+9hNcddIwKOQVgng9UjP1m4UgX43LM
	eJ0JOvJs5RAWz7yJOTD+aSbBVwCQyz9H82Z7lAMEsE8zH7KqSPeHFutGG0naEdXP1rX/rQGTzOc
	8vCr1sucIfq9lk4YHUvAvfXbXgkm3clnqgHuaS01aEKuMOgAVAGbVb/BsfYCkSlQuweTNhspI16
	Eprz0JPgWOOhKb7kKotDCPsmhUvDgqyozpAxLOg+ST4Jx3TTqX8JikRwt/NSC/1u2X32fyRZXRG
	OBYN2en3bUs9c/iUZDBPUXVPH+/82mOGh7XloNUPiBKqdyMSQsTyKBAvWSgVK5myoHxKkYwV4aU
	Y6ZBuVWQIslHrbnD2t/FHnwUNJEJOPVPObQ17kC+AnBYArkuTVmjg0abawjoy3TPMubfzvpd5BC
	SZgqoPzjm3HmiwXSWVX5la2gPBk=
X-Received: by 2002:a05:6a00:92a6:b0:8e0:5374:19a8 with SMTP id d2e1a72fcca58-8e4ff0fa9efmr2871446b3a.9.1796812835773;
        Wed, 09 Dec 2026 02:40:35 -0800 (PST)
Received: from localhost ([136.226.240.181])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fc378a16sm1395339b3a.39.2026.12.09.02.40.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 02:40:35 -0800 (PST)
From: Yu-Chien Peter Lin <peter.lin@sifive.com>
To: devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org
Cc: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	pjw@kernel.org,
	samuel.holland@sifive.com,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	peter.lin@sifive.com,
	jim.shu@sifive.com,
	zong.li@sifive.com,
	greentime.hu@sifive.com,
	robin.randhawa@sifive.com,
	raymond.mao@riscstar.com,
	anup@brainfault.org
Subject: [PATCH] dt-bindings: access-controllers: Add SiFive WorldGuard Checker
Date: Wed,  9 Dec 2026 18:40:31 +0800
Message-Id: <20261209104031.190581-1-peter.lin@sifive.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_024040_037593_72C8BE3D 
X-CRM114-Status: GOOD (  14.95  )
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
X-Spam-Status: No, score=-22.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add binding for the SiFive wgChecker, a programmable access controller
integrated in the interconnect fabric of RISC-V Worlds-capable SoCs.

At this initial stage, the binding is designed for M-mode firmware
to configure wgChecker partitions during platform initialization.
Linux typically runs as an untrusted World and does not require a
wgChecker driver; instead, it operates within the constraints enforced
by firmware-configured partitions.

wgChecker acts as an access-controllers provider, with consumers
(protected devices) referencing it via the standard access-controllers
phandle to declare their access requirements.

Link: https://github.com/riscvarchive/security/blob/main/papers/worldguard%20proposal.pdf
Signed-off-by: Yu-Chien Peter Lin <peter.lin@sifive.com>
---
Note: This patch is split from the RISC-V Worlds and SiFive WorldGuard DT
bindings series v3 [1]. It is submitted separately so that the pending
RV-Worlds ISA DT bindings do not block the review and integration of this
SiFive wgChecker binding.

[1] https://lore.kernel.org/linux-devicetree/20260812122131.1534906-1-peter.lin@sifive.com/
---
 .../access-controllers/sifive,wgchecker2.yaml | 178 ++++++++++++++++++
 1 file changed, 178 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/access-controllers/sifive,wgchecker2.yaml

diff --git a/Documentation/devicetree/bindings/access-controllers/sifive,wgchecker2.yaml b/Documentation/devicetree/bindings/access-controllers/sifive,wgchecker2.yaml
new file mode 100644
index 000000000000..a43dc737bfeb
--- /dev/null
+++ b/Documentation/devicetree/bindings/access-controllers/sifive,wgchecker2.yaml
@@ -0,0 +1,178 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+# Copyright (C) 2026 SiFive, Inc.
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/access-controllers/sifive,wgchecker2.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: SiFive WorldGuard Checker
+
+maintainers:
+  - Yu-Chien Peter Lin <peter.lin@sifive.com>
+
+description: |
+  The RISC-V Worlds ISA extension defines World IDs (WIDs) as architectural
+  identifiers that tag each system transaction with its originating context.
+  System integrators assign WIDs to execution contexts such as privilege
+  modes, trusted execution environments, or other isolation boundaries.
+
+  The SiFive WorldGuard Checker is a hardware firewall positioned in the
+  system interconnect fabric. It supports up to 32 WIDs and inspects every
+  transaction, evaluating the WID against access control policies encoded
+  in checker slots for each protected resource. Transactions from
+  unauthorized WIDs are blocked and reported as bus errors, interrupts, or
+  both.
+
+  This enables spatial partitioning of memory regions and memory-mapped
+  devices across execution contexts. Different address ranges can enforce
+  distinct policies, allowing isolated workloads to coexist with
+  hardware-enforced protection.
+
+  The wgChecker acts as an access-controller provider as defined in the
+  access-controllers framework. Protected devices are consumers that
+  declare their access policy via the access-controllers property.
+
+allOf:
+  - $ref: /schemas/access-controllers/access-controllers.yaml#
+
+properties:
+  compatible:
+    items:
+      - enum:
+          - qemu,wgchecker2
+      - const: sifive,wgchecker2
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+    description:
+      Interrupt line asserted when a WID access violation is detected and
+      interrupt reporting is enabled in the slot configuration (IR or IW
+      bits set).
+
+  "#access-controller-cells":
+    const: 1
+    description:
+      Specifies the partition identifier to reference a partition child
+      node that defines the access control region, WID permissions, and
+      access failure configuration. The special ID 0xFFFFFFFF indicates
+      that the consumer is not associated with any partition. No partition
+      applies to it and no access is granted.
+
+  "#address-cells":
+    const: 1
+
+  "#size-cells":
+    const: 0
+
+patternProperties:
+  "^partition@[0-9a-f]+$":
+    type: object
+    additionalProperties: false
+
+    properties:
+      reg:
+        maximum: 0xFFFFFFFE
+        description:
+          Partition identifier. Must be unique within the wgChecker node.
+          The value 0xFFFFFFFF is reserved and must not be used.
+
+      sifive,wg-region:
+        $ref: /schemas/types.yaml#/definitions/uint32-array
+        description:
+          Protected memory region encoded as a base address and size.
+        items:
+          - description: Upper 32 bits of the base address
+          - description: Lower 32 bits of the base address
+          - description: Upper 32 bits of the region size
+          - description: Lower 32 bits of the region size
+
+      sifive,slot-permissions:
+        $ref: /schemas/types.yaml#/definitions/uint64
+        description: |
+          64-bit WID permission bitmap. Each WID N uses two consecutive bits:
+            - bit[2*N]  : Read  permission for WID N
+            - bit[2*N+1]: Write permission for WID N
+          Set bits grant access.
+
+      sifive,slot-config:
+        $ref: /schemas/types.yaml#/definitions/uint32
+        maximum: 0x1F
+        description: |
+          Access failure configuration flags for this slot:
+            bit[0] (ER): report read  violations as bus errors
+            bit[1] (EW): report write violations as bus errors
+            bit[2] (IR): report read  violations via interrupt
+            bit[3] (IW): report write violations via interrupt
+            bit[4] (L) : lock this slot against further modification
+          Bits[5:31] are reserved and must be zero.
+
+    required:
+      - reg
+      - sifive,wg-region
+      - sifive,slot-permissions
+      - sifive,slot-config
+
+required:
+  - compatible
+  - reg
+  - "#address-cells"
+  - "#size-cells"
+  - "#access-controller-cells"
+
+additionalProperties: false
+
+examples:
+  - |
+    // Example 1: Peripheral device protection
+
+    access-controller@c1000 {
+        compatible = "qemu,wgchecker2", "sifive,wgchecker2";
+        reg = <0xc1000 0x1000>;
+        #access-controller-cells = <1>;
+        #address-cells = <1>;
+        #size-cells = <0>;
+        interrupts = <80 4>;
+
+        partition@0 {
+            reg = <0>;
+            sifive,wg-region = <0x0 0x000c0000 0x0 0x00001000>;
+            sifive,slot-permissions = <0x0 0x000000c3>;
+            sifive,slot-config = <0x0f>;
+        };
+    };
+
+  - |
+    // Example 2: DRAM partitioning with multiple regions
+
+    access-controller@40000000 {
+        compatible = "qemu,wgchecker2", "sifive,wgchecker2";
+        reg = <0x40000000 0x1000>;
+        #access-controller-cells = <1>;
+        #address-cells = <1>;
+        #size-cells = <0>;
+        interrupts = <82 4>;
+
+        partition@0 {
+            reg = <0>;
+            sifive,wg-region = <0x0 0x80000000 0x0 0x40000000>;
+            sifive,slot-permissions = <0x0 0x000000cf>;
+            sifive,slot-config = <0x0f>;
+        };
+
+        partition@1 {
+            reg = <1>;
+            sifive,wg-region = <0x0 0xc0000000 0x0 0x01000000>;
+            sifive,slot-permissions = <0x0 0x000000cc>;
+            sifive,slot-config = <0x0f>;
+        };
+
+        partition@2 {
+            reg = <2>;
+            sifive,wg-region = <0x0 0xc1000000 0x0 0x3f000000>;
+            sifive,slot-permissions = <0x0 0x000000cf>;
+            sifive,slot-config = <0x0f>;
+        };
+    };
-- 
2.43.7


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
