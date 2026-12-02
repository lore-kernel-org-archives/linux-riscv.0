Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C100606A682
	for <linux-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 02:31:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZJ9HjqAk;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lhee6e30
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=STm7+FhyBAoyKWCA27NHQ8udU/Ho6bnUOf0j54UaXfY=; b=ZJ9HjqAk0qSlju8b+SwlrXIdzL
	jh0HfBYmVWovP+kcKDFKSGAnZF5T4eSioP3ioUrLQNs/dBcn3lGIP4qkKbWlMJzDjQFKpSwxADi4R
	PY6SdvjEDDHx6As2fhkHzo1IVcGl9TOMQcNyGjV0g6Ff4skPFbx5LPkJFKHFkquLaycml130YXffh
	9+1LOf3uNwhWFbtHclbq5XS1m6GguobxAzwc7cT9XAByRLpf3USGYBk3i6gp76+NHNcWnHaLggiYb
	/IZJR9urjHdlhI7kzadz/HRQ5igoFCZXUB6c/XNoSQL8E3KvWxgj9Nc0n/9wEY457ml0WQLa8reL4
	N6GObE3Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYa8N-00000009y80-0xTl;
	Wed, 02 Dec 2026 02:31:51 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYa8L-00000009y7n-470x
	for linux-riscv@lists.infradead.org;
	Wed, 02 Dec 2026 02:31:50 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 22E35605D4;
	Wed,  2 Dec 2026 02:31:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 55D241F00893;
	Wed,  2 Dec 2026 02:31:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796178708;
	bh=p2IyNRmE6DaTBC3XkRu8AUuHlNQt/uPmSMM6SqLElTI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Lhee6e30QojdmRLZbIJR+4qsD511abHF3KcHpBvysVvSo5A+TT0ygn0xaKkHDykeO
	 XZWt/s32CzoxhX1HhzQSI3zuQANdPTlu4JrZvWFd3WOfGp2Wq3I9cvGJH47Yz2J9hK
	 zjCgAv9TAYJ1vsD/Xiy+L+iaA2XvIHQqgvQMP18Y+e/PdrDVLrqpspxG1BpEESzD4l
	 9eRh1Q0IMW7M4HhtACTpFcuiiDQLkLlTTsxLd08Do0NXnjiih1glOcwiquZEt+lZVo
	 761V/pQhlMkWjKbfPfuD17R5FVi3xdbpwStLB7s3C8DaUIiEF+qEf8oM3McOnN5X2c
	 uoUbvVVVyLj2A==
Date: Wed, 2 Dec 2026 02:31:46 +0000
From: Yixun Lan <dlan@kernel.org>
To: E Shattow <e@freeshell.de>
Cc: Hung-Chun Tseng <alan.tseng.cs@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	devicetree@vger.kernel.org, linux-riscv@lists.infradead.org,
	spacemit@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/2] riscv: dts: spacemit: mark K1 boot nodes
 bootph-pre-ram
Message-ID: <20261202023146-GKA26959@kernel.org>
References: <20261024092558.143621-1-alan.tseng.cs@gmail.com>
 <20261124231909-GKB245721@kernel.org>
 <311a1481-0849-4865-88f4-636f13c2c6dc@freeshell.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <311a1481-0849-4865-88f4-636f13c2c6dc@freeshell.de>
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi E Shattow,

On 16:49 Tue 24 Nov     , E Shattow wrote:
> Hi Yixun,
> 
> On 11/24/26 15:19, Yixun Lan wrote:
> > Hi Hung-Chun, 
> > 
> > On 17:25 Sat 24 Oct     , Hung-Chun Tseng wrote:
> >> On the SpacemiT K1 the BootROM loads the next boot stage into SRAM, and
> >> that stage sets up DRAM. This series marks the nodes it needs for that
> >> bootph-pre-ram: the SoC clocks, UART, boot media and the two I2C buses
> >> in k1.dtsi, and the board EEPROM (which holds the DRAM configuration),
> >> the PMIC rails and the SPI NOR in the board files.
> >>
> >> The vendor confirmed that the BootROM itself does not access the
> >> EEPROM [1]. It is tagged because bootph-pre-ram covers the phase that
> >> sets up SDRAM, and DRAM cannot be trained without it.
> >>
> >> Testing: all K1 DTBs build, and dtbs_check is clean for them with and
> >> without this series.
> >>
> >> I used Claude to help read the U-Boot SPL and the device trees. I
> >> checked the changes and ran dtbs_check myself.
> >>
> >> Changes in v3:
> >> - Reword both commit messages to describe the hardware instead of what
> >>   an SPL does, and drop the U-Boot paragraph from patch 1 (E)
> >> - Tag i2c2 in k1.dtsi too, as every K1 board has the EEPROM there
> >> - Tag eeprom@50 on the OrangePi RV2 and R2S, missed in v2 (Sashiko)
> >> - Drop the Assisted-by tags, see commit 1e035297ffda
> >> - Keep E's Reviewed-by on both patches, as the changes are the ones
> >>   discussed on v2
> >> - Link to v2: https://lore.kernel.org/all/20261017180141.3477743-1-alan.tseng.cs@gmail.com/
> >>
> >> Changes in v2:
> >> - Tag i2c8 in k1.dtsi instead of in every board file (Yixun)
> >> - Rebase onto the spacemit dt-for-next branch
> >> - Link to v1: https://lore.kernel.org/all/20261012235624.77993-1-alan.tseng.cs@gmail.com/
> >>
> >> [1] https://lore.kernel.org/all/20261021083425-GKA125937@kernel.org/
> >>
> >> Hung-Chun Tseng (2):
> >>   riscv: dts: spacemit: k1: mark boot-critical SoC nodes bootph-pre-ram
> >>   riscv: dts: spacemit: mark K1 board boot devices bootph-pre-ram
> >>
> > I'd not put this series on hold, we generally could address other
> > remains of issue/improvement later. so with
> > 
> > Reviewed-by: Yixun Lan <dlan@kernel.org>
> 
> With regard to mainline U-Boot use of devicetree-rebasing there is a
> robust method in U-Boot build system for overrides such that we may
> adopt these proposed changes there before they are accepted in Linux.
> 
Yes, I'm aware of this, and that's fine by me

> With changes-requested all addressed for v4 I expect the shape of this
> will be good and it is not holding back anything in Linux kernel. The
> hold is only due having to ask for what the closed-source BootROM is
> doing and waiting for this confirmation now instead of having access to
> see its code directly. There are intellectual property warnings
> published by SpacemiT prohibiting reverse-engineering the BootROM so it
> cannot be expected to proceed any more quickly than asking and waiting
> for a reply.
> 
I don't fully understand your concern here, neither bootph-pre-ram nor
the Device Tree will be used by BootROM, there is no dependency between them..

> If you would like to abandon the approach I suggest of considering the
> effects of BootROM peripheral configuration as a hardware environment
> needing device tree description and bootph-pre-ram hints for
> constrained-memory SPL, then that topic can also be discussed. Please be
> clear what your expectations are, thanks!
> 
As my knowledge, the bootph-pre-ram property is used by the filtering mechanism
(via fdtgrep) of U-Boot's Device Tree to retain necessary nodes in the SPL phase.
You can check final result spl/u-boot-spl.dtb.

-- 
Yixun Lan (dlan)

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
