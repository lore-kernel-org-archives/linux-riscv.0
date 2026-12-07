Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51F92606A31D
	for <linux-riscv@archiver.kernel.org>; Mon,  7 Dec 2026 07:23:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=q5LZfzsb;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M2aEKM3N
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=wELS/Ru23OzLceV7HwAK1HNl5jHsdP6UVp3sZA/VJiE=; b=q5LZfzsbYG++b4JrmNwVTgkmLA
	mQ5Vi4/zi8TM7qhdVCbmaltyMoBXJK5dw6+JzofSzHkI3DK4w2ZKTFkIpMbxyxqmXXxW4Qe/0fJxM
	JG9MqEscSawG9PuQLuYyXTt3jMj4ZAwI3yIXWHaZ/URiprmCWv9OooaqFweNs/YFr2TkKd1I4SRwa
	UspOcs0CfjTUqmEtEIMQ0R3vtxYrp0SlXbJ0HhkfH3HUgliBkhbIPoJbwGbx6vFftSCQKHqXeW/to
	6MhIitRYdTKZyS8x79MWW0txKl1lyKdqvqNdjN6MLrUETziQ2RK0strEJnkvwCa5HepIjpgDomI83
	4OumuuzA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaT43-00000004lvv-1kmv;
	Mon, 07 Dec 2026 07:23:11 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaT41-00000004lvd-3dyg
	for linux-riscv@lists.infradead.org;
	Mon, 07 Dec 2026 07:23:09 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id F353E6061A;
	Mon,  7 Dec 2026 07:23:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CC4EB1F00936;
	Mon,  7 Dec 2026 07:23:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796628188;
	bh=l7XSK7NJ5WupVnuAs+lb7ozold0yEFzemWukOzO9OQk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=M2aEKM3NSsUKvxXh5u293U3hI+/Kaksz5lXy+1C304fxE5l4s7kmJ0JsIPQCSu/Eq
	 54z3rZevLfkJYo4fLgO+aJ5TSwtUWaAniKMJm4JHFYqe9UpZjTy7yFGO1lrEyPecf/
	 8+kBJuygTwRmvkFJk8grOYkYDyFGU/nwjgrFkp9QQRaoPoaHV9+8PxCNZi0thZEpMY
	 dfzkPA70ano59uLF4LcKdvxLqpp8u9trxmiwyBmypTZxls+XLYeAyhJW0dEMVZKGlS
	 voVNLebJ6y2OEOoO27wTzGl0FpQsFFknCR9GkEQrIWrZ2PslUxyOlc0I8F195Oatmf
	 psh/jCX2GKwVg==
Date: Mon, 7 Dec 2026 07:23:05 +0000
From: Yixun Lan <dlan@kernel.org>
To: Guodong Xu <guodong.xu@oss.qualcomm.com>
Cc: Junhui Liu <junhui.liu@pigmoral.tech>, Anup Patel <anup@brainfault.org>,
	Troy Mitchell <troy.mitchell@linux.spacemit.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	devicetree@vger.kernel.org, linux-riscv@lists.infradead.org,
	spacemit@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH RFC] riscv: dts: spacemit: k3: Disable the ACLINT SSWI
 node
Message-ID: <20261207072305-GKD107080@kernel.org>
References: <20261204-k3-dts-sswi-disable-v1-1-a852d915128f@oss.qualcomm.com>
 <DNCX31CXPHLC.37WA7PGMYW1Q4@pigmoral.tech>
 <dae3d6cf369264b2aff9defe3089cb0b.guodong.xu@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <dae3d6cf369264b2aff9defe3089cb0b.guodong.xu@oss.qualcomm.com>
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

hi Guodong,

On 00:47 Sun 06 Dec     , Guodong Xu wrote:
> Hi Junhui,
> 
> On Sat, 05 Dec 2026 23:50:48 +0800, Junhui Liu wrote:
> > On Fri Dec 4, 2026 at 5:26 PM CST, Guodong Xu wrote:
> >> The K3 has two devices that can deliver IPIs for an S-mode kernel, the
> >> IMSIC and the ACLINT SSWI [1], and the kernel uses one of them. The
> >> IMSIC node comes first in the device tree, so the IMSIC registers first
> >> and provides the IPIs.
> >>
> >> With the SSWI driver built in (CONFIG_ACLINT_SSWI=y), the SSWI probe
> >> then fails on each boot. On a K3 Pico-ITX board:
> >>
> >> [    0.000000] riscv-imsic: interrupt-controller@e0400000: providing IPIs using interrupt 1
> >> [    0.000000] irq_aclint_sswi: interrupt-controller@f181c000: register 8 CPUs
> >> [    0.000000] irq_aclint_sswi: unable to create muxed IPIs
> >> [    0.000000] OF: of_irq_init: Failed to init /soc/interrupt-controller@f181c000 ((____ptrval____)), parent (____ptrval____)
> >
> > The initialization failure above seems to be due to both drivers trying to
> > register as the IPI provider. I don't think this justifies disabling SSWI.
> > If the error messages need addressing, that should be handled on the
> > driver side.
> 
> Thanks for the review, and for finding the firmware cause.
> 
> The error lines are only the symptom. The question is which device
> Linux should use for IPIs on K3.
> 
> The IMSIC wins only because its node comes first in k3.dtsi: both
> nodes have cpu0_intc as their first parent, and of_irq_init() then
> takes them in tree order. With the two nodes swapped (same properties,
> only the order changed), the SSWI registers first, the IMSIC fails to
> initialize, and GPIO, I2C and the UART get no interrupt on my CoM260.
> 
> ACLINT SSWI was never ratified, and the IMSIC is the IPI device that
> AIA defines, with IPI virtualization. On a SoC that has an IMSIC, I
> think Linux should use it, and the DT should say so rather than leave
> it to node order.
> 
I tend to agree that we should drop ACLINT in favor of IMSIC

> > [ ... ]
> >
> > I reproduced your issue with vendor firmware v4.0.6 (built on 2026-08-19).
> >
> > Looking at the vendor code, the ACLINT was also incorrectly described as a
> > CLINT in the firmware's device tree. This caused OpenSBI to mark the SSWI
> > register range as M-mode-only, preventing S-mode from accessing it.
> >
> > The vendor code removed this incorrect CLINT node on 2026-08-28. I tested
> > vendor firmware v4.0.7 (built on 2026-09-07), and SSWI worked correctly.
> >
> > Could you please retest with vendor firmware v4.0.7 or later?
> 
> With v4.0.8 and irqchip.riscv_imsic_noipi the SSWI provides the IPIs
> on my CoM260 and all 8 CPUs come up:
> 
>   irq_aclint_sswi: providing IPIs using ACLINT SSWI
>   smp: Brought up 1 node, 8 CPUs
> 
> > [ ... ]
> >
> >> @@ -1495,6 +1495,7 @@ aclint_sswi: interrupt-controller@f181c000 {
> >>  					      <&cpu2_intc 1>, <&cpu3_intc 1>,
> >>  					      <&cpu4_intc 1>, <&cpu5_intc 1>,
> >>  					      <&cpu6_intc 1>, <&cpu7_intc 1>;
> >> +			status = "disabled";
I'd suggest to set as "reserved" status which mean it should not be enabled,
and can you add a brief comment for it? To let people know why we are doing 
like this

This approach could also apply to aclint_mswi and aclint_mtimer, which are
not used.

> >>  		};
> >>  	};
> >>  };
> >
> > So, it seems this patch is not needed.
> 
> I still think it is needed, for the reason above. Relying on the order
> in which the nodes appear in the DT is not a good design.
> 
> Anup, Yixun: what do you think?
> 
I don't know if there is better way to handle this, but let's disable
it for now..

-- 
Yixun Lan (dlan)

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
