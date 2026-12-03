Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D08C6606A322
	for <linux-riscv@archiver.kernel.org>; Thu,  3 Dec 2026 10:43:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qfonkI1c;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z8AJvMyL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Subject:To:From
	:Date:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=o3ClZUf+orCVFavyDM20TbyzPlDc+KQrJNPL9t1/e2o=; b=qfonkI1crp9uScV4Oyacbx/IpE
	LsH9Wb+9i7w0y5vw8vu4MIzVxjF0gDq4uDicpA8hyYpgdSDDJOsLk7GVir+o6LBWv5n7PuBFQKVij
	cX09s13YQOGlpJvf4goDSgNRnlBGb2NfPDk/lLUNiIvylTrCf9D9sF/I8VAtTzE+2c+qRwd4iVwjv
	zgujiCa/tKh8UARq/cLWvNosK95HcGGE2jyrIhdHKMCiMAXjM6gNbltPpUwqvP6KrgamnUVj7+yx4
	OAF0cB7Xk/FPto9a6y5OByt9ifHgZR9W/E3tQIe33MIoeoK5lHF6Th6qVRaHbJ36J+8MqMx2fIDlL
	DHXqR4Zw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ4HU-0000000ECJ9-3joO;
	Thu, 03 Dec 2026 10:43:16 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ4HT-0000000ECIe-3dth
	for linux-riscv@lists.infradead.org;
	Thu, 03 Dec 2026 10:43:16 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E794D623ED;
	Thu,  3 Dec 2026 10:43:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 47CED1F00896;
	Thu,  3 Dec 2026 10:43:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796294594;
	bh=6T46157/RCboi+rpkHCijDHiA/zWKmzJnsG0JBdB8JU=;
	h=Date:From:To:Subject;
	b=Z8AJvMyL8wXyn3Y1HxTz3t7sYp+QOQyprraaK0BYgJP8ptoUQxEGZHUP6n0LLLLUX
	 3GZKRAA0H1o+JVKFp8SFtFFtcve7xheU+Kq4VUVaR6fDlHrGg4VgPV22IMCyuspYLh
	 ziYEBYCQSXWWap5Yqfev6DPkvHVeLWMzHA31lQNOYGY4taYEXouyySK+BMQeFiPFCw
	 0PBwEzByL+MRkMteTDToCRznQ7UcTjury+S/KfSJAZ6usVd6hmYjuHNxqbtoo1VNXD
	 3FBxXSoO+v8gcACrXi1KmGWt7rZqOBUNydcSfNnnGQoRwOdb0AIXYFL+X0o/AUqaUy
	 U/YdeK4zMCGwg==
Date: Thu, 3 Dec 2026 02:43:13 -0800
From: Drew Fustini <fustini@kernel.org>
To: soc@kernel.org, Arnd Bergmann <arnd@arndb.de>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Linus Walleij <linusw@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Joel Stanley <joel@jms.id.au>,
	Joel Stanley <jms@oss.tenstorrent.com>,
	Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>,
	Drew Fustini <dfustini@oss.tenstorrent.com>,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-riscv@lists.infradead.org
Subject: [GIT PULL] RISC-V Tenstorrent devicetree changes for v7.5
Message-ID: <axFHwSsA1y9iZ_Dy@thelio>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/tenstorrent/linux.git tags/tenstorrent-dt-for-v7.5

for you to fetch changes up to 77d9e5c06412cd8ce25bd350f86e50d83e3ca2b5:

  riscv: dts: tenstorrent: Add Atlantis platform (2026-11-29 22:00:38 -0800)

----------------------------------------------------------------
Tenstorrent device tree changes for v7.5

Add the Atlantis platform, based on the Atlantis SoC with eight
RVA23-compliant Ascalon-XG cores:
- Document the Atlantis and Ascalon-XG compatibles and the Smrnmi
  extension
- Add the SoC device tree with the cores, APLIC, IMSIC, the PRCM clock
  controller and the UARTs
- Add the EVB, an internal bring-up board with UART1 as the console

----------------------------------------------------------------
Drew Fustini (Tenstorrent) (1):
      dt-bindings: riscv: add Smrnmi extension description

Joel Stanley (5):
      dt-bindings: aplic: Add Tenstorrent Atlantis compatible
      dt-bindings: imsics: Add Tenstorrent Atlantis compatible
      dt-bindings: riscv: cpus: Add Tenstorrent Ascalon
      dt-bindings: riscv: Add Tenstorrent Atlantis platform
      riscv: dts: tenstorrent: Add Atlantis platform

 .../bindings/interrupt-controller/riscv,aplic.yaml |   1 +
 .../interrupt-controller/riscv,imsics.yaml         |   1 +
 Documentation/devicetree/bindings/riscv/cpus.yaml  |   5 +
 .../devicetree/bindings/riscv/extensions.yaml      |   6 +
 .../devicetree/bindings/riscv/tenstorrent.yaml     |   4 +
 arch/riscv/boot/dts/tenstorrent/Makefile           |   1 +
 arch/riscv/boot/dts/tenstorrent/atlantis-evb.dts   |  29 ++
 arch/riscv/boot/dts/tenstorrent/atlantis-soc.dtsi  | 467 +++++++++++++++++++++
 8 files changed, 514 insertions(+)
 create mode 100644 arch/riscv/boot/dts/tenstorrent/atlantis-evb.dts
 create mode 100644 arch/riscv/boot/dts/tenstorrent/atlantis-soc.dtsi

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
