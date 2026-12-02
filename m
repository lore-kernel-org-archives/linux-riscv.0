Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31C78606A322
	for <linux-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 12:59:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Lq5dtcYm;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GtPahV2s
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=JBHPhHnOFynRaDN/LD+yS5+VBNhjasjZYtmOqDHBXqY=; b=Lq5dtcYmx3rBqfadPUSlQAUdzN
	doMeMJGctGY/UyoHusWlxZDOpaiMpJC5VzqAWkC9uEt1zm2nKXIMDodZZNNp+kBnKAIdu27HcaIXs
	sVXmIQfNNIIaW9siV1lzOHdZXvMjN3tT6x1rQNso0qMewrGFiU9j/JvoddaeGm7ST7Y4lGPqecioN
	sxoMuncbsQYmea/kyDYBT01fccPxy2/je4OLjYRAJOWhHGIZNtCdUl8UXh4gStKaYcpBh9JRpcpKW
	A20CcFa7CgPiGJmV4D8iVLp29NoUc6WOaVFNGXK/vLPrNTVC+6V3NWJyyHxgCORcg2ZSx6DREY+VL
	llBC5/Hg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYjw2-0000000BXcy-3cUP;
	Wed, 02 Dec 2026 12:59:46 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYjw1-0000000BXc9-0Avm
	for linux-riscv@lists.infradead.org;
	Wed, 02 Dec 2026 12:59:45 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2ECE3618C6;
	Wed,  2 Dec 2026 12:59:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5731E1F00935;
	Wed,  2 Dec 2026 12:59:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796216383;
	bh=D6Xs4mEYE4xXGfmjLms/1mHjCEnDoGfaRj3KbP6EQGA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=GtPahV2sLw711UeAPZGCKZZeg+vMXOJPll5j9Hw9Z7YiGc3fxqbqPQ5oW7n+qklZq
	 IZCYNcqSC81EjP4aFgED0q76f6kFzx8CPt24RUvn8c1URKrBw8Wga/kfXVGQzQDE5r
	 NOXgki9CVyDNV2zjm30N1tCaPXvEmA/3EGZaktrb0L3ZuDwjWTFD7cn3coL28kAil+
	 Mw8oJFXvmavXSu+d0FIJrqHSLfJ9BHdBwTSqgLU8VN0Q6bF6GLJcKX9DVnV3jdzKs8
	 67Y+wi8IWYhL4Jc3/FwkgfoiruESH3IEOemEo69OF3Alcdt8E4mwU9qq0+JRzZPtTX
	 GjM2zDdDnu8Lg==
Date: Wed, 2 Dec 2026 12:59:40 +0000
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
Message-ID: <20261202125940-GKA2058@kernel.org>
References: <20261024092558.143621-1-alan.tseng.cs@gmail.com>
 <20261124231909-GKB245721@kernel.org>
 <311a1481-0849-4865-88f4-636f13c2c6dc@freeshell.de>
 <20261202023146-GKA26959@kernel.org>
 <485f9dc4-e958-4b7d-ba45-3ae0294c6f01@freeshell.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <485f9dc4-e958-4b7d-ba45-3ae0294c6f01@freeshell.de>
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

On 00:09 Wed 02 Dec     , E Shattow wrote:
> Hi Yixun,
> 
> On 12/1/26 18:31, Yixun Lan wrote:
> > Hi E Shattow,
> > 
> > On 16:49 Tue 24 Nov     , E Shattow wrote:
> >> Hi Yixun,
> >>
> >> On 11/24/26 15:19, Yixun Lan wrote:
> >>> Hi Hung-Chun, 
> >>>
> >>> On 17:25 Sat 24 Oct     , Hung-Chun Tseng wrote:
> >>>> On the SpacemiT K1 the BootROM loads the next boot stage into SRAM, and
> >>>> that stage sets up DRAM. This series marks the nodes it needs for that
> >>>> bootph-pre-ram: the SoC clocks, UART, boot media and the two I2C buses
> >>>> in k1.dtsi, and the board EEPROM (which holds the DRAM configuration),
> >>>> the PMIC rails and the SPI NOR in the board files.
> >>>>
> >>>> The vendor confirmed that the BootROM itself does not access the
> >>>> EEPROM [1]. It is tagged because bootph-pre-ram covers the phase that
> >>>> sets up SDRAM, and DRAM cannot be trained without it.
> >>>>
> >>>> Testing: all K1 DTBs build, and dtbs_check is clean for them with and
> >>>> without this series.
> >>>>
> >>>> I used Claude to help read the U-Boot SPL and the device trees. I
> >>>> checked the changes and ran dtbs_check myself.
> >>>>
> >>>> Changes in v3:
> >>>> - Reword both commit messages to describe the hardware instead of what
> >>>>   an SPL does, and drop the U-Boot paragraph from patch 1 (E)
> >>>> - Tag i2c2 in k1.dtsi too, as every K1 board has the EEPROM there
> >>>> - Tag eeprom@50 on the OrangePi RV2 and R2S, missed in v2 (Sashiko)
> >>>> - Drop the Assisted-by tags, see commit 1e035297ffda
> >>>> - Keep E's Reviewed-by on both patches, as the changes are the ones
> >>>>   discussed on v2
> >>>> - Link to v2: https://lore.kernel.org/all/20261017180141.3477743-1-alan.tseng.cs@gmail.com/
> >>>>
> >>>> Changes in v2:
> >>>> - Tag i2c8 in k1.dtsi instead of in every board file (Yixun)
> >>>> - Rebase onto the spacemit dt-for-next branch
> >>>> - Link to v1: https://lore.kernel.org/all/20261012235624.77993-1-alan.tseng.cs@gmail.com/
> >>>>
> >>>> [1] https://lore.kernel.org/all/20261021083425-GKA125937@kernel.org/
> >>>>
> >>>> Hung-Chun Tseng (2):
> >>>>   riscv: dts: spacemit: k1: mark boot-critical SoC nodes bootph-pre-ram
> >>>>   riscv: dts: spacemit: mark K1 board boot devices bootph-pre-ram
> >>>>
> >>> I'd not put this series on hold, we generally could address other
> >>> remains of issue/improvement later. so with
> >>>
> >>> Reviewed-by: Yixun Lan <dlan@kernel.org>
> >>
> >> With regard to mainline U-Boot use of devicetree-rebasing there is a
> >> robust method in U-Boot build system for overrides such that we may
> >> adopt these proposed changes there before they are accepted in Linux.
> >>
> > Yes, I'm aware of this, and that's fine by me
> > 
> >> With changes-requested all addressed for v4 I expect the shape of this
> >> will be good and it is not holding back anything in Linux kernel. The
> >> hold is only due having to ask for what the closed-source BootROM is
> >> doing and waiting for this confirmation now instead of having access to
> >> see its code directly. There are intellectual property warnings
> >> published by SpacemiT prohibiting reverse-engineering the BootROM so it
> >> cannot be expected to proceed any more quickly than asking and waiting
> >> for a reply.
> >>
> > I don't fully understand your concern here, neither bootph-pre-ram nor
> > the Device Tree will be used by BootROM, there is no dependency between them..
> > 
> 
> There should be a confirmed description in device tree of everything
> that BootROM code is capable of interacting with. Much of it is already
> there and there is no "bootrom" hint as such to commit to the source
> tree. BootROM hardware is proprietary so we should prioritize this and
> get it done while we have access to SpacemiT vendor to answer these
> questions.
> 
> Additionally, and not in-place-of, we tag all of these BootROM-adjacent
> nodes as pre-ram because that is an accurate description for peripherals
> configured by a SpacemiT K3 SoC BootROM which does not set up DRAM.
..
> Logically everything this BootROM touches at runtime is pre-ram hardware.
> 
Ok, Now I see your point, but it's not correct! bootph-pre-ram tag is NOT
for devices touched by BootROM..

Just let me quote from U-Boot doc: doc/device-tree-bindings/bootph.yaml

Here says the goal of why introducing different bootph tags

"
  Some programs run in memory-constrained environments yet want to make use
  of device tree.

  The full device tree is often quite large relative to the available memory
  of a boot phase, so cannot fit into every phase of the boot process. Even
  when memory is not a problem, some phases may wish to limit which device
  nodes are present, so as to reduce execution time.

"
and from doc/develop/spl.rst

"
The U-Boot device tree is filtered by the fdtgrep tools during the build
process to generate a much smaller device tree used in SPL (spl/u-boot-spl.dtb)
with:

- the mandatory nodes (/alias, /chosen, /config)
- the nodes with one pre-relocation property:
  'bootph-all' or 'bootph-pre-ram'

fdtgrep is also used to remove:

- the properties defined in CONFIG_OF_SPL_REMOVE_PROPS
- all the pre-relocation properties
  ('bootph-all', 'bootph-pre-ram' (SPL), 'bootph-pre-sram' (TPL) and
  'bootph-verify' (VPL))

All the nodes remaining in the SPL devicetree are bound
(see :doc:`/develop/driver-model/design`).

NOTE: U-Boot migrated to a new schema for the u-boot,dm-* tags in 2023. Please
update to use the new bootph-* tags as described in the
doc/device-tree-bindings/bootph.yaml binding file.
"

To conclude, bootph-pre-ram is used for tagging nodes which used in SPL phase.


> I have made the mistake of describing this in the confusing view of what
> the SPL could expect:
> 
> 1. It matters not at all if BootROM *uses* device tree, because *BootROM
> is hardware*.
> 
> 2. It also does not matter *what* the initial SPL does actually, be it
> U-Boot or something else, or if it ever does things that BootROM does
> not (DRAM setup).
> 
> 3. The application of bootph-pre-ram is *not limited to* the
> BootROM-affected configuration. However it is the starting point and we
> have access to a vendor willing to answer questions, let's do that now
> and get on with the rest of it.
> 
> In the theoretical situation of unlimited SRAM and no need for DRAM then
> I would still want that all the peripherals that BootROM touches
> described with pre-DRAM hints, and a record of conversation on to the
> mailing lists or commit log and/or vendor documentation for a clear
> identification of what is possible to be touched by BootROM just prior
> to the initial SPL code execution.
> 
..
> My concern (summarized) is we should identify clearly all of the
> potential peripherals, clocks, everything that BootROM might touch, and
> also as a matter of how this affects Linux source tree to then give this
> all the pre-DRAM hint for device tree description.
> 
No, the goal of boot-pre-ram is to identify devices which used in SPL phase,
Could also include the media storage, like SPI nor flash, SD Card, eMMC..
while Linux Source can not rely any pre-configuration inherited from
 BootROM, instead it should always assume booting from a clean environment.

> >> If you would like to abandon the approach I suggest of considering the
> >> effects of BootROM peripheral configuration as a hardware environment
> >> needing device tree description and bootph-pre-ram hints for
> >> constrained-memory SPL, then that topic can also be discussed. Please be
> >> clear what your expectations are, thanks!
> >>
> > As my knowledge, the bootph-pre-ram property is used by the filtering mechanism
> > (via fdtgrep) of U-Boot's Device Tree to retain necessary nodes in the SPL phase.
> > You can check final result spl/u-boot-spl.dtb.
> > 
> 
> -E
> 

-- 
Yixun Lan (dlan)

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
