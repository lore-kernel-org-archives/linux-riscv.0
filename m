Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF10C606A33A
	for <linux-riscv@archiver.kernel.org>; Wed, 23 Dec 2026 02:35:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Dv/AMN9O;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=pigmoral.tech header.i=@pigmoral.tech header.a=rsa-sha256 header.s=zmail header.b=Q4ubbC8T
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:To:From:Subject:
	Cc:Message-Id:Date:Mime-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=iCf6r5HPDMS2FvhGTKRdBMg0H0SDqliS4d50vIXVHPQ=; b=Dv/AMN9OHz7A/xIaOLZJXfcpU1
	6d9+/im4EHR22PL/SCRXvPpBnBiiBNjIKuFNadQ2EAZyF6X1aVNQj8IXGksYuSLA9gyREIzrE+b0Z
	V8WkTkjS4Y6QkfTmSY+5VuoM7rnhN6mQ4pGrxa6yCfcSURxDtKVdYsfinucxr5Smu1hXzAayxGKVo
	bzw+kFBQHlSRi+bpgcqmaZD8bapwGcErH5+XQh6rNUI1TJxUnydhKsYuvDys/sYMfDgJGyyutXF9L
	IO643BNNIeTbogtB0SMKuON5kgW7I/NuoAE/uElilLgY++snESvIL3+wo0AxVjAWhbYFVwgaCy903
	CMR+avoA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgCCQ-0000000Bylh-1ok2;
	Wed, 23 Dec 2026 02:35:30 +0000
Received: from sender5-op-o15.zoho.com ([165.173.182.15])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgCCM-0000000Byj1-1JKp
	for linux-riscv@lists.infradead.org;
	Wed, 23 Dec 2026 02:35:29 +0000
ARC-Seal: i=1; a=rsa-sha256; t=1797993192; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=nDpjNT/q6mMpD9xYYxRrznZqbxxH4SwwvMyJxD4RClHOfydUA74x66Tj/ZTA2QyWcjQobGEMK6GCFP6TgUqCTyR73cOUGMe2yRKetzZLtJwHgaO79tM/Wvgfv5dkrwpop4qjp+De+dn6AQ4GPDe+sbXzqY7pr0Nwh3a1VWHTpFQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797993192; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=JCKeIxm4aUDG3GfPZa50DOiqP1BnBrgL0bsaHjVj/lI=; 
	b=YGUq1L6HJJGUQH0IWcnqrjCOfA3ot6Nj97NJAhFBkNJ9+RZb1KAJZ3KsxMPsmZAAUBYKH9kxzw8ZuW3f9WrlTtUXUroyibMDrwv8GVcWwGVareBI+2XH9zNhC5XLUMp7d+sxooCXzTDkgeup74LHsd85x2URgQyxHNMDEiyBWyE=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=pigmoral.tech;
	spf=pass  smtp.mailfrom=junhui.liu@pigmoral.tech;
	dmarc=pass header.from=<junhui.liu@pigmoral.tech>
DKIM-Signature: a=rsa-sha256; b=Q4ubbC8T5ukiYRy04flXV3YfLO3DUXPyh3CG8QsKE/UfbL70vgXyIVO3KdZEtqusAp7HvdpcNKLRN5AYDht6/tk1GRyFv7/okeQRKCeD2gKMYh6MDbgZ+/26/6fYjiWqwZqLZuosg9O3oqT5CiMw4DhZm256h3dR8+An3lh3j60=; c=relaxed/relaxed; s=zmail; d=pigmoral.tech; v=1; bh=JCKeIxm4aUDG3GfPZa50DOiqP1BnBrgL0bsaHjVj/lI=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797993191721190.48500355777583;
	Tue, 22 Dec 2026 18:33:11 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Date: Wed, 23 Dec 2026 10:33:03 +0800
Message-Id: <DNRRE1NGZFE4.2KE5S2C1CI753@pigmoral.tech>
Cc: "Junhui Liu" <junhui.liu@pigmoral.tech>, "Guodong Xu"
 <guodong.xu@oss.qualcomm.com>, "Yixun Lan" <dlan@kernel.org>, "Rob Herring"
 <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>, "Conor
 Dooley" <conor+dt@kernel.org>, "Paul Walmsley" <pjw@kernel.org>, "Palmer
 Dabbelt" <palmer@dabbelt.com>, "Albert Ou" <aou@eecs.berkeley.edu>, "Troy
 Mitchell" <troy.mitchell@linux.spacemit.com>, "Alexandre Ghiti"
 <alex@ghiti.fr>, "Anup Patel" <anup@brainfault.org>, "Inochi Amaoto"
 <inochiama@gmail.com>, <devicetree@vger.kernel.org>,
 <linux-riscv@lists.infradead.org>, <spacemit@lists.linux.dev>,
 <linux-kernel@vger.kernel.org>, "Guodong Xu" <guodong.xu@linux.dev>
Subject: Re: [PATCH v2] riscv: dts: spacemit: k3: Mark the ACLINT SSWI and
 MSWI nodes as reserved
From: "Junhui Liu" <junhui.liu@pigmoral.tech>
To: "Han Gao" <rabenda.cn@gmail.com>
X-Mailer: aerc 0.22.0
References: <20261222100347.4022361-1-rabenda.cn@gmail.com>
 <20261222100907.4023978-1-rabenda.cn@gmail.com>
In-Reply-To: <20261222100907.4023978-1-rabenda.cn@gmail.com>
X-ZohoMailClient: External
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_183526_743635_174A7D30 
X-CRM114-Status: GOOD (  30.45  )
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Han,

On Tue Dec 22, 2026 at 6:09 PM CST, Han Gao wrote:
> On Tue, 22 Dec 2026 18:03:53 +0800 Han Gao <rabenda.cn@gmail.com> wrote:
>
>> Hi, Junhui
>> 
>> On Tue, 22 Dec 2026 16:51:46 +0800 "Junhui Liu" <junhui.liu@pigmoral.tech> wrote:
>> 
>> > Hi Han,
>> > 
>> > On Mon Dec 21, 2026 at 11:08 PM CST, Han Gao wrote:
>> > > On Sun, 20 Dec 2026 07:22:16 -0500 Guodong Xu <guodong.xu@oss.qualcomm.com> wrote:
>> > >
>> > >> The K3 has two IPI devices in each of S-mode and M-mode: the IMSIC, and
>> > >> the ACLINT SSWI or MSWI [1].
>> > >> 
>> > >> In S-mode the kernel uses the one whose node comes first in k3.dtsi.
>> > >> Today that is the IMSIC, and with the SSWI driver built in
>> > >> (CONFIG_ACLINT_SSWI=y) the SSWI probe fails on each boot:
>> > >> 
>> > >> [    0.000000] riscv-imsic: interrupt-controller@e0400000: providing IPIs using interrupt 1
>> > >> [    0.000000] irq_aclint_sswi: unable to create muxed IPIs
>> > >> [    0.000000] OF: of_irq_init: Failed to init /soc/interrupt-controller@f181c000 ((____ptrval____)), parent (____ptrval____)
>> > >> 
>> > >> With the two nodes swapped the IMSIC fails to initialize instead, and
>> > >> the devices behind it get no interrupt.
>> > >> 
>> > >> The IMSIC is the IPI device of the ratified AIA specification; the
>> > >> ACLINT SSWI specification was never ratified [2].
>> > >> 
>> > >> In M-mode the firmware uses the IMSIC: U-Boot sets the mimsic and
>> > >> maplic nodes to "okay" for OpenSBI [3], and with both the IMSIC and the
>> > >> MSWI enabled OpenSBI reports [4]:
>> > >> 
>> > >>   Platform IPI Device         : aia-imsic
>> > >> 
>> > >> Mark the SSWI and MSWI nodes as reserved, so that the IMSIC is the IPI
>> > >> device in both modes. The MTIMER node is not changed.
>> > >
>> > > Out of curiosity, why can't OpenSBI handle this dynamically via FDT fixup by
>> > > marking it as reserved?
>> > 
>> > I've not checked the OpenSBI code yet, but even if OpenSBI does this, users
>> > may provide a separate FDT for the kernel rather than reuse the one passed
>> > by OpenSBI. And U-Boot may not apply the same fixup to the kernel's FDT.
>> 
>> When this DT is passed to OpenSBI, what action should OpenSBI take?
>> Should it simply ignore the "reserved" ?

Yes, the current OpenSBI code simply skips it. OpenSBI only probes a
node if status is missing or set to "okay" or "ok". And I checked the
code, there is currently no fixup logic for ACLINT IPI devices.

>
> My point is that OpenSBI should be the one to decide this, as whether it is
> accessible to S-mode can only be determined by OpenSBI at runtime.

On K3, the IPI functionality provided by MSWI and SSWI is duplicated by
the IMSIC. And as Guodong mentioned [1], when IMSICs are present, AIA
uses the IMSIC for IPIs and makes the traditional software interrupt
mechanism optional for compatibility. So I personally think it is okay
to simply mark MSWI and SSWI as reserved.

[1] https://lore.kernel.org/linux-riscv/dae3d6cf369264b2aff9defe3089cb0b.guodong.xu@oss.qualcomm.com/

Best regards,
Junhui Liu

>
>> 
>> Thanks,
>> Han
>> 
>> > 
>> > Best regards,
>> > Junhui Liu
>> > 
>> > >
>> > >> 
>> > >> Suggested-by: Yixun Lan <dlan@kernel.org>
>> > >> Link: https://lore.kernel.org/r/20260918-k3-aclint-v3-6-cf4fd4050e14@pigmoral.tech [1]
>> > >> Link: https://lore.kernel.org/r/CAAhSdy3Rmhhv5uzOzCT_B3EzQiXgV1FejZQbc5sLpwwFOXd5cg@mail.gmail.com [2]
>> > >> Link: https://patch.msgid.link/20261116102653.36927-2-e@freeshell.de [3]
>> > >> Link: https://lore.kernel.org/r/DNIWWR161JUA.3ERM361S3S0A8@pigmoral.tech [4]
>> > >> Signed-off-by: Guodong Xu <guodong.xu@oss.qualcomm.com>
>> > >> ---
>> > >> Anup gave the same advice on Inochi's RFC for a priority among the IPI
>> > >> devices [5]: for IMSIC based IPIs, disable the ACLINT SSWI node.
>> > >> 
>> > >> The MSWI part is not tested on my boards: they run the vendor firmware,
>> > >> which has its own device tree. It relies on Junhui's test [4].
>> > >> 
>> > >> [5] https://lore.kernel.org/r/CAAhSdy3LxD2-yuvRfbuRxyZdYLQe74PjDi5yDqLpLMdFFq2-KA@mail.gmail.com
>> > >> ---
>> > >> Changes in v2:
>> > >> - Drop the RFC tag.
>> > >> - Use status = "reserved" and add a comment (Yixun).
>> > >> - Mark aclint_mswi as reserved too (Yixun, Junhui).
>> > >> - Commit message: updated to state that the node order decides which
>> > >>   device provides the IPIs. In v1 I mentioned an access fault with
>> > >>   irqchip.riscv_imsic_noipi, but it came from the vendor firmware and
>> > >>   is gone since v4.0.7 (Junhui).
>> > >> - Link to v1: https://patch.msgid.link/20261204-k3-dts-sswi-disable-v1-1-a852d915128f@oss.qualcomm.com
>> > >> ---
>> > >>  arch/riscv/boot/dts/spacemit/k3.dtsi | 4 ++++
>> > >>  1 file changed, 4 insertions(+)
>> > >> 
>> > >> diff --git a/arch/riscv/boot/dts/spacemit/k3.dtsi b/arch/riscv/boot/dts/spacemit/k3.dtsi
>> > >> index e89d2cc5ca8cc..93e10c15a6cba 100644
>> > >> --- a/arch/riscv/boot/dts/spacemit/k3.dtsi
>> > >> +++ b/arch/riscv/boot/dts/spacemit/k3.dtsi
>> > >> @@ -1474,6 +1474,8 @@ aclint_mswi: interrupt-controller@f1810000 {
>> > >>  					      <&cpu2_intc 3>, <&cpu3_intc 3>,
>> > >>  					      <&cpu4_intc 3>, <&cpu5_intc 3>,
>> > >>  					      <&cpu6_intc 3>, <&cpu7_intc 3>;
>> > >> +			/* Not used: the M-mode IMSIC provides the IPIs */
>> > >> +			status = "reserved";
>> > >>  		};
>> > >>  
>> > >>  		aclint_mtimer: timer@f1814000 {
>> > >> @@ -1495,6 +1497,8 @@ aclint_sswi: interrupt-controller@f181c000 {
>> > >>  					      <&cpu2_intc 1>, <&cpu3_intc 1>,
>> > >>  					      <&cpu4_intc 1>, <&cpu5_intc 1>,
>> > >>  					      <&cpu6_intc 1>, <&cpu7_intc 1>;
>> > >> +			/* Not used: the IMSIC provides the IPIs */
>> > >> +			status = "reserved";
>> > >>  		};
>> > >>  	};
>> > >>  };
>> > >> 
>> > >> ---
>> > >> base-commit: 9606889b9da76bfb92eb711088e0b26902b72bdf
>> > >> change-id: 20261204-k3-dts-sswi-disable-ee9df877e306
>> > >> 
>> > >> Best regards,
>> > >> --  
>> > >> Guodong Xu <guodong.xu@oss.qualcomm.com>
>> > >> 
>> > >> 
>> > >> _______________________________________________
>> > >> linux-riscv mailing list
>> > >> linux-riscv@lists.infradead.org
>> > >> http://lists.infradead.org/mailman/listinfo/linux-riscv
>> > >> 
>> > >
>> > > Sent using hkml (https://github.com/sjp38/hackermail)
>> > 
>> > 
>> > _______________________________________________
>> > linux-riscv mailing list
>> > linux-riscv@lists.infradead.org
>> > http://lists.infradead.org/mailman/listinfo/linux-riscv
>> > 
>> 
>> Sent using hkml (https://github.com/sjp38/hackermail)
>> 
>
> Sent using hkml (https://github.com/sjp38/hackermail)


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
