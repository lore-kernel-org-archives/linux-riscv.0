Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11B0C606A685
	for <linux-riscv@archiver.kernel.org>; Mon, 14 Dec 2026 09:59:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YMx/2bcj;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h/ZtzwP9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=LAzryFl0ouWPgNMsS5mQXZ34VtYEx7pzHzmH+DR3dww=; b=YMx/2bcjiQVyhphdpqfKBKwa2m
	tk3KRfpSN41FzJlmAB9YI9aJz5gSzrUu14aKkhjUfzoqi6Lz6vVd8EFd3FfAqv0nFQV0BhMd26s2L
	q6vLj7jYfqKgdmrMCO2vwEiwE5pNkiw6xzopQiT0UK0PdtTp4zorwpbnlxFaJ6dAIJ7Cfmsxfwr1I
	jHVopd297w7X4vbod+Om1p+8j8lXpc2/33R8B5+9cqeAVqlQCyl7yqDYaRtwu1+bA702O2mMrV4vs
	NNfRjxzBqxoA+NexKBI2mLr148Y8nTiQa8hTcaKpATxe3tNPeGod3OUm5T/QjhC5CJrGszxdJcBmP
	+OF7Phbg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd2pq-000000071z5-3Aen;
	Mon, 14 Dec 2026 09:59:10 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd2po-000000071yG-4B9G
	for linux-riscv@lists.infradead.org;
	Mon, 14 Dec 2026 09:59:09 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4589A61FDC;
	Mon, 14 Dec 2026 09:59:08 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797242348;
	b=FF3FEDKBmzzrx/JlUezhE6wWeh5krSj1isaQSKPg1S0s/IhPk5hbhxn3TIHznUSftoX8
	 Nw3dvE9vVgZzmwSg/Bp4L4tQ8mMG4n4v4iO6KInbFLjM9u+PbdqivCbKDlQ/bz9wbdyeV
	 WQVQveWeOLrj0fYkrnWwcjMRXbDyMAXR8VgNx5/hlMKWtpDfqh4eOGx7l80f3sku0T9dT
	 PjW+mLweE2edMF/F1epCWGaDr7oY15nOLAB3gIARXFv0hR5oszp3HiqS159SdjzqYuUnY
	 U7X38SdMrS5AYexDyI2nb0ZVaew/8O+cK8vYKwdl3mwkxf2sUtio/aK4gFA2W7NdPcA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797242348;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=NNOXX6X+/lTKSQ88TxdmX+ZvIF/TKwO/+km8xSwwRg0=;
	b=KHFtDO0mxkAGpw6HdiDkGVX4ANqChXsE/3v5PthYlWpO40aEE9H2/VHV0p7Bni5zXnGd
	 RInB05yYYEbgEETaAwpptoV5t69aB9Ol82bHtv7anw+kc36ahGQ1vRCri/ZaE2K24rGub
	 8tRUVeNBpuwhcTcTNOk1uNUJKh5rTbXi/MAg5or09C8c9bpl+ntccxuIyQGZkcr1hxMSM
	 u1KOZA/a6sfE2/w+7c4lx9zskQMnxzLj8TpLEgWwgW2DfILgXVztbZ82oyNKMbXSmBswW
	 KS+EnHt+pIvOf21IBqNkzmS0V06obQH9EfnMlee7cCYRBYjH2BUwe3ksAM36wz701Pg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 223D81F00936;
	Mon, 14 Dec 2026 09:59:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797242347;
	bh=NNOXX6X+/lTKSQ88TxdmX+ZvIF/TKwO/+km8xSwwRg0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=h/ZtzwP9wHrCdQ3Q/GhuDeCWpjWA/iOPkEup0DBPBqfdOsmeFdvE5YAEmqTRE11dL
	 tOp2k2whA42PBjvdHJp9I7TfwK0SZmUSsJ2cTtiqyqHp8svCOpiC3uyS9ecP6odPD9
	 8xXcAkoZKBdMBYyWDgaU79URQ2FipIU3aFf4c/7Zl3vv7H3vHqmSKJT5GF3ffJ2FQx
	 jiL2nTWYO2EBcZbL5cjVJvyvmqoqiVbtCOOPTembIU4P6iu3LuAN29gXRTo/dXr6zd
	 5PRCLlbPuakKclHJhN5PRLuYBq4EBuoI3q85dO8KOWTwPBnsq2VFQKfLryrygo+aNr
	 aRiwtAASJlhKA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A49B353ACC;
	Mon, 14 Dec 2026 09:59:06 +0000 (UTC)
From: Han Gao via B4 Relay <devnull+gaohan.iscas.ac.cn@kernel.org>
Date: Mon, 14 Dec 2026 17:58:58 +0800
Subject: [PATCH 1/6] riscv: dts: sophgo: sg2042: Fix the size of the ACLINT
 MTIMER registers
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261214-b4-sg2042-stimer-v1-1-1b6fd4be939c@iscas.ac.cn>
References: <20261214-b4-sg2042-stimer-v1-0-1b6fd4be939c@iscas.ac.cn>
In-Reply-To: <20261214-b4-sg2042-stimer-v1-0-1b6fd4be939c@iscas.ac.cn>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen Wang <chen.wang@linux.dev>, 
 Inochi Amaoto <inochiama@gmail.com>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>, Arnd Bergmann <arnd@arndb.de>, 
 Guo Ren <guoren@kernel.org>, Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Thomas Gleixner <tglx@kernel.org>, Han Gao <gaohan@iscas.ac.cn>, 
 Peter Zijlstra <peterz@infradead.org>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797242344; l=7118;
 i=gaohan@iscas.ac.cn; s=20261021; h=from:subject:message-id;
 bh=yaVmqSmNCjIRT4Yi+Bk+PH7cQ1gHKxie+ZATK6yiIq0=;
 b=17jqKtLvCJx78rqUWePRWMAdtXxOogJO5p+AeUnbmOSUsyJsGQq2PEMTkHXk/QivvNxCmkNp1
 /DEQxHLVTiLA2mAAuJCta5fVETeeydAKVe7E55Az/DhwvcY0tskl+vk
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
Cc: devicetree@vger.kernel.org, Yao Zi <me@ziyao.cc>, Chen Wang <unicorn_wang@outlook.com>, linux-kernel@vger.kernel.org, Inochi Amaoto <inochiama@outlook.com>, sophgo@lists.linux.dev, Han Gao <rabenda.cn@gmail.com>, linux-riscv@lists.infradead.org
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Han Gao <gaohan@iscas.ac.cn>

The MTIMER registers of each SG2042 CLINT timer bank end at offset
0xbfff, but the nodes extend to 0xffff and include the supervisor
interrupt and timer registers. Set the size to 0x8000.

Fixes: 1f4a994be2c3 ("riscv: dts: sophgo: separate sg2042 mtime and mtimecmp to fit aclint format")
Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
---
 arch/riscv/boot/dts/sophgo/sg2042-cpus.dtsi | 32 ++++++++++++++---------------
 1 file changed, 16 insertions(+), 16 deletions(-)

diff --git a/arch/riscv/boot/dts/sophgo/sg2042-cpus.dtsi b/arch/riscv/boot/dts/sophgo/sg2042-cpus.dtsi
index fd8906b313d2eb94376efc083d9655a97fdb89a3..d084f0a424fe234877943cf9e3dd6a04ebd25e7d 100644
--- a/arch/riscv/boot/dts/sophgo/sg2042-cpus.dtsi
+++ b/arch/riscv/boot/dts/sophgo/sg2042-cpus.dtsi
@@ -2336,7 +2336,7 @@ clint_mswi: interrupt-controller@7094000000 {
 
 		clint_mtimer0: timer@70ac004000 {
 			compatible = "sophgo,sg2042-aclint-mtimer", "thead,c900-aclint-mtimer";
-			reg = <0x00000070 0xac004000 0x00000000 0x0000c000>;
+			reg = <0x00000070 0xac004000 0x00000000 0x00008000>;
 			reg-names = "mtimecmp";
 			interrupts-extended = <&cpu0_intc 7>,
 					      <&cpu1_intc 7>,
@@ -2346,7 +2346,7 @@ clint_mtimer0: timer@70ac004000 {
 
 		clint_mtimer1: timer@70ac014000 {
 			compatible = "sophgo,sg2042-aclint-mtimer", "thead,c900-aclint-mtimer";
-			reg = <0x00000070 0xac014000 0x00000000 0x0000c000>;
+			reg = <0x00000070 0xac014000 0x00000000 0x00008000>;
 			reg-names = "mtimecmp";
 			interrupts-extended = <&cpu4_intc 7>,
 					      <&cpu5_intc 7>,
@@ -2356,7 +2356,7 @@ clint_mtimer1: timer@70ac014000 {
 
 		clint_mtimer2: timer@70ac024000 {
 			compatible = "sophgo,sg2042-aclint-mtimer", "thead,c900-aclint-mtimer";
-			reg = <0x00000070 0xac024000 0x00000000 0x0000c000>;
+			reg = <0x00000070 0xac024000 0x00000000 0x00008000>;
 			reg-names = "mtimecmp";
 			interrupts-extended = <&cpu8_intc 7>,
 					      <&cpu9_intc 7>,
@@ -2366,7 +2366,7 @@ clint_mtimer2: timer@70ac024000 {
 
 		clint_mtimer3: timer@70ac034000 {
 			compatible = "sophgo,sg2042-aclint-mtimer", "thead,c900-aclint-mtimer";
-			reg = <0x00000070 0xac034000 0x00000000 0x0000c000>;
+			reg = <0x00000070 0xac034000 0x00000000 0x00008000>;
 			reg-names = "mtimecmp";
 			interrupts-extended = <&cpu12_intc 7>,
 					      <&cpu13_intc 7>,
@@ -2376,7 +2376,7 @@ clint_mtimer3: timer@70ac034000 {
 
 		clint_mtimer4: timer@70ac044000 {
 			compatible = "sophgo,sg2042-aclint-mtimer", "thead,c900-aclint-mtimer";
-			reg = <0x00000070 0xac044000 0x00000000 0x0000c000>;
+			reg = <0x00000070 0xac044000 0x00000000 0x00008000>;
 			reg-names = "mtimecmp";
 			interrupts-extended = <&cpu16_intc 7>,
 					      <&cpu17_intc 7>,
@@ -2386,7 +2386,7 @@ clint_mtimer4: timer@70ac044000 {
 
 		clint_mtimer5: timer@70ac054000 {
 			compatible = "sophgo,sg2042-aclint-mtimer", "thead,c900-aclint-mtimer";
-			reg = <0x00000070 0xac054000 0x00000000 0x0000c000>;
+			reg = <0x00000070 0xac054000 0x00000000 0x00008000>;
 			reg-names = "mtimecmp";
 			interrupts-extended = <&cpu20_intc 7>,
 					      <&cpu21_intc 7>,
@@ -2396,7 +2396,7 @@ clint_mtimer5: timer@70ac054000 {
 
 		clint_mtimer6: timer@70ac064000 {
 			compatible = "sophgo,sg2042-aclint-mtimer", "thead,c900-aclint-mtimer";
-			reg = <0x00000070 0xac064000 0x00000000 0x0000c000>;
+			reg = <0x00000070 0xac064000 0x00000000 0x00008000>;
 			reg-names = "mtimecmp";
 			interrupts-extended = <&cpu24_intc 7>,
 					      <&cpu25_intc 7>,
@@ -2406,7 +2406,7 @@ clint_mtimer6: timer@70ac064000 {
 
 		clint_mtimer7: timer@70ac074000 {
 			compatible = "sophgo,sg2042-aclint-mtimer", "thead,c900-aclint-mtimer";
-			reg = <0x00000070 0xac074000 0x00000000 0x0000c000>;
+			reg = <0x00000070 0xac074000 0x00000000 0x00008000>;
 			reg-names = "mtimecmp";
 			interrupts-extended = <&cpu28_intc 7>,
 					      <&cpu29_intc 7>,
@@ -2416,7 +2416,7 @@ clint_mtimer7: timer@70ac074000 {
 
 		clint_mtimer8: timer@70ac084000 {
 			compatible = "sophgo,sg2042-aclint-mtimer", "thead,c900-aclint-mtimer";
-			reg = <0x00000070 0xac084000 0x00000000 0x0000c000>;
+			reg = <0x00000070 0xac084000 0x00000000 0x00008000>;
 			reg-names = "mtimecmp";
 			interrupts-extended = <&cpu32_intc 7>,
 					      <&cpu33_intc 7>,
@@ -2426,7 +2426,7 @@ clint_mtimer8: timer@70ac084000 {
 
 		clint_mtimer9: timer@70ac094000 {
 			compatible = "sophgo,sg2042-aclint-mtimer", "thead,c900-aclint-mtimer";
-			reg = <0x00000070 0xac094000 0x00000000 0x0000c000>;
+			reg = <0x00000070 0xac094000 0x00000000 0x00008000>;
 			reg-names = "mtimecmp";
 			interrupts-extended = <&cpu36_intc 7>,
 					      <&cpu37_intc 7>,
@@ -2436,7 +2436,7 @@ clint_mtimer9: timer@70ac094000 {
 
 		clint_mtimer10: timer@70ac0a4000 {
 			compatible = "sophgo,sg2042-aclint-mtimer", "thead,c900-aclint-mtimer";
-			reg = <0x00000070 0xac0a4000 0x00000000 0x0000c000>;
+			reg = <0x00000070 0xac0a4000 0x00000000 0x00008000>;
 			reg-names = "mtimecmp";
 			interrupts-extended = <&cpu40_intc 7>,
 					      <&cpu41_intc 7>,
@@ -2446,7 +2446,7 @@ clint_mtimer10: timer@70ac0a4000 {
 
 		clint_mtimer11: timer@70ac0b4000 {
 			compatible = "sophgo,sg2042-aclint-mtimer", "thead,c900-aclint-mtimer";
-			reg = <0x00000070 0xac0b4000 0x00000000 0x0000c000>;
+			reg = <0x00000070 0xac0b4000 0x00000000 0x00008000>;
 			reg-names = "mtimecmp";
 			interrupts-extended = <&cpu44_intc 7>,
 					      <&cpu45_intc 7>,
@@ -2456,7 +2456,7 @@ clint_mtimer11: timer@70ac0b4000 {
 
 		clint_mtimer12: timer@70ac0c4000 {
 			compatible = "sophgo,sg2042-aclint-mtimer", "thead,c900-aclint-mtimer";
-			reg = <0x00000070 0xac0c4000 0x00000000 0x0000c000>;
+			reg = <0x00000070 0xac0c4000 0x00000000 0x00008000>;
 			reg-names = "mtimecmp";
 			interrupts-extended = <&cpu48_intc 7>,
 					      <&cpu49_intc 7>,
@@ -2466,7 +2466,7 @@ clint_mtimer12: timer@70ac0c4000 {
 
 		clint_mtimer13: timer@70ac0d4000 {
 			compatible = "sophgo,sg2042-aclint-mtimer", "thead,c900-aclint-mtimer";
-			reg = <0x00000070 0xac0d4000 0x00000000 0x0000c000>;
+			reg = <0x00000070 0xac0d4000 0x00000000 0x00008000>;
 			reg-names = "mtimecmp";
 			interrupts-extended = <&cpu52_intc 7>,
 					      <&cpu53_intc 7>,
@@ -2476,7 +2476,7 @@ clint_mtimer13: timer@70ac0d4000 {
 
 		clint_mtimer14: timer@70ac0e4000 {
 			compatible = "sophgo,sg2042-aclint-mtimer", "thead,c900-aclint-mtimer";
-			reg = <0x00000070 0xac0e4000 0x00000000 0x0000c000>;
+			reg = <0x00000070 0xac0e4000 0x00000000 0x00008000>;
 			reg-names = "mtimecmp";
 			interrupts-extended = <&cpu56_intc 7>,
 					      <&cpu57_intc 7>,
@@ -2486,7 +2486,7 @@ clint_mtimer14: timer@70ac0e4000 {
 
 		clint_mtimer15: timer@70ac0f4000 {
 			compatible = "sophgo,sg2042-aclint-mtimer", "thead,c900-aclint-mtimer";
-			reg = <0x00000070 0xac0f4000 0x00000000 0x0000c000>;
+			reg = <0x00000070 0xac0f4000 0x00000000 0x00008000>;
 			reg-names = "mtimecmp";
 			interrupts-extended = <&cpu60_intc 7>,
 					      <&cpu61_intc 7>,

-- 
2.47.3



_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
