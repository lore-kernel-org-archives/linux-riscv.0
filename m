Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33C8E606A31A
	for <linux-riscv@archiver.kernel.org>; Fri, 25 Dec 2026 17:50:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=L3MoR0Y4;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=k8SYgvDP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id:Date:
	Subject:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=JM550gjQnFKw6bMV5HlwDCNQ21ONY0kf9csppCDgn0o=; b=L3MoR0Y4gGknlR/YbYGokqesho
	yCn1RJy8W81kHMqAZkHeAqwdtlY6yc+tY2u+XW/23twT2Usge8b98neVQ31RlLWdEyJw4nQ1ii//O
	RKCx4CMj4PVrUELRa0Qs1j8HbWqx8n/bcaAAvYxG/g+9BIMC2WkrdmS5eC4OT/RYHVaS46RE+JoBV
	bzekZ/yLxFO7EWpDYVGgDLgv79SwMHGHaiH87qXYtZFUeDtB0i2PAn8vX/busRe0xj1CqEMHjkbNr
	0d34RtBl7ovoQnoTOiOg+DjMMvuxUwhh60pIpLDZ90Oi8DsAZuEUuA7XDscL3+l66UmxB3n03VcHJ
	z/bbEEcw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh9Qk-0000000GcHq-1gBR;
	Fri, 25 Dec 2026 17:50:14 +0000
Received: from mout-p-202.mailbox.org ([2001:67c:2050:0:465::202])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh9Qh-0000000GcHN-2U2F
	for linux-riscv@lists.infradead.org;
	Fri, 25 Dec 2026 17:50:13 +0000
Received: from smtp2.mailbox.org (smtp2.mailbox.org [IPv6:2001:67c:2050:b231:465::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-202.mailbox.org (Postfix) with ESMTPS id 4jwtY86wHbzMls0;
	Fri, 25 Dec 2026 18:50:04 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1798221005;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=NGcgXEGvnfcRQBDL4Bp3Zr9jDQGjwTIAZvProHsD2m0=;
	b=k8SYgvDPT395wGakcApmJ4CesM+6BA1PTCL/HaumbJywpaJhktOYtHAeoxUWHoezDcTirj
	heXI0rG9EIRL18mQ9r+6rj+qQY9znW437UUFfZBHeKD3elwX3OBXsmAltmkAN4XtRukLf9
	Yk8wi7w601O9vVgIinK3pFSd36n1R4haziOY9fQzKd775vU+jNjXptcl5zVMR+MthV+8yO
	UGwBaGqbWEgBKPaSD28pledfMo6xBXv29F/Nkg+C7ilfWuw/6jOCj8uRLYBH3PRddRG19W
	j2D3fi+/g67j2WIqSDSyQVwNqZjPUeb+FEKLjIWiCYaNUTVf6cXYJVBGleaqAQ==
From: Shuwei Wu <shuwei.wu@mailbox.org>
Subject: [PATCH 0/2] Fix Milk-V Duo S pin power-source voltages
Date: Sat, 26 Dec 2026 01:49:39 +0800
Message-Id: <20261226-b4-sg2000-duos-uart4-v1-0-a3468112b067@mailbox.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIALOsLmsC/yXMQQ6CMBBA0auQWTtJGYtSr2JcQDvFcQGkQ40J4
 e4WWL7F/ysoJ2GFR7VC4q+oTGNBfanAv7txYJRQDGToVhNdsbeoAxljMORJMXdpsRjbxjobfXD
 uDiWdE0f5Hdvn67Tm/sN+2V+wbX+iIs34eAAAAA==
X-Change-ID: 20261223-b4-sg2000-duos-uart4-f85494fcd997
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>, Chen Wang <chen.wang@linux.dev>, 
 Inochi Amaoto <inochiama@gmail.com>, Joshua Milas <josh.milas@gmail.com>
Cc: devicetree@vger.kernel.org, linux-riscv@lists.infradead.org, 
 sophgo@lists.linux.dev, Shuwei Wu <shuwei.wu@mailbox.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798220997; l=1874;
 i=shuwei.wu@mailbox.org; s=20251125; h=from:subject:message-id;
 bh=oSQh17mNAXs9M1UlJb50EzMovigW0Zi/zXvJEkHNOV8=;
 b=CLct2pAYpQvNZBG8UDmVb3o9wFanKeGmVu7DacsKLipCSvY+bhFjtOk7k/qW9sLdzNcH7kKpN
 IskXSyvpVdMAtAK0deqVsovQS5TcSisFXWSCC2lfiiRIFcCQDUsxrZD
X-Developer-Key: i=shuwei.wu@mailbox.org; a=ed25519;
 pk=qZs6i2UZnXkmjUrwO5HJxcfpCvgSNrR4dcU5cjtfTSk=
X-MBO-RS-META: bq4nbms5pgzrs3addew5kgcbbi49ndc1
X-MBO-RS-ID: 685e9c8c043aecadd48
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261225_095011_780139_0C484533 
X-CRM114-Status: UNSURE (   5.52  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Update the power-source values for emmc_cfg, i2c4_cfg, and uart4_cfg
in both the riscv and arm64 Milk-V Duo S devicetrees based on the
Milk-V Duo S v1.1 schematic [1], where VDDIO_EMMC and VDDIO_VIVO are
supplied at 3.3 V and VDDIO_RTC is a 1.8 V-only domain.

Tested on a Milk-V Duo S running Linux v7.4.

Before the fix, 4300000.mmc fails to bind to sdhci-dwcmshc and
pinconf-pins reports 1800 on the i2c4 pins and 3300 on the uart4 pins:

  # ls /sys/class/mmc_host
  mmc0  mmc2
  # dmesg | grep mmc
  [    1.753380] mmc0: SDHCI controller on 4310000.mmc [4310000.mmc] using ADMA 64-bit
  [    2.209364] mmc2: SDHCI controller on 4320000.mmc [4320000.mmc] using ADMA 64-bit

After the fix, 4300000.mmc binds and registers mmc1, and pinconf-pins
reports 3300 on the eMMC and i2c4 pins and 1800 on the uart4 pins:

  # ls /sys/class/mmc_host
  mmc0  mmc1  mmc2
  # dmesg | grep mmc
  [    1.750284] mmc0: SDHCI controller on 4310000.mmc [4310000.mmc] using ADMA 64-bit
  [    1.752003] mmc1: SDHCI controller on 4300000.mmc [4300000.mmc] using ADMA 64-bit
  [    1.878043] mmc1: Failed to initialize a non-removable card
  [    2.226762] mmc2: SDHCI controller on 4320000.mmc [4320000.mmc] using ADMA 64-bit

[1] https://github.com/milkv-duo/duo-files/blob/main/duo-s/hardware/duo_s_SCH_v1.1.pdf

---
Shuwei Wu (2):
      riscv: dts: sophgo: sg2000-milkv-duo-s: Fix pin power-source voltages
      arm64: dts: sophgo: sg2000-milkv-duo-s: Fix pin power-source voltages

 arch/arm64/boot/dts/sophgo/sg2000-milkv-duo-s.dts | 14 +++++++-------
 arch/riscv/boot/dts/sophgo/sg2000-milkv-duo-s.dts | 14 +++++++-------
 2 files changed, 14 insertions(+), 14 deletions(-)
---
base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
change-id: 20261223-b4-sg2000-duos-uart4-f85494fcd997

Best regards,
--  
Shuwei Wu <shuwei.wu@mailbox.org>


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
