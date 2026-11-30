Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCE28606A682
	for <linux-riscv@archiver.kernel.org>; Mon, 30 Nov 2026 06:32:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Qm7EXEOh;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dQ38EN7R
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=XyfgoSuNgkd5GwuIGxQ6sHs9r64ruhmGh4RnP/EII0M=; b=Qm7EXEOhP3+n8Lm3PP691qvlcy
	Hwg5Q6phtliSTRNCQskm1AngioqvF1/vo6C2Mo62p0gs+JC/lxYAHA4byG6hoDZJqHp3LeSgFy5VY
	958I7sG0haDiKNVWB7C8iqqY0POB1HnxpZ5Q9bohCVotBf6Rzt3rHpuZYgeb2lmkQknNADH+HqzfO
	ijvaPDdkDsXUfOOVbv7CcnSLxdqhNIer4ZNyd/AvzVP1AyvDNKvRrwNrLDQVOCHbLGpKfQ71P5beg
	6fLDVVqb237NBpbU++D2pJ23xatl9tGPR92ScrOUdXvnEHvbI6hAunMqqqw7rKHW87W60RYt8wfY+
	nhv5wtvw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXuwA-00000003Qm4-3TWm;
	Mon, 30 Nov 2026 06:32:30 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXuw6-00000003Qla-0J4Z
	for linux-riscv@lists.infradead.org;
	Mon, 30 Nov 2026 06:32:29 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 294C361CE2;
	Mon, 30 Nov 2026 06:32:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 76C631F0089A;
	Mon, 30 Nov 2026 06:32:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796020344;
	bh=CMOi3+yDqwCxMGnd8tUNvL33tw8a4zmXdgfGA3Az+ZM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=dQ38EN7R3h2jhFyYR2d619FAvJyxjUqJ7Pi4QoGOiYLRkTi0UL3GxciSGmfQ+evta
	 plk0US05JGk3hzZHUCT7PkyyL5sr3x8DxZxqjp3k9YAWtnfw2lhb6qZ6PSi9H+mHRo
	 Awv/xWXjF6xcPVUB9XskR7rgUWznvIh/E3CbcOgIu/oThqKAg3BXoiBDt05wodBM3M
	 2yHomKQCrVYwgXHph6WPuNYR8lCtmNnEDHfsT/m+491FaRrvTLuGALXl0Fv5UWR4Lt
	 romjNAVJULRZmmZdyX88shTtjFdQqWnSqB5RZfDnPuvwhYRQYyTP4c9mwV4gwcFFiK
	 5ooZwDroj51JQ==
Date: Sun, 29 Nov 2026 22:32:23 -0800
From: Drew Fustini <fustini@kernel.org>
To: Joel Stanley <joel@jms.id.au>
Cc: Paul Walmsley <pjw@kernel.org>, Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Anup Patel <anup@brainfault.org>,
	Nicholas Piggin <npiggin@gmail.com>,
	Michael Ellerman <mpe@kernel.org>,
	Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>,
	linux-riscv@lists.infradead.org, devicetree@vger.kernel.org
Subject: Re: [PATCH v4 0/6] riscv: dts: tenstorrent: Add Atlantis platform
Message-ID: <aw0Yd6ZI10_Xwt53@x1gen8>
References: <20261127061432.17306-1-joel@jms.id.au>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261127061432.17306-1-joel@jms.id.au>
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 27, 2026 at 04:44:20PM +1030, Joel Stanley wrote:
> Add initial support for the Tenstorrent Atlantis platform, based on the
> Atlantis SoC featuring 8x RVA23-compliant Tenstorrent Ascalon-XG cores.
> 
> The series adds a bare bones device tree with the CPU, interrupt
> controllers and a UART.
> 
> Patches 1 to 5 add compatibles or extensions to existing bindings.
> 
> This version drops the aclint mtimer binding patch, which will be posted
> as a standalone series along with converting the relevant boards. The
> Atlantis device tree omits that node for now.
> 
> The series has been boot tested on QEMU and internal development
> platforms.
> 
> v3:
> https://lore.kernel.org/linux-riscv/20261109051050.105623-1-joel@jms.id.au/
> 
> Changes since v3:
>  - Drop mtimer binding document, will be posted independently
>  - Remove mtimer node from dtsi until binding is finalised
>  - Reorder properties to pass strict style checking
>  - Use the correct value for the timebase property
>  - Add cpus label to cpus node
> 
> Changes since v2:
>  - Fixes to prcm_rcpu and aplic dt nodes
>  - Drop uart1 clock override. UART now depends on a working PRCM driver
>  - Drop bootargs console=ttyS0 in favour of stdout-path
>  - Justify aclint mtimer bindings
> 
> Changes since v1:
>  - Rework mtimer bindings, fix reg property, update compatible and use
>    priv spec as reference
>  - Drop Drew's sob from bindings patches I wrote
>  - Add Drew's co-developed-by to dts patch
>  - Correct aplic num-sources
> 
> 
> Drew Fustini (1):
>   dt-bindings: riscv: add Smrnmi extension description
> 
> Joel Stanley (5):
>   dt-bindings: aplic: Add Tenstorrent Atlantis compatible
>   dt-bindings: imsics: Add Tenstorrent Atlantis compatible
>   dt-bindings: riscv: cpus: Add Tenstorrent Ascalon
>   dt-bindings: riscv: Add Tenstorrent Atlantis platform
>   riscv: dts: tenstorrent: Add Atlantis platform
> 
>  .../interrupt-controller/riscv,aplic.yaml     |   1 +
>  .../interrupt-controller/riscv,imsics.yaml    |   1 +
>  .../devicetree/bindings/riscv/cpus.yaml       |   5 +
>  .../devicetree/bindings/riscv/extensions.yaml |   6 +
>  .../bindings/riscv/tenstorrent.yaml           |   4 +
>  arch/riscv/boot/dts/tenstorrent/Makefile      |   1 +
>  .../boot/dts/tenstorrent/atlantis-evb.dts     |  29 ++
>  .../boot/dts/tenstorrent/atlantis-soc.dtsi    | 467 ++++++++++++++++++
>  8 files changed, 514 insertions(+)
>  create mode 100644 arch/riscv/boot/dts/tenstorrent/atlantis-evb.dts
>  create mode 100644 arch/riscv/boot/dts/tenstorrent/atlantis-soc.dtsi
> 
> 
> base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
> -- 
> 2.47.3

I have applied the series to tenstorrent-dt-for-next:

  [1/6] dt-bindings: aplic: Add Tenstorrent Atlantis compatible
        https://git.kernel.org/tenstorrent/c/6ae0877463b9
  [2/6] dt-bindings: imsics: Add Tenstorrent Atlantis compatible
        https://git.kernel.org/tenstorrent/c/ddda07bb444d
  [3/6] dt-bindings: riscv: cpus: Add Tenstorrent Ascalon
        https://git.kernel.org/tenstorrent/c/ad5afa11a6bb
  [4/6] dt-bindings: riscv: add Smrnmi extension description
        https://git.kernel.org/tenstorrent/c/981f71313589
  [5/6] dt-bindings: riscv: Add Tenstorrent Atlantis platform
        https://git.kernel.org/tenstorrent/c/0b33e00aef78
  [6/6] riscv: dts: tenstorrent: Add Atlantis platform
        https://git.kernel.org/tenstorrent/c/77d9e5c06412

Thanks,
Drew

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
