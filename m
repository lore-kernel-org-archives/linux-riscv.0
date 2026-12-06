Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00817606A321
	for <linux-riscv@archiver.kernel.org>; Sun,  6 Dec 2026 16:44:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HWJlfq24;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DA4UIEhO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Lu8aihDSCpGAB/di17qylY1Y7w4cwH5fR6FN5qeIToc=; b=HWJlfq246TSB+GZq22UrbLGAk9
	obwkOgs77mhTQcnVj5K/4uZh5NzOyVKNESHQLGYIbHnctRgH0ox825YxtjCaBmYrVxnAwe9s8ewpT
	E97woR6mXBoXqhn951+c4Yf1K5E5YGRrSU/Ydd0BvX1QsbA6TTv2iSBIcA5DTpXf5LeRAWTef4zpB
	zPwio+1C6+4TL5C0FFzeL6D7CE0PTfgn4Pqqcm5nhQSRL7153xNhCpcxr7bIt12sLjVN3gaRAkCL7
	7+iz6rte65dgS3H02IK92izDJLMPWnciGlfv39jx6zGWlAB+wgtHer8Ldcp3MRWMV7/Rj77EmI6KP
	C9pmtiNQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaFM3-00000003mYr-3tWm;
	Sun, 06 Dec 2026 16:44:51 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaFLq-00000003lyT-2k3E
	for linux-riscv@lists.infradead.org;
	Sun, 06 Dec 2026 16:44:39 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 68AAA615E7;
	Sun,  6 Dec 2026 16:44:37 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796575477;
	b=aSqMvmK765folxg6cYV74Trta1i9LRQCkMNp88lafkd4SkfRfQ/ctJzarhUeh2PPxGAd
	 lEsPjZS7I1u+tei9spMrzYNpt9+nbZCcb5n8ylSVALKYA1VoSNEcnoBfsUxr1gY/EUEpX
	 hUbouxZDzCdl/MBBoIdNA6yni9sAcJHqeqJJyeFqxDgGxcLfVDYqoue3Bklg+ZYTG8iNT
	 UDVOHRwU4zu1R87fGYT6UTUBNxutN7mIgBqBquoZrPjrjyqt27Zxi4aFRstJIdnFglWyF
	 E5rI0w62NrTuLDGrsmgMlv22RpAie58DFxohRn26jJ97m0e9MRXtsz3EoPa9DBnoKnQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796575477;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=NjLn3EFtm/DxdOfb0Tb1ZE0447MN7juHcrGGg7x4Xyo=;
	b=aY6vSO2oal+vg86UUJp4dAqfhybXqV0+qJYo6VJHyOUYdQvvwdUijL5Ms1mxb+6dmGGx
	 A5LNI0IyyITtuAYoSLP/ZoQIwCiup292OW52woneFqr830cQ7KYwPENw7o3gvk/aDxwkf
	 dx4w1+qB64DjaUNCQO/TXw8hSrZV91USUuhk4SJrzwMtzGsMvqOWhHdVeJymQqLeqFlnN
	 1CBEasroTOqtpY7FIwN94JpkhsvwZ4kKsXutFJ/15jmwgWm0Zqj7BqDuzXQ5Ev2KwmXBi
	 e2bhZlurBWT80rYSoft0uePzNoiEEA0kF5jm1HrxUXQbxwQpC0LBJftonAnT0mgTO1w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id F2B5A1F00A12;
	Sun,  6 Dec 2026 16:44:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796575477;
	bh=NjLn3EFtm/DxdOfb0Tb1ZE0447MN7juHcrGGg7x4Xyo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=DA4UIEhOwrdTEtlb3SQ2JVG9hI7Nxh+oJ8EsOhXR7Jw3HHEzMxOoX9MKE/gn9tF38
	 Lhplrt4ddwwkoxE3Fk+8VPheIV+9CWtz1LgpWtguR6zEo+/QHhTFzcR5CAUwjf4G/i
	 P/f3H77OqPhPO657OM04VcUQEqugL3Iew6hQNCsCw5qeJ3viZ7AGbmtcQ3jSRdxb53
	 k90PE97tNEaZuKKzHrEiK4ni0Pf7pVexP5bQlz1lfHWzP6M/WgZwN8nTjxlvZNKK2D
	 vGvrmaYxfnMLEXY9BMFagjFKEIJlnwOLNZZ/M2G6jnBPcYM+dA19D+HAXtctOplqqA
	 EwWf8axP+ubYQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 791195080F;
	Sun,  6 Dec 2026 16:44:35 +0000 (UTC)
From: Han Gao via B4 Relay <devnull+gaohan.iscas.ac.cn@kernel.org>
Date: Mon, 07 Dec 2026 00:44:23 +0800
Subject: [PATCH 4/4] riscv: dts: thead: th1520: describe the CLINT as
 ACLINT devices
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261207-th1520-aclint-v1-4-44c738580a61@iscas.ac.cn>
References: <20261207-th1520-aclint-v1-0-44c738580a61@iscas.ac.cn>
In-Reply-To: <20261207-th1520-aclint-v1-0-44c738580a61@iscas.ac.cn>
To: Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Inochi Amaoto <inochiama@outlook.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Drew Fustini <fustini@kernel.org>, Guo Ren <guoren@kernel.org>, 
 Fu Wei <wefu@redhat.com>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>
Cc: Han Gao <rabenda.cn@gmail.com>, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-riscv@lists.infradead.org, 
 Han Gao <gaohan@iscas.ac.cn>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796575473; l=2001;
 i=gaohan@iscas.ac.cn; s=20261021; h=from:subject:message-id;
 bh=RypsdHbBDD9rLsMC9iUHanfRhguKiVYYYSfjdptG+zs=;
 b=h6IsKCnPM8mbzxe4s3YRAfShKqD+ymHHxr9Gqpbwf/3JgqWxaf0OOkeVWA1xkmbjCHjCcrq4e
 KU/jS04HW/wCiWfdS6G5UJ6wXSK1nbOowHeBXrajMeg5w+cCY9dbcHx
X-Developer-Key: i=gaohan@iscas.ac.cn; a=ed25519;
 pk=J8WHEK3filS86QaCaIHDGafqhxKyQ4K7+vFgRirTIiY=
X-Endpoint-Received: by B4 Relay for gaohan@iscas.ac.cn/20261021 with
 auth_id=1262
X-Original-From: Han Gao <gaohan@iscas.ac.cn>
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Reply-To: gaohan@iscas.ac.cn
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-17.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Han Gao <gaohan@iscas.ac.cn>

The TH1520 CLINT uses the C900 ACLINT layout. Describe it as MSWI,
MTIMER and SSWI nodes. Linux then sends IPIs through the SSWI instead
of the SBI.

The SSWI needs firmware to set MXSTATUS.CLINTEE.

Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
---
 arch/riscv/boot/dts/thead/th1520.dtsi | 29 ++++++++++++++++++++++-------
 1 file changed, 22 insertions(+), 7 deletions(-)

diff --git a/arch/riscv/boot/dts/thead/th1520.dtsi b/arch/riscv/boot/dts/thead/th1520.dtsi
index b01a94785d87..7ef083909442 100644
--- a/arch/riscv/boot/dts/thead/th1520.dtsi
+++ b/arch/riscv/boot/dts/thead/th1520.dtsi
@@ -280,13 +280,28 @@ plic: interrupt-controller@ffd8000000 {
 			riscv,ndev = <240>;
 		};
 
-		clint: timer@ffdc000000 {
-			compatible = "thead,th1520-clint", "thead,c900-clint";
-			reg = <0xff 0xdc000000 0x0 0x00010000>;
-			interrupts-extended = <&cpu0_intc 3>, <&cpu0_intc 7>,
-					      <&cpu1_intc 3>, <&cpu1_intc 7>,
-					      <&cpu2_intc 3>, <&cpu2_intc 7>,
-					      <&cpu3_intc 3>, <&cpu3_intc 7>;
+		aclint_mswi: interrupt-controller@ffdc000000 {
+			compatible = "thead,th1520-aclint-mswi", "thead,c900-aclint-mswi";
+			reg = <0xff 0xdc000000 0x0 0x4000>;
+			interrupts-extended = <&cpu0_intc 3>, <&cpu1_intc 3>,
+					      <&cpu2_intc 3>, <&cpu3_intc 3>;
+		};
+
+		aclint_mtimer: timer@ffdc004000 {
+			compatible = "thead,th1520-aclint-mtimer", "thead,c900-aclint-mtimer";
+			reg = <0xff 0xdc004000 0x0 0x8000>;
+			reg-names = "mtimecmp";
+			interrupts-extended = <&cpu0_intc 7>, <&cpu1_intc 7>,
+					      <&cpu2_intc 7>, <&cpu3_intc 7>;
+		};
+
+		aclint_sswi: interrupt-controller@ffdc00c000 {
+			compatible = "thead,th1520-aclint-sswi", "thead,c900-aclint-sswi";
+			reg = <0xff 0xdc00c000 0x0 0x1000>;
+			#interrupt-cells = <0>;
+			interrupt-controller;
+			interrupts-extended = <&cpu0_intc 1>, <&cpu1_intc 1>,
+					      <&cpu2_intc 1>, <&cpu3_intc 1>;
 		};
 
 		rst_vi: reset-controller@ffe4040100 {

-- 
2.55.0



_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
