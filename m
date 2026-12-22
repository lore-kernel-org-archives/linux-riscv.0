Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDA9B606A31A
	for <linux-riscv@archiver.kernel.org>; Tue, 22 Dec 2026 10:04:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=K3wJ2uks;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=whtppb3p
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=CmCj9It4qgSiAQS1uaLUAJRXQVuAyOe5PHJ9ksLk/kA=; b=K3wJ2uksFBhdU5RiGM+FGnyY2s
	005NlyUoKlCaQVTYhQy1R8oEtWuIcOgYAOUVHgZZ54VwVZZ+b4E9Sur7BFpR6SKu6+8lKhiXEr8ST
	UfirGV/cgH7ZFgTZL3x9aU16wqNqFc0BsUnQ9PwRPuXYZ+4OV2P29Wms3c7nCkpDetI9hBSTTMMnz
	ituCl0gwu3KdmkJ92tue/W9SteriEMd3bx8HgRIQI/cgea1Qn8+lwFsJvsJI+mwiVnNob9xwtDJVU
	MuHqiRjRcapVL14NEbLO1D5ReghA/smelBJasQ0k6jXoKicFmLt4823TkX61vK9xtjj53J/OCl7F7
	es+x/MxA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfwis-0000000ALHJ-0w7P;
	Tue, 22 Dec 2026 10:03:58 +0000
Received: from mail-pf1-x42d.google.com ([2607:f8b0:4864:20::42d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfwio-0000000ALGk-0QYv
	for linux-riscv@lists.infradead.org;
	Tue, 22 Dec 2026 10:03:56 +0000
Received: by mail-pf1-x42d.google.com with SMTP id d2e1a72fcca58-8e23e2f6fb2so300083b3a.1
        for <linux-riscv@lists.infradead.org>; Tue, 22 Dec 2026 02:03:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797933833; x=1798538633; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Zl4lzEzjNPBG5r6z4qcWu3HMt1AtVDFCakLA0yoafVs=;
        b=whtppb3pk+lGB0dFmrvNC6i3R1Ho0GlRN1kCYkxKtNffcJdW10DDNBm+EoWA5YrPgd
         Mhpyf5kpDMOcQiEdjt/Gnu3nJyPXKHvuiFGNJgPqZTGAJea7VTRnx6LHZCrawHH16s8i
         iOaTrWpI2GgjVcNMJIroOLfhqU7tBnK4Xmve+KNDca9pLgoAeZ+3JgINhEG+ilytDxse
         M36+NStrJIcE2ebKkXnLo3+4tI+E2eU0HuFK+cp8CSCk4j7IwXQkPjeMAmXMkkQv80lJ
         Uq5h6eMll1UQNaLpLQBX/vpe3zqrUfxZIUcaviOy+5FVd5nsk9DOdKtrTopB5aS/LSgi
         FOjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797933833; x=1798538633;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Zl4lzEzjNPBG5r6z4qcWu3HMt1AtVDFCakLA0yoafVs=;
        b=aEF24RAEDGsuspmQIx/cmYarU3Izr7m/a3D26PPUny6iuAG4ERET2oJQH0H6wnraSJ
         V42Vbiqd3bEGu8+/ekCptfZ4e4khXHeVA90Nb3p0u4r07J7wcXeFl/CQOc67pR7ZxOxu
         zG1dQrvSBVBs1w07LQnTtcNOfqnf90TNXH+phjTxQOdbErvOHG5rp2T4mou1y2InPxVz
         8YGW6RmlbPgHRtbQ3iZshDhLClfiHZvCXdV5xvGp6hcMFY8V0RKEO9358e5z8M82njbr
         3CT/HgX2TOIvHQ8N67MjOAQy97fXfC8PsTxx8dF5rSTqwFJBajmVE/vcPUzKughq2dZf
         PScQ==
X-Forwarded-Encrypted: i=1; AL+hErE4TxklgwSEEVeO69TgMte7TcOjgBxCkD64ZfRVFdwPlx1R9Pw+UIlLJhRLLz2Sm5XVuafVxkv84MGL+Q==@lists.infradead.org
X-Gm-Message-State: AB4q+uFZgt4aPqagFgAUUWR2nvF4oYkC/jnv6nNOFWyHfZ8NvTLejlHe
	ww/HlAOjqFZbALDc88YeB8IpEzbOZfmcdv5HjOnkjEHcW/RDCChwJxNB
X-Gm-Gg: AZFdTZfKcq3kvv/S4z/9ATG51RyIfXAtjtooHv504iB80qnT9MsINumTh3ATBsAJekM
	J0uW6bzO3c7kmL7TcuWiWPqcPWGLR3Yk4bwxMDEO+I4nBi+7DuDOkqBwmUHUAr7J/K4mtPC9uxf
	0tcyDUbOTEjjo5s5lByIvVqKt/y9wHbZ5So9lC48auFzLlvR6BtRRLKd6kzqJcR/SHXNkdEzSgP
	ioERG8PKlgTZ51tOmwO8tPOPoE5I70wzPXgahM7UWqtprzdRwcWdjREgnM7MEm2UUjyflHRuzJX
	vjMWjcbEa7WZwYTOOVi9AwobzHNjjX9IveJsQM9ArnE5jyYsivcQVBehWhik71rFZVexl5J8o1D
	xf4ASCDhPiuYI7tpeeI99HBz7lI0W4cXJTRTSrqKLyWnIJyVFZXDROSbURIcQD4Zk+v0q/9aSsg
	/4Ids+TPHDE7TMLdVNOP3U0qwSpEjh2JoKfTp4firvOWKu4wiie/4FFAM1BBwakDe84Q1U2tivj
	IzCJgGm7NFR/a2rUNH4xvuugSF+PiChl1MGKXwD4jayfSU8frKy8drLEqvW93wJHKe/vBk/GESI
	hmOM+dAMOEnLM2pwdWCtvW9GB529XT5XRlEKCI9/Tl0H5hDC68LdTBvMAmFIMy/S+oghZaG+rp8
	lB5Y=
X-Received: by 2002:a05:6a00:4c12:b0:8dd:856:c8a5 with SMTP id d2e1a72fcca58-8f274dadf1emr1216721b3a.47.1797933832570;
        Tue, 22 Dec 2026 02:03:52 -0800 (PST)
Received: from localhost ([2.27.148.108])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623b276sm7907374b3a.20.2026.12.22.02.03.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 02:03:52 -0800 (PST)
From: Han Gao <rabenda.cn@gmail.com>
To: "Junhui Liu" <junhui.liu@pigmoral.tech>
Cc: Han Gao <rabenda.cn@gmail.com>,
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
Date: Tue, 22 Dec 2026 18:03:45 +0800
Message-ID: <20261222100347.4022361-1-rabenda.cn@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <DNR4TGXE1NZ7.WR72U65FO9I4@pigmoral.tech>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_020354_143214_51D3CDF8 
X-CRM114-Status: GOOD (  32.71  )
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

Hi, Junhui

On Tue, 22 Dec 2026 16:51:46 +0800 "Junhui Liu" <junhui.liu@pigmoral.tech> wrote:

> Hi Han,
> 
> On Mon Dec 21, 2026 at 11:08 PM CST, Han Gao wrote:
> > On Sun, 20 Dec 2026 07:22:16 -0500 Guodong Xu <guodong.xu@oss.qualcomm.com> wrote:
> >
> >> The K3 has two IPI devices in each of S-mode and M-mode: the IMSIC, and
> >> the ACLINT SSWI or MSWI [1].
> >> 
> >> In S-mode the kernel uses the one whose node comes first in k3.dtsi.
> >> Today that is the IMSIC, and with the SSWI driver built in
> >> (CONFIG_ACLINT_SSWI=y) the SSWI probe fails on each boot:
> >> 
> >> [    0.000000] riscv-imsic: interrupt-controller@e0400000: providing IPIs using interrupt 1
> >> [    0.000000] irq_aclint_sswi: unable to create muxed IPIs
> >> [    0.000000] OF: of_irq_init: Failed to init /soc/interrupt-controller@f181c000 ((____ptrval____)), parent (____ptrval____)
> >> 
> >> With the two nodes swapped the IMSIC fails to initialize instead, and
> >> the devices behind it get no interrupt.
> >> 
> >> The IMSIC is the IPI device of the ratified AIA specification; the
> >> ACLINT SSWI specification was never ratified [2].
> >> 
> >> In M-mode the firmware uses the IMSIC: U-Boot sets the mimsic and
> >> maplic nodes to "okay" for OpenSBI [3], and with both the IMSIC and the
> >> MSWI enabled OpenSBI reports [4]:
> >> 
> >>   Platform IPI Device         : aia-imsic
> >> 
> >> Mark the SSWI and MSWI nodes as reserved, so that the IMSIC is the IPI
> >> device in both modes. The MTIMER node is not changed.
> >
> > Out of curiosity, why can't OpenSBI handle this dynamically via FDT fixup by
> > marking it as reserved?
> 
> I've not checked the OpenSBI code yet, but even if OpenSBI does this, users
> may provide a separate FDT for the kernel rather than reuse the one passed
> by OpenSBI. And U-Boot may not apply the same fixup to the kernel's FDT.

When this DT is passed to OpenSBI, what action should OpenSBI take?
Should it simply ignore the "reserved" ?

Thanks,
Han

> 
> Best regards,
> Junhui Liu
> 
> >
> >> 
> >> Suggested-by: Yixun Lan <dlan@kernel.org>
> >> Link: https://lore.kernel.org/r/20260918-k3-aclint-v3-6-cf4fd4050e14@pigmoral.tech [1]
> >> Link: https://lore.kernel.org/r/CAAhSdy3Rmhhv5uzOzCT_B3EzQiXgV1FejZQbc5sLpwwFOXd5cg@mail.gmail.com [2]
> >> Link: https://patch.msgid.link/20261116102653.36927-2-e@freeshell.de [3]
> >> Link: https://lore.kernel.org/r/DNIWWR161JUA.3ERM361S3S0A8@pigmoral.tech [4]
> >> Signed-off-by: Guodong Xu <guodong.xu@oss.qualcomm.com>
> >> ---
> >> Anup gave the same advice on Inochi's RFC for a priority among the IPI
> >> devices [5]: for IMSIC based IPIs, disable the ACLINT SSWI node.
> >> 
> >> The MSWI part is not tested on my boards: they run the vendor firmware,
> >> which has its own device tree. It relies on Junhui's test [4].
> >> 
> >> [5] https://lore.kernel.org/r/CAAhSdy3LxD2-yuvRfbuRxyZdYLQe74PjDi5yDqLpLMdFFq2-KA@mail.gmail.com
> >> ---
> >> Changes in v2:
> >> - Drop the RFC tag.
> >> - Use status = "reserved" and add a comment (Yixun).
> >> - Mark aclint_mswi as reserved too (Yixun, Junhui).
> >> - Commit message: updated to state that the node order decides which
> >>   device provides the IPIs. In v1 I mentioned an access fault with
> >>   irqchip.riscv_imsic_noipi, but it came from the vendor firmware and
> >>   is gone since v4.0.7 (Junhui).
> >> - Link to v1: https://patch.msgid.link/20261204-k3-dts-sswi-disable-v1-1-a852d915128f@oss.qualcomm.com
> >> ---
> >>  arch/riscv/boot/dts/spacemit/k3.dtsi | 4 ++++
> >>  1 file changed, 4 insertions(+)
> >> 
> >> diff --git a/arch/riscv/boot/dts/spacemit/k3.dtsi b/arch/riscv/boot/dts/spacemit/k3.dtsi
> >> index e89d2cc5ca8cc..93e10c15a6cba 100644
> >> --- a/arch/riscv/boot/dts/spacemit/k3.dtsi
> >> +++ b/arch/riscv/boot/dts/spacemit/k3.dtsi
> >> @@ -1474,6 +1474,8 @@ aclint_mswi: interrupt-controller@f1810000 {
> >>  					      <&cpu2_intc 3>, <&cpu3_intc 3>,
> >>  					      <&cpu4_intc 3>, <&cpu5_intc 3>,
> >>  					      <&cpu6_intc 3>, <&cpu7_intc 3>;
> >> +			/* Not used: the M-mode IMSIC provides the IPIs */
> >> +			status = "reserved";
> >>  		};
> >>  
> >>  		aclint_mtimer: timer@f1814000 {
> >> @@ -1495,6 +1497,8 @@ aclint_sswi: interrupt-controller@f181c000 {
> >>  					      <&cpu2_intc 1>, <&cpu3_intc 1>,
> >>  					      <&cpu4_intc 1>, <&cpu5_intc 1>,
> >>  					      <&cpu6_intc 1>, <&cpu7_intc 1>;
> >> +			/* Not used: the IMSIC provides the IPIs */
> >> +			status = "reserved";
> >>  		};
> >>  	};
> >>  };
> >> 
> >> ---
> >> base-commit: 9606889b9da76bfb92eb711088e0b26902b72bdf
> >> change-id: 20261204-k3-dts-sswi-disable-ee9df877e306
> >> 
> >> Best regards,
> >> --  
> >> Guodong Xu <guodong.xu@oss.qualcomm.com>
> >> 
> >> 
> >> _______________________________________________
> >> linux-riscv mailing list
> >> linux-riscv@lists.infradead.org
> >> http://lists.infradead.org/mailman/listinfo/linux-riscv
> >> 
> >
> > Sent using hkml (https://github.com/sjp38/hackermail)
> 
> 
> _______________________________________________
> linux-riscv mailing list
> linux-riscv@lists.infradead.org
> http://lists.infradead.org/mailman/listinfo/linux-riscv
> 

Sent using hkml (https://github.com/sjp38/hackermail)

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
