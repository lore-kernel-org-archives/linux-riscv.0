Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 049BE606A32F
	for <linux-riscv@archiver.kernel.org>; Sat, 19 Dec 2026 15:52:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ricQ9UnR;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KD/aXIno
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:MIME-Version
	:Subject:Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=PerAZxm/8hB70JoLcqavfx4CKZP5MoDDW/sk5U53OmY=; b=ricQ9UnRMCkDJ/Jsy7aTVMp8dl
	QsTPk+YeLRFbcHVWT5p/5yhAfxg3da8fFUxzYBWmAtt+0iLkheJUxgBIj8fmd6ziTWO5aTcDh/E2B
	bht8IDBNljaF42mC6Zfg4Vrx6RpFwdqfAgdHwPSpFMbxiKVrqEVPnn2TM8JIP8x29a97FbNedQlDZ
	TJ1Jnil/0hMvhgvrirDnJzdBUHS7i4LIyTEIIqSmwklUDgvc4NXOFf8e1+ArDCiWb9bZnD3026Fe+
	gVP3LPAQE6hUVskOPsVECYJb4/FP0Wv5yZoy9kyro/galyxKafMiQDJkukdP7aXtqiLVmfzS9emdA
	CWF21UlA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xewj5-000000053iG-18cW;
	Sat, 19 Dec 2026 15:52:03 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xewj3-000000053hj-0m2O
	for linux-riscv@lists.infradead.org;
	Sat, 19 Dec 2026 15:52:01 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3F5C461375;
	Sat, 19 Dec 2026 15:52:00 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797695519;
	b=oMQNR15fDD3hDMwXp7IAaMVmwO0VsMS2YvpJpv21Lb9xXfRq9fjmMyByfQ0JtBS8Ub9e
	 KEK/M3ue9OMbMKIvJchGv+mXk83Q6lD/GyrZ2f0OxOo1/9zsAcFc9eblcV5vHq+xsHt4Z
	 aj82J3Ij5aCHf5kon98IQWgG4KrxCLtBZP1dhcHmhXBXujRf80VvQzvjVVDQxP68vPtqJ
	 05mGlfR66e45hdM8EenPahMDmMkq/5D6CxjqYovF5GCBFhExEIojkSPjMwiqm4EpGE1C8
	 /9tY/VYvZ0K46ggpga/q5sw0i3BndeQq7mjObVkPDz7msLxrUchYjVKd2Sh8rbFTwcQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797695519;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=X0nk0FC+fdeOvUu5rdmUSkrhViz2jva8gSoVlv2rlcQ=;
	b=XWjW7FctzYGo+iJKOL6rvZm84n6sg9p2pbsjilEM68+oowDVdpStZRFusgJBTMYP0N+h
	 kV0CFW3QAtCkC3jKYItaco15sPGOfBCCwkgz3Z0r42fH0uNE4CIQcYm4OF1jiJdB+CuVE
	 ox9LxL01NYlfh1xIh1quw5GcPmMIutQ0IfxjHBxHJbS7NmoqBpxWrvMD13yUPh96qH4Qh
	 9vtOQhA1GALcPVePYFzhdfs4ujBJpevB+HK0SAwng5/Lx6Woo3F3N10LZTCROHPQdubwP
	 Fa5+df7WTCTrHQG/k7+4C5anNzE6OICPp34pRqtvS6938Uvpzcj1xTcODVHkgznMjzg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7640A1F000D9;
	Sat, 19 Dec 2026 15:51:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797695519;
	bh=X0nk0FC+fdeOvUu5rdmUSkrhViz2jva8gSoVlv2rlcQ=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=KD/aXIno5YeHWQb97xl5FlHjzxWDJPe2i6LWobI55cqoHcHljoKuIQCFu7QT7Q+34
	 k8ChaLH/adjgqVMg3BgGTjWDRjO4UGItFm7qNNP3D7sPUok3cx0DtFhVSL1BPPjj5P
	 ByqU4JB9g+XEQ+knq+vaz2+69o9UflMWmyLyuRaIgKsqD/25tS2dhwEa1ktf9JDFMw
	 WlJHED5CN+gafbfQ9h/5FbeP1fTuv5VsUJlZaMCC1yY4NoUywSnNDzETW6UN1qCHRk
	 zcmgtZ8caZJH3gBHcbaDDv0/q5aqMLFNFshqMKtYs+mM5gIGQq7ptOVWMhgW+7H1hP
	 t16BXkCZvf5Pw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C89C255928;
	Sat, 19 Dec 2026 15:51:58 +0000 (UTC)
From: Liu Changjie via B4 Relay <devnull+liuchangjie1228.gmail.com@kernel.org>
Date: Sat, 19 Dec 2026 23:51:51 +0800
Subject: [PATCH] riscv: dts: spacemit: k1: fix the GPIO register range
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261219-fix-k1-gpio-reg-9addt5p1-v1-1-26595e1fa49a@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMSw7CMAwFr1J5jQXpBxGuUrFwGzc1iLRyAkKqe
 ncSWM7TvNkgsgpHuFYbKL8lyhIymEMF40zBM4rLDPWpPpvaWJzkgw+DfpUFlT1aci51q8FL05C
 11E6u7SDfV+Xs/tL97c/xNdx5TKVXjIEi46AUxrlMi4qXcHxSTKyw719X2kuxnAAAAA==
X-Change-ID: 20261219-fix-k1-gpio-reg-9addt5p1-833a99a4fd45
To: Yixun Lan <dlan@kernel.org>
Cc: Troy Mitchell <troy.mitchell@linux.spacemit.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>, spacemit@lists.linux.dev, 
 linux-riscv@lists.infradead.org, devicetree@vger.kernel.org
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797695516; l=2467;
 i=liuchangjie1228@gmail.com; s=20261130; h=from:subject:message-id;
 bh=bkfgSPK44FDH+8t2qYTosyJjyBcdsXPxhnHAXgO7SWc=;
 b=qMxsVGiSKvBYhPKM4j7PoxObddJ1LALY0MRRWQtOnvgojmyBIXFZc05shN4oZjSD6Kdztyx6L
 gjrtimurhpMAPnGm9mdSlR7u9tRuAnwhTQDA7Nwmn/5bzvCfVhlOtf9
X-Developer-Key: i=liuchangjie1228@gmail.com; a=ed25519;
 pk=i6BFrdiJNG0UOwuAiyXtF9ecxYEuqwWBjlQd1+CLrx4=
X-Endpoint-Received: by B4 Relay for liuchangjie1228@gmail.com/20261130
 with auth_id=1931
X-Original-From: Liu Changjie <liuchangjie1228@gmail.com>
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Reply-To: liuchangjie1228@gmail.com
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_REPLYTO_END_DIGIT,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Liu Changjie <liuchangjie1228@gmail.com>

Section 6.2 of the K1 User Manual lists the K1 GPIO controller as
0x800 bytes at 0xd4019000. The current 0x100-byte reg entry stops just
before bank 3 at 0xd4019100, but the driver writes the bank 3
interrupt mask at 0xd401919c during probe. Because I/O mappings on
RISC-V are page-aligned, this register can still be accessible even
though it falls outside the region reserved by the driver.

Extend the reg size to 0x800 to cover the full GPIO block through
0xd40197ff, stopping before the separate GPIO Edge block at 0xd4019800.

Fixes: 59333128999a ("riscv: dts: spacemit: add gpio support for K1 SoC")
Link: https://github.com/spacemit-com/docs-chip/blob/ac1d1b2c32f9aa82131684c261f76d834a5ca408/en/key_stone/k1/k1_docs/k1_usermanual/6.Address_Mapping.md#L82-L83
Link: https://github.com/spacemit-com/docs-chip/blob/ac1d1b2c32f9aa82131684c261f76d834a5ca408/en/key_stone/k1/k1_docs/k1_usermanual/16.Low-Speed_Interface_System.md#L2576-L2579
Signed-off-by: Liu Changjie <liuchangjie1228@gmail.com>
---
Built the Orange Pi RV2 DTBs with the RISC-V defconfig before and after
this change; the decompiled trees differ only in the GPIO reg size
(0x100 to 0x800). dtbs_check and a separate dt-validate run came back
clean for all 67 DTBs in either build.

Booted both DTBs on an Orange Pi RV2 with the same kernel
(7.4.0-rc4-rv2+) and rootfs. The live GPIO reg size went from
0x100 to 0x800, and /proc/iomem grew from d4019000-d40190ff to
d4019000-d40197ff. spacemit-gpio bound on both boots, though I
didn't toggle GPIO96.

OpenAI Codex helped trace the bank 3 write, apply the proposed
one-line change, verify the result and draft this email.
---
 arch/riscv/boot/dts/spacemit/k1.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/riscv/boot/dts/spacemit/k1.dtsi b/arch/riscv/boot/dts/spacemit/k1.dtsi
index 5d5f7f8a3..60e7266fc 100644
--- a/arch/riscv/boot/dts/spacemit/k1.dtsi
+++ b/arch/riscv/boot/dts/spacemit/k1.dtsi
@@ -621,7 +621,7 @@ i2c6: i2c@d4018800 {
 
 		gpio: gpio@d4019000 {
 			compatible = "spacemit,k1-gpio";
-			reg = <0x0 0xd4019000 0x0 0x100>;
+			reg = <0x0 0xd4019000 0x0 0x800>;
 			clocks = <&syscon_apbc CLK_GPIO>,
 				 <&syscon_apbc CLK_GPIO_BUS>;
 			clock-names = "core", "bus";

---
base-commit: 4dce97c6c265544342e716e62fd24bbb232590c5
change-id: 20261219-fix-k1-gpio-reg-9addt5p1-833a99a4fd45

Best regards,
--  
Liu Changjie <liuchangjie1228@gmail.com>



_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
