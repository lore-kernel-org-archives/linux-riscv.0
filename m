Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AB28606A31A
	for <linux-riscv@archiver.kernel.org>; Tue, 22 Dec 2026 10:09:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FwNFeiZ+;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OpDj0WXW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=jYICB91588UYmPVLZ6fwclWuxSkpVRaetvkhlFBcvTs=; b=FwNFeiZ+tvUeJt3JxowFTIaiEC
	D18vuYexoghkOscwoiJuhLPX8Z+KNFjHdoOqTVjEcmVJBZXSHHmrlJ90lUf36fUOGH9B0ozIYjZAH
	YqxRomo5B5/ZVODpx1wdpo5Zl3yxWjqQdpqKqXoQsUyUXCScOvlQgWB3cbbzOc2mCxhr/roC80AGF
	iJMyo5xHgQHtoLjwjgLpRSwVZKztZOMcjrCTmsF/MAboMYougF2bOV6PEbKjcm3ThgUeVzJiK0oSw
	PRYMB3C84jQJ/R4LHDWKI+dsYhLzA7MsSmB8WSWiKnXM24o8ajY92hbc7sl6i1xPnnx+5NRJgW2n2
	kHDvySTg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfwo1-0000000AM6m-0o4G;
	Tue, 22 Dec 2026 10:09:17 +0000
Received: from mail-pf1-x42d.google.com ([2607:f8b0:4864:20::42d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfwny-0000000AM66-361a
	for linux-riscv@lists.infradead.org;
	Tue, 22 Dec 2026 10:09:16 +0000
Received: by mail-pf1-x42d.google.com with SMTP id d2e1a72fcca58-8f22638ba4dso442156b3a.2
        for <linux-riscv@lists.infradead.org>; Tue, 22 Dec 2026 02:09:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797934154; x=1798538954; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rdZI3xYzL02E4KSeqskT0C8iDUJafHtv8BC6IW7adsE=;
        b=OpDj0WXW8AIxpH1xGKGUNzD04PiqP0aIbrUmnw4t7b7LsSYPkIMX8RN+SnJdMl7FkU
         B5SVQDajoQl2PJHXfhchx0lFKnEh/utELIKQ8i+Cd8FrMafiTPSx3w1uA36LBRUY8Nd7
         ZYG7L/OoO9uh/yM6bTzrMJ47ppqSm5bgJx0eQsuBBKvorgcM24lLt5cQHLbtlxvebKcj
         Z4tjCcTltVBw27ysw53R3bwmGuhw2Q38LOKLJc6MP9DuuNymIS1PNCnZv4T9RWb/gCqr
         +JedTeX3ra4Vqx8PPooutHuFSG/0YxlZM/rChKWQWDGzdWYvAmwkI8qnJkipjIv1u4Nt
         0AqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797934154; x=1798538954;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rdZI3xYzL02E4KSeqskT0C8iDUJafHtv8BC6IW7adsE=;
        b=X3uvI9r5zgWfjE22QASIT3EiTsTEJ0X26I4DUnU/fkTmAn3MFDUZ2PuLH/375FYQHJ
         cldlEIspq/OgUiMCxMsr5FGo5cu7l8+2zObrmVVRDhtYyqgWDIJA9spdV/RBgj3sWbKb
         va1pPt5yZPHS60YnjDD1nc4iwVkLkL1VRoW5Rkalzk2LtDN8kctPC9FAqtCmrQp+U2Gd
         7DbYolW/8IkTOIgsNV3Yr3nVV2z/9f9ltJBh96QiY3Xt/V1PH6+jjNtQ+qNJgNz64z46
         pC6OJgVdnXNEh5+hNUulbLH0vgHtnQK91IRk6u1TQVv1mnyociyPGEkv69rHvsBMZTDc
         NF0g==
X-Forwarded-Encrypted: i=1; AL+hErE9yc+5s8kp9bGu/tmR6RX78fCz9JRCw9LIEyFOtBMXS0DX23BgiRecgSaIUYLvtPPM/qoUuG0W3f4hMA==@lists.infradead.org
X-Gm-Message-State: AB4q+uGWr/hKGdxMJD14s4fKIVXZUVYOd4Kob+ZkXkPsEAq1iDbmevlt
	Nd23cZ+xOA/WKMeX3p6Yyne3Z0OKfwnsGogv1U+3PKbqMg1FIQi1Ip9E
X-Gm-Gg: AZFdTZdXuRF9NpInMDWF51yLbT35ZRCRrmARSs1Jte3WznL8WuiX1I/NdVf1SeXIRKc
	tTbhHfzd5/fT5JGWI+9Nf9ey9bi4WumHUHofWA2RFYFAFYcolxfJDWg1RUmv3ClfUm7J34Zgczg
	bXgQCmZw4QmuUp9JmlR7TSJAuQJeD0jDiREDxjlBWQWX2IZeZ0uLeXv2Tuy19ZVJic7lSJTTV2s
	onw8hET5IyqICL9pZWIkl17AI06coM6Hb5OVFs0jZ9Ru1bB92TAjj+df30qMD3S2AuKZXsPWBcx
	/w30Pa+FcdM9FVbzNMiqEfENDpLXjjHPseaVlZV6U7M2xaytbhi8FdewiAXJJswmypAzaXPurS2
	ghSfVicy8nptpdNXaFTIovfHXJuLxnEtn5jvW/rCi1YqDfsHOKvM46z2retBbWo1/CdSBLalUTw
	8v2tt8By7Og9S6PpYI9/7nqRbpyGPrGX8AwQJ/FxDRmUwnegJEaOGUAp/c48PM1Mcz2JlTPJIdL
	OGODam/7Cd8t4GW9Eb7n26yyux60ICnuH+xp5ijMqsoTzaOH4zmSplu/KonbmO35wOaKGsZw5X/
	1gmDBWKRbJ850kIAQvOfsrx3hDuqRietJmafVZGvbzamTHbAx4eZHJnarj47/jJ4YfjT96zQLU8
	Sx34=
X-Received: by 2002:a05:6a00:4654:b0:8d8:35fe:f54 with SMTP id d2e1a72fcca58-8f274d7997cmr1607705b3a.32.1797934153320;
        Tue, 22 Dec 2026 02:09:13 -0800 (PST)
Received: from localhost ([2.27.148.108])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626801bsm7951244b3a.31.2026.12.22.02.09.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 02:09:12 -0800 (PST)
From: Han Gao <rabenda.cn@gmail.com>
To: Han Gao <rabenda.cn@gmail.com>
Cc: "Junhui Liu" <junhui.liu@pigmoral.tech>,
	"Guodong Xu" <guodong.xu@oss.qualcomm.com>,
	"Yixun Lan" <dlan@kernel.org>,
	"Rob Herring" <robh@kernel.org>,
	"Krzysztof Kozlowski" <krzk+dt@kernel.org>,
	"Conor Dooley" <conor+dt@kernel.org>,
	"Paul Walmsley" <pjw@kernel.org>,
	"Palmer Dabbelt" <palmer@dabbelt.com>,
	"Albert Ou" <aou@eecs.berkeley.edu>,
	"Troy Mitchell" <troy.mitchell@linux.spacemit.com>,
	"Alexandre Ghiti" <alex@ghiti.fr>,
	"Anup Patel" <anup@brainfault.org>,
	"Inochi Amaoto" <inochiama@gmail.com>,
	devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	spacemit@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	"Guodong Xu" <guodong.xu@linux.dev>
Subject: Re: [PATCH v2] riscv: dts: spacemit: k3: Mark the ACLINT SSWI and MSWI nodes as reserved
Date: Tue, 22 Dec 2026 18:09:05 +0800
Message-ID: <20261222100907.4023978-1-rabenda.cn@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261222100347.4022361-1-rabenda.cn@gmail.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_020915_021385_64DB0009 
X-CRM114-Status: GOOD (  36.50  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 22 Dec 2026 18:03:53 +0800 Han Gao <rabenda.cn@gmail.com> wrote:

> Hi, Junhui
> 
> On Tue, 22 Dec 2026 16:51:46 +0800 "Junhui Liu" <junhui.liu@pigmoral.tech> wrote:
> 
> > Hi Han,
> > 
> > On Mon Dec 21, 2026 at 11:08 PM CST, Han Gao wrote:
> > > On Sun, 20 Dec 2026 07:22:16 -0500 Guodong Xu <guodong.xu@oss.qualcomm.com> wrote:
> > >
> > >> The K3 has two IPI devices in each of S-mode and M-mode: the IMSIC, and
> > >> the ACLINT SSWI or MSWI [1].
> > >> 
> > >> In S-mode the kernel uses the one whose node comes first in k3.dtsi.
> > >> Today that is the IMSIC, and with the SSWI driver built in
> > >> (CONFIG_ACLINT_SSWI=y) the SSWI probe fails on each boot:
> > >> 
> > >> [    0.000000] riscv-imsic: interrupt-controller@e0400000: providing IPIs using interrupt 1
> > >> [    0.000000] irq_aclint_sswi: unable to create muxed IPIs
> > >> [    0.000000] OF: of_irq_init: Failed to init /soc/interrupt-controller@f181c000 ((____ptrval____)), parent (____ptrval____)
> > >> 
> > >> With the two nodes swapped the IMSIC fails to initialize instead, and
> > >> the devices behind it get no interrupt.
> > >> 
> > >> The IMSIC is the IPI device of the ratified AIA specification; the
> > >> ACLINT SSWI specification was never ratified [2].
> > >> 
> > >> In M-mode the firmware uses the IMSIC: U-Boot sets the mimsic and
> > >> maplic nodes to "okay" for OpenSBI [3], and with both the IMSIC and the
> > >> MSWI enabled OpenSBI reports [4]:
> > >> 
> > >>   Platform IPI Device         : aia-imsic
> > >> 
> > >> Mark the SSWI and MSWI nodes as reserved, so that the IMSIC is the IPI
> > >> device in both modes. The MTIMER node is not changed.
> > >
> > > Out of curiosity, why can't OpenSBI handle this dynamically via FDT fixup by
> > > marking it as reserved?
> > 
> > I've not checked the OpenSBI code yet, but even if OpenSBI does this, users
> > may provide a separate FDT for the kernel rather than reuse the one passed
> > by OpenSBI. And U-Boot may not apply the same fixup to the kernel's FDT.
> 
> When this DT is passed to OpenSBI, what action should OpenSBI take?
> Should it simply ignore the "reserved" ?

My point is that OpenSBI should be the one to decide this, as whether it is
accessible to S-mode can only be determined by OpenSBI at runtime.

> 
> Thanks,
> Han
> 
> > 
> > Best regards,
> > Junhui Liu
> > 
> > >
> > >> 
> > >> Suggested-by: Yixun Lan <dlan@kernel.org>
> > >> Link: https://lore.kernel.org/r/20260918-k3-aclint-v3-6-cf4fd4050e14@pigmoral.tech [1]
> > >> Link: https://lore.kernel.org/r/CAAhSdy3Rmhhv5uzOzCT_B3EzQiXgV1FejZQbc5sLpwwFOXd5cg@mail.gmail.com [2]
> > >> Link: https://patch.msgid.link/20261116102653.36927-2-e@freeshell.de [3]
> > >> Link: https://lore.kernel.org/r/DNIWWR161JUA.3ERM361S3S0A8@pigmoral.tech [4]
> > >> Signed-off-by: Guodong Xu <guodong.xu@oss.qualcomm.com>
> > >> ---
> > >> Anup gave the same advice on Inochi's RFC for a priority among the IPI
> > >> devices [5]: for IMSIC based IPIs, disable the ACLINT SSWI node.
> > >> 
> > >> The MSWI part is not tested on my boards: they run the vendor firmware,
> > >> which has its own device tree. It relies on Junhui's test [4].
> > >> 
> > >> [5] https://lore.kernel.org/r/CAAhSdy3LxD2-yuvRfbuRxyZdYLQe74PjDi5yDqLpLMdFFq2-KA@mail.gmail.com
> > >> ---
> > >> Changes in v2:
> > >> - Drop the RFC tag.
> > >> - Use status = "reserved" and add a comment (Yixun).
> > >> - Mark aclint_mswi as reserved too (Yixun, Junhui).
> > >> - Commit message: updated to state that the node order decides which
> > >>   device provides the IPIs. In v1 I mentioned an access fault with
> > >>   irqchip.riscv_imsic_noipi, but it came from the vendor firmware and
> > >>   is gone since v4.0.7 (Junhui).
> > >> - Link to v1: https://patch.msgid.link/20261204-k3-dts-sswi-disable-v1-1-a852d915128f@oss.qualcomm.com
> > >> ---
> > >>  arch/riscv/boot/dts/spacemit/k3.dtsi | 4 ++++
> > >>  1 file changed, 4 insertions(+)
> > >> 
> > >> diff --git a/arch/riscv/boot/dts/spacemit/k3.dtsi b/arch/riscv/boot/dts/spacemit/k3.dtsi
> > >> index e89d2cc5ca8cc..93e10c15a6cba 100644
> > >> --- a/arch/riscv/boot/dts/spacemit/k3.dtsi
> > >> +++ b/arch/riscv/boot/dts/spacemit/k3.dtsi
> > >> @@ -1474,6 +1474,8 @@ aclint_mswi: interrupt-controller@f1810000 {
> > >>  					      <&cpu2_intc 3>, <&cpu3_intc 3>,
> > >>  					      <&cpu4_intc 3>, <&cpu5_intc 3>,
> > >>  					      <&cpu6_intc 3>, <&cpu7_intc 3>;
> > >> +			/* Not used: the M-mode IMSIC provides the IPIs */
> > >> +			status = "reserved";
> > >>  		};
> > >>  
> > >>  		aclint_mtimer: timer@f1814000 {
> > >> @@ -1495,6 +1497,8 @@ aclint_sswi: interrupt-controller@f181c000 {
> > >>  					      <&cpu2_intc 1>, <&cpu3_intc 1>,
> > >>  					      <&cpu4_intc 1>, <&cpu5_intc 1>,
> > >>  					      <&cpu6_intc 1>, <&cpu7_intc 1>;
> > >> +			/* Not used: the IMSIC provides the IPIs */
> > >> +			status = "reserved";
> > >>  		};
> > >>  	};
> > >>  };
> > >> 
> > >> ---
> > >> base-commit: 9606889b9da76bfb92eb711088e0b26902b72bdf
> > >> change-id: 20261204-k3-dts-sswi-disable-ee9df877e306
> > >> 
> > >> Best regards,
> > >> --  
> > >> Guodong Xu <guodong.xu@oss.qualcomm.com>
> > >> 
> > >> 
> > >> _______________________________________________
> > >> linux-riscv mailing list
> > >> linux-riscv@lists.infradead.org
> > >> http://lists.infradead.org/mailman/listinfo/linux-riscv
> > >> 
> > >
> > > Sent using hkml (https://github.com/sjp38/hackermail)
> > 
> > 
> > _______________________________________________
> > linux-riscv mailing list
> > linux-riscv@lists.infradead.org
> > http://lists.infradead.org/mailman/listinfo/linux-riscv
> > 
> 
> Sent using hkml (https://github.com/sjp38/hackermail)
> 

Sent using hkml (https://github.com/sjp38/hackermail)

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
