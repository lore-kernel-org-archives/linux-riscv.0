Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53F4E606A32D
	for <linux-riscv@archiver.kernel.org>; Fri, 18 Dec 2026 17:39:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IXGrgNn0;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SZn5E/DV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id
	:Date:Subject:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=G7fs5P5Sp0talREjNO+NzleAcRBbmGch6rsS0YYBMWs=; b=IXGrgNn0YomF4P02+PJuEhUTsE
	XEBePSZ3QEfQEMnJ9J+Bu3p1Y+0x2A1eRXmNK1J+a55IwRcBCjB7EkO09KmX5DRhBQ6rWTwu8wRfC
	Zz53CTaHVWivwDLyf1b+zme6f9HryumUTozgsBcCoLTADQam3WJn3+fHdz7zKTrC/JafGBShsn/yl
	zSXjt6MTBxmUNSK9SiEj7GxE/8R5NZy/+9n2lnF/UfNLDwS25EY+6BWa6Uhwb8gB/KdzU47KC+T/m
	3tT8TjRzzo6yEFCJ2CBN1OtkDE2kUsv6LcsfaxU8DKkTBtyFtblXHWs/dWmvqmD/SiKgkv4M3zfIe
	clH6Vmrw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xebuw-00000003Hr6-49Xw;
	Fri, 18 Dec 2026 17:38:54 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xebuv-00000003Hqf-18Qs
	for linux-riscv@lists.infradead.org;
	Fri, 18 Dec 2026 17:38:53 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B56606148C;
	Fri, 18 Dec 2026 17:38:52 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797615532;
	b=zH+xlztzDJSGZ6t1m5ZkuJHZCSVnhTzNr63/32OTbXB92KMIOilQWDD22SXRQEBi1tbn
	 m/OAJ+X9r6WUDkhiuwZjv5CA+HlT+odVrZxjSI6eBjRyEZyfRBrjMvRhDQG57jL/G2dRV
	 /xAh+CSNrH9KF/KEtJdZg+v9OtGuul03BoUGVdDEnXiG5fEyCOvv5YAG3/vrcBHghPsL8
	 /gYxs+0+LBmtWyLo8433RHj098lVr5kg2HlSggUObZsxzvxRO/ONNq1NpG3NgvjU9HIUk
	 je2P7Wxiq4KcFM0T8OtaS1Hfsp+hm1cKo/bcsB7R4NPUkTU/zCtaYY+ghDRKifqz+ig==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797615532;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=V5kl5A4z5qDN08kicdI14dOkILV0joIDdWcFnuOSE+I=;
	b=GX2qyEyjCctIHQZ+91MNNk+PBPh+DPdOxjDJ98AlJc9YFak+XN5F3H+98Sr5nSDwY8cn
	 xsVpyanhCfrmaVAI1cM0j2U3qIfb7F8n/gjalT9nSSq0XWHL8EJUjocmtDRajrN77pOh+
	 mYPNNkeOa4oUIRodN19YlCgcyZkQEORT5yF7+502JtSaWf0YNKgcGMyOm4TxVqAWCgOea
	 1Q+RWw155ywaxY1CwNp38GoaRrp3DfMuwdppzBwDQ7Y578FBIdqzvnVGMn7Q9Pl+JLUmm
	 qkP5mwTvJDGfSosMNpA7CrOStHTD/IHby1hIwXJddDWX+110ZuqzSXGJMrCgBCoJf1g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DD08E1F000D9;
	Fri, 18 Dec 2026 17:38:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797615532;
	bh=V5kl5A4z5qDN08kicdI14dOkILV0joIDdWcFnuOSE+I=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=SZn5E/DVQsMIpcEa7LHIqNuWZgDXf2aarndJnLk3/+D0xyCHwP0ulyG7ukXGD4n6G
	 QmcsSNQVs69MGKgIL0gAYwTJd9lio4UlFdbRHGNp8gSV7oYFbHP0Ubav/6Mlozyqgj
	 m1CCbsE4aohQIqdNBMVLV4vaW6DihqYHUWLOiVCK2anJSO5HZxZssCkood4vaea/Yk
	 3uZ7zBe3jRtMNCQ4axKAhW2MGlWqTWxCvOEaLSod/tzAqrQibLEqlE7HGMyYFpBAhR
	 h4rEW792Bbs2hdDdDbetJBrxbMqCbg/hA3VTefogQXgdvSF4EAtoV1v7pdx1V6mDun
	 KDvEQ3QxEjoqg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 673885541E;
	Fri, 18 Dec 2026 17:38:51 +0000 (UTC)
From: Peng Shun via B4 Relay <devnull+pengshun2007.gmail.com@kernel.org>
Subject: [PATCH 0/2] Add CAN support for SpacemiT K3
Date: Sat, 19 Dec 2026 01:38:46 +0800
Message-Id: <20261219-k3-flexcan-v1-0-420f5025a676@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMwQ6CMBAE0F8he3YTW5sK/orhsC2LrJpqumpIC
 P9Oi8c3mZkFlLOwwqVZIPNPVF6pwBwaiBOlG6MMxWCP1htrOnyccHzyHCmhc62jzpt28Gcog3f
 mUeb97Nr/rd9w5/ipD7URSBlDphSnGlXCum5O3dPXhQAAAA==
X-Change-ID: 20261219-k3-flexcan-4484a9618d67
To: Marc Kleine-Budde <mkl@pengutronix.de>, Yixun Lan <dlan@kernel.org>
Cc: Vincent Mailhol <mailhol@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Troy Mitchell <troy.mitchell@linux.spacemit.com>, 
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
 linux-can@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org, 
 spacemit@lists.linux.dev, Liu Changjie <liucj1228@outlook.com>, 
 Peng Shun <pengshun2007@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797615530; l=2112;
 i=pengshun2007@gmail.com; h=from:subject:message-id;
 bh=0mt7VulGHRaDLHnUOFM/2YkKbPva5MpoG1/v70nuDGs=;
 b=u8HCGtFinEwtH4ORowFszfdENH5qNspFUFr/6cj0jQG4EkXvt5UBVRygV6Mi+1OVZnIJUL1xt
 p8/vygsAS/mAz6kjmfxojurRbGG2XCWhzhwuXgdMALfGJVeXAI7NgOy
X-Developer-Key: i=pengshun2007@gmail.com; a=ed25519;
 pk=PcxB1P611n3ND8UiPiuKGNas9VBq2nchxephyca3YYk=
X-Endpoint-Received: by B4 Relay for pengshun2007@gmail.com/default with
 auth_id=1927
X-Original-From: Peng Shun <pengshun2007@gmail.com>
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Reply-To: pengshun2007@gmail.com
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_REPLYTO_END_DIGIT,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the five FlexCAN controllers in the application processor domain
of the SpacemiT K3. The separate RCPU controllers are out of scope.

The binding builds on Liu Changjie's K1 series [1] in Marc's
flexcan-spacemit branch (3e4f6134a287). The DTS change is against
SpacemiT for-next (88a521f887ab). Please take the binding through
the CAN tree and the DTS through the SpacemiT tree once the binding
dependency is in place.

I booted a K3 BS01DCMA with a 7.4-rc1 based kernel combining the
SpacemiT tree, the FlexCAN driver and binding from [1], and these
changes. I enabled all five controllers in a test copy of the RV2768
DTB and ran internal loopback on each in turn. With SocketCAN local
echo disabled, each port passed 100 Classical CAN frames, 100 CAN FD
frames without BRS and 100 with BRS (500 kbit/s nominal, 2 Mbit/s
data). No RX/TX errors or drops were reported. I had no external bus.

The K3 interrupt table [2] lists INT0 and INT1 per port. The vendor
DTS uses INT0, and all five INT0 lines delivered interrupts in the
test. I couldn't find the event mapping for INT1. Does anyone have
documentation on that line?

Checks: dt_binding_check for fsl,flexcan.yaml and riscv dtbs_check.

I used OpenAI Codex to compare the BSP with the K1 series, draft the
binding, DTS and commit messages, and build and run the tests over
SSH and serial.

[1] https://lore.kernel.org/r/CH5PR19MB997156F41FAD95AC9CE2D38588AC4C2@CH5PR19MB997156.namprd19.prod.outlook.com/
[2] https://github.com/spacemit-com/docs-chip/blob/main/en/key_stone/k3/k3_docs/k3_usermanual/07_interrupts.md

---
Peng Shun (2):
      dt-bindings: can: flexcan: Document the SpacemiT K3 controller
      riscv: dts: spacemit: k3: Describe the five AP CAN controllers

 .../devicetree/bindings/net/can/fsl,flexcan.yaml   |  3 ++
 arch/riscv/boot/dts/spacemit/k3.dtsi               | 60 ++++++++++++++++++++++
 2 files changed, 63 insertions(+)
---
base-commit: 3e4f6134a287b47d13b6a67841be2e3b50f2c837
change-id: 20261219-k3-flexcan-4484a9618d67

Best regards,
-- 
Peng Shun <pengshun2007@gmail.com>



_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
