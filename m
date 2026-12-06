Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 321C1606A31F
	for <linux-riscv@archiver.kernel.org>; Sun,  6 Dec 2026 16:35:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Isb/muTO;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hXR/xhJz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:MIME-Version
	:Subject:Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=DspiQdFmnQFwwegRjQEaNoFKK3Btz7uMK8uRdWE3KKw=; b=Isb/muTOsYE9IiKjNQD+QIpaAn
	IwMuYeskfmSLoLKJCIi0PxFmJrsMCrpL7tdPyVq4P8BNh8TlN0C6O9RazFM3ZGPq8WYk3zSG/TGMz
	wG+z0PyvSPv0y6a4klbbWQesm9PLrdyZrHZpNzSyMCoG2wkvJd3HHhZ09Y3kXEUu8rR+Z5zDQ/6Iu
	Q3P8RPsg0D79sapqFdgcmkzjofqPQsRZfMU0irhr5o4SNP+u6Vgf5qu9JxQN0HwXqZ6H0lSja6nwZ
	Eajwfptr9BSmuZ0b4O1fxTY4PO+Fkj3sRgDg3LXRe0sPgP2ldUYxpFlkz9COkSr/lp3mjBtSYEElU
	hLcXb4tg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaFCQ-00000003ki9-0rgp;
	Sun, 06 Dec 2026 16:34:54 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaFCO-00000003kho-0vRL
	for linux-riscv@lists.infradead.org;
	Sun, 06 Dec 2026 16:34:52 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8656A43620;
	Sun,  6 Dec 2026 16:34:51 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796574891;
	b=YK42tMdQwTyxozfM2c28ntblzeDYebGxMwc+pnNPpbWmys68Q8z2bXNzzkHfKk79CW6N
	 uxBZFq3vcND4YZzFZ6P26IaAgbh1f5nNx+Tp7eznXWCqQLg1atKoLQFpOti3bceOF9//H
	 gJB9BOjSIvv68n57o/tJWVoj4gpE2bhuYkshi1mL/EUdvnvxJ+W16qR+KatnAqHsTMx2B
	 Vn+mDm02M1MFLdTBniv2H8dWwKs51//Rd0l6JM2v2mFy5dlCtovWhjaMCl9BpzDDjb6CW
	 ZNWslh/DgoeX58iXBJCSNeEOrLPBLQhcgHN0Th/MIKDEBdQt70OtsLn7RkC4UfvZz7w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796574891;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=TvESmfFAejBrlSvC6n4teKj6OM4w8Ufz2OpfQ57OvpQ=;
	b=zpEAHEhlMMmqBKhPp+ahyddOktEZtQNwSS4ptJ6XwvvxjuUK7WyR4nRHbTuKqeA1sYeE
	 22BRtRE7i0sByn9pZdtotdTfKM2Zc4f862LioPO80nheKadmdpeb6bmij+5DSZi3vEu9a
	 FxzF4bIemtxzjiSYxdyAxNKI3lOcPunsLE2D/8jPrXXha12IR9udcXhgIIDsHjjT9RfwT
	 MSrkEQvf6kVZhUazXeyIi+Fw3o8CKu6GoRHcVVDXqGUvfW/ie/c9iWeK7oRiTRR1hPxkC
	 JhaZ4dhyDhrT6ro2vhSMAB1nfiiJMq+ZaRDjMDbv8cv48yBEELRVNz1e93vWJEP/ctw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CBF9F1F0092B;
	Sun,  6 Dec 2026 16:34:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796574891;
	bh=TvESmfFAejBrlSvC6n4teKj6OM4w8Ufz2OpfQ57OvpQ=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=hXR/xhJzv8TvMGbOTNIPw3xibw9kXJec95VlU4he/nlYDnCA7DJXn2UrZhKddhavn
	 L6pLTTVC93i1+ennq2tZxubPVemNcgBXEjOxMnPFEeB/2E/dr7VibJ5FuUsob07DiG
	 0q2fswgwIQWiLcreFnWjw0d656Tvq6NjJB7FqsIV0bhto/6jQUG1c8xmoXLtLvFuES
	 67VFMqF024IV1tqPUQ7bJjWHz5DSPrKL2n+SAO497qFZcAmJNo1rFPexCwGHLlGp3U
	 0Sivt0jr35rRGEenXnh0dLSlm/EzG65TPweHD5M84166ORWzGUe7TQVGP4aS4Cii2O
	 Xakl/u+8ykgjA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2CAB3507F9;
	Sun,  6 Dec 2026 16:34:50 +0000 (UTC)
From: Han Gao via B4 Relay <devnull+gaohan.iscas.ac.cn@kernel.org>
Date: Mon, 07 Dec 2026 00:34:47 +0800
Subject: [PATCH fixes] riscv: dts: thead: meles: run the eMMC at HS400
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261207-meles-emmc-fix-v1-1-1d532de0fc82@iscas.ac.cn>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWM0QrCMBAEf6Xccw+SUKz4K6UPMW70xETJqRRK/
 t3Uvu0M7KykKAKlU7dSwVdUnrmB7TsKN5+vYLk0JmfcwTozcsIDykgpcJSF/XG03tgBJkZqp1d
 B0//gRPuad62f8x3hvcWo1h8Bn03YeQAAAA==
X-Change-ID: 20261207-meles-emmc-fix-a871a014e0ff
To: Drew Fustini <fustini@kernel.org>, Guo Ren <guoren@kernel.org>, 
 Fu Wei <wefu@redhat.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>, Han Gao <gaohan@iscas.ac.cn>
Cc: Han Gao <rabenda.cn@gmail.com>, linux-riscv@lists.infradead.org, 
 devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796574888; l=1147;
 i=gaohan@iscas.ac.cn; s=20261021; h=from:subject:message-id;
 bh=zHTPVE/DIvSTDUGVjJ+q+oTzgxgJakf2b/t/nS2EuDU=;
 b=BmQspJ3ILzkFOD6IdkFSDrkwVlZ5bqMNam1Kjq1mfQmRk7wjWaivs/Me32E8+WPzEs2nvBh+p
 rss9W9hYqZ4AyxAc3UXlWBxZ4Aor5m1UBTlGSMns7Bs3X7VobA14hLs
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

The eMMC node limits the clock to 52 MHz. The module runs HS200 at
49.5 MHz. Reads reach 43.3 MB/s.

Run the module at HS400 with a 198 MHz clock. On a 16 GiB Meles with an
A3A562 module, reads reach 163.7 MB/s. Two 256 MiB reads return the same
data as before.

Fixes: 8360e1bcc246 ("riscv: dts: thead: add Milk-V Meles")
Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
---
 arch/riscv/boot/dts/thead/th1520-milkv-meles.dts | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/arch/riscv/boot/dts/thead/th1520-milkv-meles.dts b/arch/riscv/boot/dts/thead/th1520-milkv-meles.dts
index 1c9de6b37a3e..f23a22c5d08c 100644
--- a/arch/riscv/boot/dts/thead/th1520-milkv-meles.dts
+++ b/arch/riscv/boot/dts/thead/th1520-milkv-meles.dts
@@ -100,9 +100,8 @@ &dpu {
 
 &emmc {
 	bus-width = <8>;
-	max-frequency = <52000000>;
-	cap-mmc-highspeed;
-	mmc-ddr-1_8v;
+	max-frequency = <198000000>;
+	mmc-hs400-1_8v;
 	non-removable;
 	no-sdio;
 	no-sd;

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261207-meles-emmc-fix-a871a014e0ff

Best regards,
--  
Han Gao <gaohan@iscas.ac.cn>



_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
