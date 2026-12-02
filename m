Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78E2D606A325
	for <linux-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 15:29:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Urgzkf4G;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kyO+AD21
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=SlTDO/EFeAcTv6KSpw8E2P71UqrUlAqQLb0NVtR4F3Y=; b=Urgzkf4GCvmLhm5qDq5Jhe9Vq3
	S3jRcV7XiEbcj3kCqf3ZjBdg+hPV0bQH7e/Pg2IVShLLE8rt4mBg3TUjb02BEOswW6lpisVV6L80r
	fkjntImJeeG7kdf8kW8GLKmuUAToPUMdr9UKBKEwwtw0mC585MXrVOHPXbl5pNptINQ5nXVbtSEyE
	gxUxsTWtNkmCsAdp7NEwXep7NUUxkTdDg3lx1UfUKFQpl/49nHuZmDzBXfqTExisyXt2QoVGHHaqE
	oK097E9fgslAGbmQ9f6E+SG1KszJkxOAlO16Gr0/mbtjcS0U3x1f5j1GZQ+HKf2TBH/2a86GtzuUy
	Rw6w70Gg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYm9m-0000000Bw6A-3N8b;
	Wed, 02 Dec 2026 15:22:06 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYm9j-0000000Bw2k-1kpN
	for linux-riscv@lists.infradead.org;
	Wed, 02 Dec 2026 15:22:03 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 30801444A5;
	Wed,  2 Dec 2026 15:22:03 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796224923;
	b=zJSIWSpwFKaiNr1kbVCJCwfB8pZE+YZz5hC6ogvSRl+8wDU6q+4qWEXi2nBzR9Sol/Hp
	 jDiDrkO7dKs3xwC+grqoIdWV8BD2Py82bmbmzL+Ocvvfm+tVOgUUWlo4i4g1aX9AfS2vM
	 Fhx677eYBY1gBps3B+z16261D6g4eOhb4kYKF8H9ZzhzObUwVWHswruEcLUpvBiiAy517
	 DhZJLJI/6jTllJKkpb08azGicIkVolitK/3vdp3aDUvQzTE9miOAIakY263kafi7YE1K6
	 2hHMFHoFSKHoMG99Odi1jENi+7ambcmGKZ4HGG/7qwXc6jiBaOWcHsC2w4UaDPBKaVQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796224923;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=tIxCTm1jnkogO0qe7ZkDy/eWucIvI1gk3nDIsM7jSRU=;
	b=eR1uDlavCO/ThyCqZXZFqo4O3tK+ciJ2nfzebclfttXzA6wBTg/UjavP6ms8t4kFKd4L
	 3RUEcTYuNXCyXmpHpE9pm+8NW0y4MhTSWlOLZY1eJ3/7xRbxUSvEyNe9/olS2P8+sBHCh
	 +o5ox9hzEGUVXyMnAxs3K/1xLlnRIO5g0URFFt6fy3RPjnBayCAE0imvSVlw1zOTrmCFV
	 AJVKQUnXInny4FI/ExDh3GVAqHHH91VE2ZVPSruiNEaXAY4GdyovJ4kSOcFuv6/SXMwZg
	 BBvHim45yvHfbhC93XhFs5wLNjSdBNGWGBRt5Q8okcD6RL3A27q1c7vI1R/D4G6Jmdw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 984421F0092B;
	Wed,  2 Dec 2026 15:21:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796224922;
	bh=tIxCTm1jnkogO0qe7ZkDy/eWucIvI1gk3nDIsM7jSRU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=kyO+AD21wwUylckTJjpp84ZC5TtJ981ktq1bu6eTp4R2roHi7fAMeZYJUzDwBF3Hg
	 NkgLx4XBl4DUb7Sg2HJzed5incC+omXrJuHf+9uBUswJG0Ct8L6WRI/UQRple8yQCC
	 zuRbZuSBRfheW4B/lhcKidSQOYYoPBuHo6RBgbwXiC16FUk0iYxb+MqOYWulMApaSC
	 S2A4T4Xj+ePw2GRjc5tZ8VdsYwrMAAPFMwA9hcytiFsLf5n2Djz5itDfaXCa92taAZ
	 yBIHEp/7LXjS9Q5Q6MmPUS8USg8akmdS2cE7POqE6rAUbGdpYNPhqQl74x/j58hn5a
	 cRNX7/1XJTiVQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BEA524F4C1;
	Wed,  2 Dec 2026 15:21:32 +0000 (UTC)
From: Aleksa Paunovic via B4 Relay <devnull+aleksa.paunovic.htecgroup.com@kernel.org>
Date: Wed, 02 Dec 2026 16:21:25 +0100
Subject: [PATCH v5 5/8] dt-bindings: timer: Add MIPS P8700 ACLINT MTIMER
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261202-p8700-dts-v5-5-9d8829ef4841@htecgroup.com>
References: <20261202-p8700-dts-v5-0-9d8829ef4841@htecgroup.com>
In-Reply-To: <20261202-p8700-dts-v5-0-9d8829ef4841@htecgroup.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>, 
 Djordje Todorovic <djordje.todorovic@htecgroup.com>, 
 Anup Patel <anup@brainfault.org>, Thomas Gleixner <tglx@kernel.org>, 
 Radu Rendec <radu@rendec.net>, Inochi Amaoto <inochiama@outlook.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Conor Dooley <conor@kernel.org>, linux-riscv@lists.infradead.org, 
 Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>, 
 Paul Walmsley <paul.walmsley@sifive.com>, 
 Palmer Dabbelt <palmer@sifive.com>, 
 Chao-Ying Fu <chao-ying.fu@globalfoundries.com>, 
 Aleksa Paunovic <aleksa.paunovic@htecgroup.com>, 
 Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796224891; l=2574;
 i=aleksa.paunovic@htecgroup.com; s=20250806; h=from:subject:message-id;
 bh=NmIYyLj+gJ6O//Yk7OxU878XkPBa6KujS6dDK+sOfuA=;
 b=541zTE+r1hcA11kRLe+FKZiMtgR5+TI1EJJ6TUyDgA84e08MTqlpitrgS85cDpIX/nnv4P8c4
 RbnUnV8hxCbCx3asctoTxlkt0llVRDKzCY81E9SX6RphzieH1YzBfK+
X-Developer-Key: i=aleksa.paunovic@htecgroup.com; a=ed25519;
 pk=Dn4KMnDdgyhlXJNspQQrlHJ04i7/irG29p2H27Avd+8=
X-Endpoint-Received: by B4 Relay for aleksa.paunovic@htecgroup.com/20250806
 with auth_id=476
X-Original-From: Aleksa Paunovic <aleksa.paunovic@htecgroup.com>
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Reply-To: aleksa.paunovic@htecgroup.com
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Aleksa Paunovic <aleksa.paunovic@htecgroup.com>

Document the MIPS P8700 ACLINT MTIMER.
Extend support for both mtimecmp and mtime registers
within the ACLINT MTIMER, identified via reg-names.

When both registers are present, the order is fixed to
mtime first and mtimecmp second because both OpenSBI
and U-Boot expect this behavior of the riscv,aclint-mtimer compatible.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Aleksa Paunovic <aleksa.paunovic@htecgroup.com>
---
 .../bindings/timer/thead,c900-aclint-mtimer.yaml   | 39 ++++++++++++++++++++++
 1 file changed, 39 insertions(+)

diff --git a/Documentation/devicetree/bindings/timer/thead,c900-aclint-mtimer.yaml b/Documentation/devicetree/bindings/timer/thead,c900-aclint-mtimer.yaml
index cf7c82e980f674afcf59fc726742dc4f49c1a820..e74816c171d9e9b3417806c531969085d260977a 100644
--- a/Documentation/devicetree/bindings/timer/thead,c900-aclint-mtimer.yaml
+++ b/Documentation/devicetree/bindings/timer/thead,c900-aclint-mtimer.yaml
@@ -21,13 +21,19 @@ properties:
           - enum:
               - anlogic,dr1v90-aclint-mtimer
           - const: nuclei,ux900-aclint-mtimer
+      - const: mips,p8700-aclint-mtimer
 
   reg:
+    minItems: 1
     items:
+      - description: MTIME Registers, or MTIMECMP Registers if only one
+          region is present
       - description: MTIMECMP Registers
 
   reg-names:
+    minItems: 1
     items:
+      - enum: [ mtime, mtimecmp ]
       - const: mtimecmp
 
   interrupts-extended:
@@ -42,6 +48,28 @@ required:
   - reg-names
   - interrupts-extended
 
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: mips,p8700-aclint-mtimer
+    then:
+      properties:
+        reg:
+          minItems: 2
+        reg-names:
+          items:
+            - const: mtime
+            - const: mtimecmp
+    else:
+      properties:
+        reg:
+          maxItems: 1
+        reg-names:
+          items:
+            - const: mtimecmp
+
 examples:
   - |
     timer@ac000000 {
@@ -53,4 +81,15 @@ examples:
       reg = <0xac000000 0x00010000>;
       reg-names = "mtimecmp";
     };
+
+  - |
+    timer@16108050 {
+        compatible = "mips,p8700-aclint-mtimer";
+        reg = <0x16108050 0x8>, <0x16154000 0x7ff8>;
+        reg-names = "mtime", "mtimecmp";
+        interrupts-extended = <&cpu1intc 7>,
+                              <&cpu2intc 7>,
+                              <&cpu3intc 7>,
+                              <&cpu4intc 7>;
+    };
 ...

-- 
2.43.0



_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
