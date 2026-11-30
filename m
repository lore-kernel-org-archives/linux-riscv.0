Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F329B606A31A
	for <linux-riscv@archiver.kernel.org>; Mon, 30 Nov 2026 21:22:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DLEMej7B;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lpULZsIu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:MIME-Version
	:Subject:Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=amwSsf3mhQ5mxZFyAcPkzaqF27qK6J+PWHbyQZLogEY=; b=DLEMej7BIJjgoapOCsY5cy6oKy
	3oo5ntZjiJYg2qfgvc5hip56r7yISdDfJ57b99MgUH67WZL3c1eUl5b4N+sS+kz0iY6HK9GcNNN3N
	jpNRRlpr+Hs0LyhKEdu5+4MYQ/RJAhdeQWO68zTm0pIq+sGQ7Xg9b/t7aqEsNhvr1htcvqdRj+xB+
	c7jquuSfVM0unEynd1m2ZhKy5rjGWdim63H8YpCTkRTYnTnN+996d70AUnL/etbPBJhcQpHYzt4e6
	zBV6cPc+WBCMFsgwvmbRaW5VcA4ZGm5QfhExjJ9TcKB32GogBWIV/J8RWbeDrqrJn9p7Hpube3gvB
	db6GQYjg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY8om-00000005rGe-1Plc;
	Mon, 30 Nov 2026 21:21:48 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY8ok-00000005rGY-330b
	for linux-riscv@lists.infradead.org;
	Mon, 30 Nov 2026 21:21:46 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1AEF760D4B;
	Mon, 30 Nov 2026 21:21:46 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796073705;
	b=vhhMI/Ci4JIJp2xVeIsJPcX3Dmo2gB8aknbYt1g3TWrDdOftyT9BvdflBZ5mCoAIg2WE
	 HG54isAx+XA5W8IZEqLJyH3MIl2HWKp+495jpw9eHlMlUzIShvbPxu9aSk+51PIyWfT2v
	 R+bhUHbwy2kqDGRNGII/uAcuZggQeTgHISTDAg34eKJYuuF4QvvA0Pbv1OlES7kAFHf1O
	 1GBzGcW6LepKuwTYZbHqoPznmEGxFy32MQwXTbkEK0wi3zz/lcwNS97W7/aqZWoQIbA0H
	 vx0179MK9EBL3ciCN1HNB+HDlXCyMTnkwb4rb0GNcEq0/EcCz0Hi6rVCnLLoZ7qUbZA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796073705;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=yFjM1dQcwQ53NyauMoKMf1mlblsYvxGhhiem9XBAiLc=;
	b=WVkb7G8+qae36LOiw0UI0SYI2k8WGwy+6ab/kQr/Zt0DtN48VRFvgyw53Aloq+KqPp5G
	 r8ychCP19r/MBtXn0feOG4HpGTXerQF5k8i7TLJztiI1m97/kcHNtFZGv8P0NbLqde1+4
	 XKMgfX2il1GZGSY1ctJy2hQZ8H8Uxv5tDXZbY75mdH8wifExXTeZd4kq8fcEAySxRG/hr
	 xZPwyGSxrohpazRDLqnZpXhwklVpIoSbG2hZPFAzIOHx18jGjhiAurT/lM+mvCmCdA6py
	 jpfq1lgey1Bykxl+yhM5bvVQYHIHTcAbXPj5/+T+MaXS/CK6LM/+F9N1Wu3J4n3667A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1C3DF1F00897;
	Mon, 30 Nov 2026 21:21:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796073705;
	bh=yFjM1dQcwQ53NyauMoKMf1mlblsYvxGhhiem9XBAiLc=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=lpULZsIuHNfenQ6Z1XhzymemlchbHP0rx8ugCmhzH/el52qKAMg/5Kw/Pn+aZRex3
	 DzcOmT5VEn14wogNltc82SyhuL0CauNP23ULgXtNzbg9gCMw2Mpv+Iwk85Rwo+nOQk
	 L5eOPwYEYxn3vt5jR/4ilD31P4inMrM5NLnuxShIDMgSU+0nTtr3+Fh7BAccBJgj7+
	 1yl71tDipDmp1PeX/afHeCn30Twott/nqkTZz0FiJfEeuIWq4uZHnzZfD95fKYjuVA
	 VU7yvKVpZZ4Gn4+Lo9SOamcZWZqBHvNi90UTe1zSeqRjctuFmlMfARokr2lTZ08KOX
	 5ZI8EUIMgAgrg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 753DC4E9F6;
	Mon, 30 Nov 2026 21:21:42 +0000 (UTC)
From: Han Gao via B4 Relay <devnull+gaohan.iscas.ac.cn@kernel.org>
Date: Tue, 01 Dec 2026 05:21:35 +0800
Subject: [PATCH] riscv: dts: sophgo: sophgo-srd3-10: Increase PHY reset
 deassert delay
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261201-srd3-10-phy-reset-v1-1-8ed7d97ee80c@iscas.ac.cn>
X-B4-Tracking: v=1; b=H4sIAN7oDWsC/x3MPQqAMAxA4atIZgNtxd+riENto2ZRSUQU8e4Wx
 2947wElYVLosgeETlbe1gSbZxAWv86EHJPBGVdZZyyqxAKtwX25UUjpwNKPIdSNa2NbQup2oYm
 v/9kP7/sBvXpb/GMAAAA=
X-Change-ID: 20261201-srd3-10-phy-reset-5abcc7829d95
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>, Chen Wang <chen.wang@linux.dev>, 
 Inochi Amaoto <inochiama@gmail.com>
Cc: Han Gao <rabenda.cn@gmail.com>, Chen Wang <unicorn_wang@outlook.com>, 
 devicetree@vger.kernel.org, sophgo@lists.linux.dev, 
 linux-riscv@lists.infradead.org, stable@vger.kernel.org, 
 Han Gao <gaohan@iscas.ac.cn>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796073701; l=1560;
 i=gaohan@iscas.ac.cn; s=20261021; h=from:subject:message-id;
 bh=oLAnNr34IbrsmxU9nLjtzb5K5wYzXYPa8xqKvf/nxvw=;
 b=9HyVrg667FnUZouGTPjfklml7FEPF5SxmkEkhr3nFCyHZ5uPwT3KqKnEEJ24eUCtFD0+x6HQs
 qq92BtwjiFIDuDIrKTNwt8EHWIiq1I5DWgxmLrRbASXxlonCfRKn1rd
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Han Gao <gaohan@iscas.ac.cn>

The YT8531 PHY on SRD3-10 is not always ready 10 ms after its reset is
released. When phylib configures the RGMII delays at that point, MDIO
reads can still return 0xffff and the RX delay stays at its reset
value. After the interface is reopened, the link comes up at 1 Gbit/s
but received traffic is broken.

Increase reset-deassert-us to 50 ms so that the PHY is ready before its
registers are accessed.

Fixes: 2c7ef3dc129f ("riscv: dts: sophgo: sg2044: Add ethernet control device")
Cc: stable@vger.kernel.org
Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
---
Give the YT8531 PHY on SRD3-10 50 ms after reset deassertion so that
phylib can reliably program its RGMII delays.
---
 arch/riscv/boot/dts/sophgo/sg2044-sophgo-srd3-10.dts | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/riscv/boot/dts/sophgo/sg2044-sophgo-srd3-10.dts b/arch/riscv/boot/dts/sophgo/sg2044-sophgo-srd3-10.dts
index 88ddc8e793f62b4119b2df92ba6357c8e6e75c46..f80e703356e4df13aa1e755f6fc4dcf3984bd832 100644
--- a/arch/riscv/boot/dts/sophgo/sg2044-sophgo-srd3-10.dts
+++ b/arch/riscv/boot/dts/sophgo/sg2044-sophgo-srd3-10.dts
@@ -47,7 +47,7 @@ phy0: phy@0 {
 			reg = <0>;
 			reset-gpios = <&porta 28 GPIO_ACTIVE_LOW>;
 			reset-assert-us = <10000>;
-			reset-deassert-us = <10000>;
+			reset-deassert-us = <50000>;
 			rx-internal-delay-ps = <2050>;
 		};
 	};

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261201-srd3-10-phy-reset-5abcc7829d95

Best regards,
-- 
Han Gao <gaohan@iscas.ac.cn>



_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
