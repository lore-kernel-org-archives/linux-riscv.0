Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C734606A6B4
	for <linux-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 11:27:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xgfKDy2L;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=einfochips.com header.i=@einfochips.com header.a=rsa-sha256 header.s=NAESA-Selector1 header.b=JnWUKRv+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-Id:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=J4VtQ86iXBqrlKXuP8fi3adt/PsbYMuGYznM4qH0NMQ=; b=xgfKDy2Lm39+iHoWGk+uT+xiR1
	+UFzOYBliG97mLuH+6621RKQsn8rmbqkMFbiGPQw79OYKdgiMIO6RoV0LkoXid+9pCcKA8dx3diVd
	J8zspZ/k+UBiir3K+MBNV1om9UYwyF4pWANW5hwzUKsEin6rS4NLcznOhtrKYitInkxJO20MlC4ly
	7HMsWTMSuhG7y4BD9lJtvnST3avThGXgcIUovoPbvQrZFcWICtrifvtNvYD1iZa8TZEmEkMo6UTr2
	YH9f9TpAt58dlKe4vqiWB+WBRJRsvihn6ISRYRK0PFrc4WarQ0jBTcaQuNFg8LbDBuNQnGmiyGoDh
	lQvCTfIg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYM0Z-00000007ZbO-0x3i;
	Tue, 01 Dec 2026 11:26:51 +0000
Received: from naesa04.arrow.com ([216.150.161.24])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYM0T-00000007ZVx-0Chv
	for linux-riscv@lists.infradead.org;
	Tue, 01 Dec 2026 11:26:49 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=einfochips.com; i=@einfochips.com; l=1360; q=dns/txt;
  s=NAESA-Selector1; t=1796124405; x=1827660405;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=egwyE22GYcVSKwxx8RDomzKB17P67BJ+qfj0w8XonhA=;
  b=JnWUKRv+uOA1Abqbx2Ngm9xHfzU6466nMlrsKZ7xvqRcllTWqk3aN+jc
   kla396dgw52rCuirY7a1Mh/IQH39Adtk9ixY8/6KL1st73ggxZ/2QaT5p
   608qeFlhSh+83kiNhxnxBEQCeN+dEZgWY/olzYtwwnoqb1wOVjfqJ9JAQ
   74kXKV+Ieq+PPT/hlingXmZKZdMzT0GEEuh9iDTNSdZEWB4TqWw6b+AmH
   7RSEyCmqJUjK7dingBQADDtpw6NgM/lZ1hWlEAB9Tu/lha0OiThaum6wB
   tSjkGOAP0hnIj0ZqFBJIzsh5fgBrbAHCGGcaWW45N2jlibeSax0W2iegX
   Q==;
X-CSE-ConnectionGUID: WevUVBk+RLSNs7cxZRgREg==
X-CSE-MsgGUID: RYUybDz5QLOJnP8QCISA4Q==
X-IronPort-AV: E=Sophos;i="6.27,244,1787032800"; 
   d="scan'208";a="129285195"
Received: from unknown (HELO eicahmirelay01.einfochips.com) ([10.100.49.50])
  by naesa04out.arrow.com with ESMTP; 01 Dec 2026 04:26:42 -0700
Received: from AHMCPU1888.localdomain ([172.25.5.100]) by eicahmirelay01.einfochips.com with Microsoft SMTPSVC(10.0.20348.1);
	 Tue, 1 Dec 2026 16:56:41 +0530
From: Pinkesh Vaghela <pinkesh.vaghela@einfochips.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Andi Shyti <andi.shyti@kernel.org>,
	Mika Westerberg <mika.westerberg@linux.intel.com>,
	Mervyn Pretorius <mervynpretorius.oss@gmail.com>,
	linux-i2c@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	Min Lin <linmin@eswincomputing.com>
Cc: Yulin Lu <luyulin@eswincomputing.com>,
	Samuel Holland <samuel.holland@sifive.com>,
	Darshan Prajapati <darshan.prajapati@einfochips.com>,
	Pinkesh Vaghela <pinkesh.vaghela@einfochips.com>,
	Pritesh Patel <pritesh.patel@einfochips.com>
Subject: [PATCH v6 0/7] riscv: eswin: eic7700: Add support for clocks, resets, pinctrl, HSP bus, I2C and watchdog
Date: Tue,  1 Dec 2026 16:56:34 +0530
Message-Id: <20261201112641.493136-1-pinkesh.vaghela@einfochips.com>
X-Mailer: git-send-email 2.25.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginalArrivalTime: 01 Dec 2026 11:26:41.0437 (UTC) FILETIME=[D671DCD0:01DD8186]
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_032645_800752_C9151790 
X-CRM114-Status: UNSURE (   6.95  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Changes in v6:
- Rebased the patches to master branch of linux-next tree having
  latest tag: next-20261130.
- Patch 3/7: include eic7700-pinctrl.dtsi from eic7700.dtsi (instead of
  from the board dts) so the SoC dtsi is self-contained, since the I2C
  nodes reference pin states defined there. Also remove
  eic7700-pinctrl.dtsi from board dts file.
- Removed stray new line after aon_i2c1 node in SoC dtsi file.
- Added "Tested-by" tag of "Mervyn Pretorius" for Patch 1, 2, 4 and 7.
- Link to v5: https://lore.kernel.org/all/20261015125454.1381941-1-pinkesh.vaghela@einfochips.com/

Pinkesh Vaghela (1):
  riscv: dts: eswin: add hsp bus node

Pritesh Patel (5):
  riscv: dts: eswin: add reset generator for EIC7700 SoC
  riscv: dts: eswin: add clock generator for EIC7700 SoC
  dt-bindings: i2c: dw: add ESWIN EIC7700 SoC I2C controller
  riscv: dts: eswin: add I2C controller support
  riscv: dts: eswin: add watchdog support

Yulin Lu (1):
  riscv: dts: eswin: eic7700: add pinctrl support

 .../bindings/i2c/snps,designware-i2c.yaml     |    1 +
 .../dts/eswin/eic7700-hifive-premier-p550.dts |   90 ++
 .../riscv/boot/dts/eswin/eic7700-pinctrl.dtsi | 1065 +++++++++++++++++
 arch/riscv/boot/dts/eswin/eic7700.dtsi        |  256 ++++
 4 files changed, 1412 insertions(+)
 create mode 100644 arch/riscv/boot/dts/eswin/eic7700-pinctrl.dtsi

-- 
2.34.1


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
