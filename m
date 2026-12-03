Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29590606A32C
	for <linux-riscv@archiver.kernel.org>; Thu,  3 Dec 2026 02:15:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1CrNVfeC;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PtAeMsma
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=cQMmysyNU0F4IMdvh/vNtJ35wSbT9FQUDEDKOQas0jQ=; b=1CrNVfeC2nrv90JYEpxy7LDh+T
	4PFqLEpGUwf37PT0pXiKF1sqqhg3K679fAhhOlvV2IIy2j369/Sb4eIHfEFtag3QVLPs0XN1D8MV3
	u0qTWWbAsWDevo0e9JtVNiR3jwZzcBJPsFwz6tr1hjldlx/XiJUlj8wdI/BDKPd6imHHwLtRc4KWu
	budyY1q+WtfcREVSlIDlHoj1WktBDQ8fQxiYj/igHcEzTEQ6zGI7wlyDOaAHZz+CmublgI57flBcf
	We/LmcQslu7hFq5wigtLr6A0QgXQdTgVQOJm6VoGiNQARKfW9bqpcs4KACA5eW75cy38zJWpf/Et1
	QDMpzEUQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYwMD-0000000DCiX-258J;
	Thu, 03 Dec 2026 02:15:38 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYwMC-0000000DCiM-0ZCJ
	for linux-riscv@lists.infradead.org;
	Thu, 03 Dec 2026 02:15:36 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id CCB58441B4;
	Thu,  3 Dec 2026 02:15:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C8B691F00893;
	Thu,  3 Dec 2026 02:15:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796264135;
	bh=8IFWenM25AvTNvma22yCVKbMzZoxI3SoEh5TyOzyJJk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PtAeMsmaM6fbWIY5SjsaAPtTMA64dAXiYGDIsY+S6eFDREYClHEH+rpt1QobSICMa
	 W27wn/5xtEnBoakTNX1HzKdUr3fWH12/0llN8aMrqtnLEv3cEwoe1ZoQIzUh/XCwxB
	 eigsk0q3GSJkXVZ4XdgQuleVRAjr971vxoD/QDAObTr4X7Ey+1MB7UJBBhB0psQUD9
	 5VWiziz3aeKHLsR6JyCBvjEINWxhmIQp6EJcREis7jOpWuEJosbZzCTi33px1REJyZ
	 hxZdScRRzkWzx+x+ljufFEmwpUqqAfR/UzhZcp4fBCFv5U5DvQVgnNKU7yA9vtxIUx
	 tCt0h6Zxc9KAQ==
From: Yixun Lan <dlan@kernel.org>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Guodong Xu <docular.xu@gmail.com>,
	Yangyu Chen <cyy@cyyself.name>,
	Troy Mitchell <troy.mitchell@linux.spacemit.com>
Cc: Yixun Lan <dlan@kernel.org>,
	devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	spacemit@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/2] riscv: dts: spacemit: Add K3 CoM260 TQ support
Date: Thu,  3 Dec 2026 02:15:27 +0000
Message-ID: <179626410387.1502722.4012324169489042731.b4-ty@b4>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261117-k3-tq-dts-based-on-com260-v2-0-68b337bd8938@linux.spacemit.com>
References: <20261117-k3-tq-dts-based-on-com260-v2-0-68b337bd8938@linux.spacemit.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 17 Nov 2026 08:48:50 +0000, Troy Mitchell wrote:
> This series adds device tree support for the K3 CoM260 TQ board, a
> K3 CoM260 module on the TQ carrier board.
> 
> The board uses the CoM260 module description for the UART console,
> Ethernet, module EEPROM and PMIC, and describes the carrier's Ethernet
> PHY LEDs.
> 
> [...]

Applied to SpacemiT SoC tree at 'dt-for-next' branch, thanks!

[1/2] dt-bindings: riscv: spacemit: Add K3 CoM260 TQ
      commit 173312e66fc714576d5abb4b80c28e25addbbc3b
[2/2] riscv: dts: spacemit: Add K3 CoM260 TQ support
      commit 6c3b185d39d2fb8f59d772882e411ed0108408d5

https://git.kernel.org/pub/scm/linux/kernel/git/spacemit/linux.git

Best regards,
-- 
Yixun Lan <dlan@kernel.org>

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
