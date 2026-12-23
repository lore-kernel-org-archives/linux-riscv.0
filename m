Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D2A9606A31A
	for <linux-riscv@archiver.kernel.org>; Wed, 23 Dec 2026 06:36:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=t1nG3QeO;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=anHtYNos
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=hhNs5Ub6mJvFgqz9AZ7iDDqARGllx5xjBhHCPcckOd8=; b=t1nG3QeOr8O9lruu5NBXvewchQ
	wKoxp2zgrWU+Jaig8cUNmFNu+L2o3R4BIOSb+ZhQ1URgp6lVL/DDDlFdlNhQ7rhsTcyXC/VFkubZt
	KEuFV6Valfb0At3m3xBKgz4mMpOc/4h9x0bCaV7jF3ULdU+TOyXzcgo2WQcp954Gb+tBZo1am+20b
	sF3RJ/qUt1bGHxHfCGX4ZndhS0C5WAnv8iXoOkOQTCFyK2+CBHU1pqbOin6e27rxzEH78Ebe2AYk3
	OPSg5RmMIeCfs96AH7yPxk1zwd3SFOOOtC8lUT5d9HxrDhiJyJCjrbZfp8R91YDMZQ5oM8LnuZmMN
	A75NYwPg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgFx3-0000000CbFb-3Ptz;
	Wed, 23 Dec 2026 06:35:53 +0000
Received: from mail-pl1-x62f.google.com ([2607:f8b0:4864:20::62f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgFx0-0000000CbEr-1rpY
	for linux-riscv@lists.infradead.org;
	Wed, 23 Dec 2026 06:35:52 +0000
Received: by mail-pl1-x62f.google.com with SMTP id d9443c01a7336-2f717c96531so10301405ad.3
        for <linux-riscv@lists.infradead.org>; Tue, 22 Dec 2026 22:35:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798007749; x=1798612549; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bxwtmg7heJ9/KEJbAxEpW5MVAGGJu0chaUe0oiFCNEI=;
        b=anHtYNoso9jdX68/g8wvpGtCIhFTGah/7iSbtk/6A1xR0axjLGC83dXZaT4HX/yzzc
         ECooxqX2t01ThkTV8XRm1ypeMlc7xG4TZKAMQq/4u/KCkZtNs42Ns74B7Vvtuxhs4kZT
         ky8kci7Zq0TjcCBw4TiynPatFRBo3mDsFUtdNeG884B9bOaxgjzte0KsXkT1rRcqx+AQ
         LQy4Zj19uP6q+kfD7pKpVKxwBgjbasEXN5LZ2yw6eXqhbLYewyc8RRBpHRQtaPvWUDh/
         Uv6lE9A7CcEdPmKwecPWoaUaDpcQkJwkjOJrMyw7E3QG89bOjPcFpz5b5vxZRgbfIVsg
         6xcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798007749; x=1798612549;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bxwtmg7heJ9/KEJbAxEpW5MVAGGJu0chaUe0oiFCNEI=;
        b=EAx68I/FT1riULzrd7K+mYy2/sDrhlv3s89Lgz62F3Jo5ZPF2KDOYEaZk0pzTjgpz5
         H6JHu7veMy3x9zIU1+9dGN1Tq42ONb8caRjdjLiNJgchJSV5PqQKJNJ/j7vKwynfu6M1
         W4Jf18qapabTh3NBFIcT+WJBeR4+WJb3HSjRuQln573viANAEnz3qrRQndCZa0ixMFFK
         EIaYXkHa9RJeETpW07nr64Sc4b6CtcUXOO6OSrU1eDeYhfyRVv2//ew0IgbqiatFiVjJ
         b/8JUvI0UArEnTtYKym+jEuKNCc8uHvaDTaxuoLeBeIoX+B9KMLfhLGu1S7rxefdZISQ
         XGeQ==
X-Forwarded-Encrypted: i=1; AL+hErE94UI+VpkSozQ3FJsFDY/dJiDKE8xF21ZP/Jw+VRcVEyAhtjGzYNSPLYTt0h4h6G4LupaSzheTIoZ2qQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uHwm+35gwYCfuImQyTG8vNIkLZOADFQGcILA29/kHh/UgThhKr+
	wdnw0LiA6HUlfzmX1VzgYVulP9rWeNQDWgjJpTHo3jyUNmKO6Si/hLqX
X-Gm-Gg: AZFdTZfyQB3D2/HorhBBMopPrHjF4B5Q7ePef2MaCz8cUmu38nXPoU9ThmPFaR0vGYE
	Lovwc5b6KSo0fWVBHts66O4rPNLvDYPdIlFMjy+OYzvvcb7hiCXthcPGj+UBMamTb2YGMe4tMJC
	jqY1gBtxEeg77ymEAwxNOjOY0a9gJR8tnHKk/7L9XkSFm0nkbYByyZQEdgvcCqmBzdQr2O3DpEj
	zv2n4zrIgdeImlZWlgel5XpxZ6G/KwdOOnG2wiz5janQUiC+WedYjrmjX5l4880KAIYroIIub5r
	mnYWOgczILHpySx89DJ/m9Y0lbSZ9ahx6+jza/dLpUTY9V2fFblJ5HzWAWyDqLfz/DLytsMSnVn
	2JRUF95L+f6c+RfZE0vIGVQRknIzN/suhhiVLBJoxZ0OGMdLmTLzcyGFevdsjwAqkrbv5SB/lsK
	UGBK0eyZo8oSbnVNq/uXQIjNt/KyAKBiPSXQLHHjIwlrrR+6BNFd/PgOjx81KVIN5lIYJJzyWEe
	bZQ4b94zXIUzDqcLmAMIPT+uXg5lxs7r0vSC2aYsoi1Ylp6GDM1f4NXSn8/ca4dq8JMisw4Ag6x
	wB+81jCpxP8T1ygMzalyDJZCuChPRJjQNxEaVxNvmzf1MQPZ
X-Received: by 2002:a17:90b:3b46:b0:3b4:f648:c41a with SMTP id 98e67ed59e1d1-3bbbb7e3741mr3760841a91.46.1798007748972;
        Tue, 22 Dec 2026 22:35:48 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6afb8aesm21573489a91.3.2026.12.22.22.35.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 22:35:48 -0800 (PST)
Date: Wed, 23 Dec 2026 14:35:19 +0800
From: Inochi Amaoto <inochiama@gmail.com>
To: Junhui Liu <junhui.liu@pigmoral.tech>, Han Gao <rabenda.cn@gmail.com>, 
	Guodong Xu <guodong.xu@oss.qualcomm.com>
Cc: Yixun Lan <dlan@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
	Albert Ou <aou@eecs.berkeley.edu>, Troy Mitchell <troy.mitchell@linux.spacemit.com>, 
	Alexandre Ghiti <alex@ghiti.fr>, Anup Patel <anup@brainfault.org>, 
	Inochi Amaoto <inochiama@gmail.com>, devicetree@vger.kernel.org, linux-riscv@lists.infradead.org, 
	spacemit@lists.linux.dev, linux-kernel@vger.kernel.org, Guodong Xu <guodong.xu@linux.dev>
Subject: Re: [PATCH v2] riscv: dts: spacemit: k3: Mark the ACLINT SSWI and
 MSWI nodes as reserved
Message-ID: <aytqZxf5k7F14546@inochi.infowork>
References: <20261222100347.4022361-1-rabenda.cn@gmail.com>
 <20261222100907.4023978-1-rabenda.cn@gmail.com>
 <DNRRE1NGZFE4.2KE5S2C1CI753@pigmoral.tech>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <DNRRE1NGZFE4.2KE5S2C1CI753@pigmoral.tech>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_223550_493837_B4373F70 
X-CRM114-Status: GOOD (  33.94  )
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
X-Spam-Status: No, score=-1.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 23, 2026 at 10:33:03AM +0800, Junhui Liu wrote:
> Hi Han,
> 
> On Tue Dec 22, 2026 at 6:09 PM CST, Han Gao wrote:
> > On Tue, 22 Dec 2026 18:03:53 +0800 Han Gao <rabenda.cn@gmail.com> wrote:
> >
> >> Hi, Junhui
> >> 
> >> On Tue, 22 Dec 2026 16:51:46 +0800 "Junhui Liu" <junhui.liu@pigmoral.tech> wrote:
> >> 
> >> > Hi Han,
> >> > 
> >> > On Mon Dec 21, 2026 at 11:08 PM CST, Han Gao wrote:
> >> > > On Sun, 20 Dec 2026 07:22:16 -0500 Guodong Xu <guodong.xu@oss.qualcomm.com> wrote:
> >> > >
> >> > >> The K3 has two IPI devices in each of S-mode and M-mode: the IMSIC, and
> >> > >> the ACLINT SSWI or MSWI [1].
> >> > >> 
> >> > >> In S-mode the kernel uses the one whose node comes first in k3.dtsi.
> >> > >> Today that is the IMSIC, and with the SSWI driver built in
> >> > >> (CONFIG_ACLINT_SSWI=y) the SSWI probe fails on each boot:
> >> > >> 
> >> > >> [    0.000000] riscv-imsic: interrupt-controller@e0400000: providing IPIs using interrupt 1
> >> > >> [    0.000000] irq_aclint_sswi: unable to create muxed IPIs
> >> > >> [    0.000000] OF: of_irq_init: Failed to init /soc/interrupt-controller@f181c000 ((____ptrval____)), parent (____ptrval____)
> >> > >> 
> >> > >> With the two nodes swapped the IMSIC fails to initialize instead, and
> >> > >> the devices behind it get no interrupt.
> >> > >> 
> >> > >> The IMSIC is the IPI device of the ratified AIA specification; the
> >> > >> ACLINT SSWI specification was never ratified [2].
> >> > >> 
> >> > >> In M-mode the firmware uses the IMSIC: U-Boot sets the mimsic and
> >> > >> maplic nodes to "okay" for OpenSBI [3], and with both the IMSIC and the
> >> > >> MSWI enabled OpenSBI reports [4]:
> >> > >> 
> >> > >>   Platform IPI Device         : aia-imsic
> >> > >> 
> >> > >> Mark the SSWI and MSWI nodes as reserved, so that the IMSIC is the IPI
> >> > >> device in both modes. The MTIMER node is not changed.
> >> > >
> >> > > Out of curiosity, why can't OpenSBI handle this dynamically via FDT fixup by
> >> > > marking it as reserved?
> >> > 
> >> > I've not checked the OpenSBI code yet, but even if OpenSBI does this, users
> >> > may provide a separate FDT for the kernel rather than reuse the one passed
> >> > by OpenSBI. And U-Boot may not apply the same fixup to the kernel's FDT.
> >> 
> >> When this DT is passed to OpenSBI, what action should OpenSBI take?
> >> Should it simply ignore the "reserved" ?
> 
> Yes, the current OpenSBI code simply skips it. OpenSBI only probes a
> node if status is missing or set to "okay" or "ok". And I checked the
> code, there is currently no fixup logic for ACLINT IPI devices.
> 
> >
> > My point is that OpenSBI should be the one to decide this, as whether it is
> > accessible to S-mode can only be determined by OpenSBI at runtime.
> 
> On K3, the IPI functionality provided by MSWI and SSWI is duplicated by
> the IMSIC. And as Guodong mentioned [1], when IMSICs are present, AIA
> uses the IMSIC for IPIs and makes the traditional software interrupt
> mechanism optional for compatibility. So I personally think it is okay
> to simply mark MSWI and SSWI as reserved.
> 
> [1] https://lore.kernel.org/linux-riscv/dae3d6cf369264b2aff9defe3089cb0b.guodong.xu@oss.qualcomm.com/
> 
> Best regards,
> Junhui Liu
> 

Hi,

I think there is a semantic problem. If I understand the case correctly,
it is better to mark the device as "disabled" instead of "reserved".
The status "reserved" means there is someone already occupied this 
device. In this case, I found no one does this behavior. Following the
"disabled" status is more accurate as the SSWI device is not available
when there is a IMSIC.

By the way, as we can not use SSWI with IMSIC, removing this node is
also a possible way. Just as Anup suggested.

Regards,
Inochi

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
