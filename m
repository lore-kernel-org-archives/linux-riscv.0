Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62E3D606A31A
	for <linux-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 10:53:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dFlYES6y;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GRbtY42f
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=0u5l69xwBXXRgRytBK+kNy0LdVp0xTayIcpr5ck4F1c=; b=dFlYES6yyYp4NaIFxHtvHvWJCy
	Z8jFsSKzhZUT1GRj+CXMtrF56efIXdycy0d0ArQP676t91a+BvjHp+TYKNOaqNieDe43ULPemzUAs
	1nvX9oTWBcIaZQ9XSTDtozq4TH2C5Gur41R4C0LXkzxHrMolTXAxHQ0J4XvKwI1WBauVi3XoywiSz
	f2HFiG2E/T1yuV05vDYFP0057ZFjXgRYbiBJK1RdNJlS3Gz30jOspk3nTcIrvkqZuOb9ecst5x6Uq
	LgMrTragiZ+Uf2+syXFjrFzfhpVsUTRJXeHCmxHRWsM6JYPRRBKyZ2X3D3NMW9AL6rsOMbIKBzAcw
	bjqpSxNQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYLUX-00000007So2-1DCg;
	Tue, 01 Dec 2026 10:53:45 +0000
Received: from mail-pg1-x536.google.com ([2607:f8b0:4864:20::536])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYLUT-00000007Sn8-2d4Q
	for linux-riscv@lists.infradead.org;
	Tue, 01 Dec 2026 10:53:43 +0000
Received: by mail-pg1-x536.google.com with SMTP id 41be03b00d2f7-cde5a7d7849so5027808a12.0
        for <linux-riscv@lists.infradead.org>; Tue, 01 Dec 2026 02:53:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796122420; cv=none;
        d=google.com; s=arc-20260327;
        b=FQObuzPLwCJvGqlFnLYhoXNko1ElLwRcDOpKLZDtfpEDzIyM6sNOoMi99jN5ybo978
         /vTnhp8I56ykPXNyMkU1BdlZXq91FbgOXhftnYO9ykuIB7jJ5/sf6ccMBV1aTBKqS5rR
         L1vT3nJu1088oNlSOkPxUYrYS/vUb++taiizZnP9Ybdz54lLYF+tK27iks8VmwCFOULf
         W0djyiiVyTh+WII4j832QpE3n5KPm9liF4tbSk9YT8xWzUlvQ/URZojXpyyP/iAoOxDp
         iiH+dao5XRIE5XvEOwWSnY8JGxTbdU+/dLIXa89olkUhqlBoInz+2BnuakovuaWukFhg
         olVA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=1X/q0uc3uMJsf7Up5Qo8uro7M44Us0N/Lk8MdAiTeug=;
        fh=w6rh8RTKI+QKSsqddjGEdLED0iwf4xtdfQllMy5YKwA=;
        b=MTD4zbJs2plDMncz5ErHTWEyZIn1XkkwMlHFD3EwrVxuR+9BiDfT35UGvFNY5bLJQT
         3mgGU1n9jF7DVHBc2O9SQybyX+i/Mmfm5n/FKerLGQPbNwoor3YJYFmBwSROAmCyLLdp
         SSz6ZLMLF/DfHysG9nEGlKYr+/5zhN7R4fZfjKvQ/Y7KfdO0/ph0aFkAnx2F9MAlmTF2
         D/UV37wg9aqg9nZaA7tavTd6dYEPym3iMtK2Snp8b7iLKDDu7qSPnsEzIeEhO59FpncT
         E18vgBWCyFRE/FsV6HITqTRzkk8o9D5s2CDsvu6r45ed073MTbce4rHsO1BKB0Fr48cr
         UfzA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796122420; x=1796727220; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1X/q0uc3uMJsf7Up5Qo8uro7M44Us0N/Lk8MdAiTeug=;
        b=GRbtY42fgknLdGx9afz83x6QMPlxclmuS0cxjFeISfb7uftiQsSkRs22yTlqdI7AdE
         ipmqm4pnZ2uCSObEbBirNXoxyf6nZbFlp+xXsmaCDHpKLOe7SwtiEmokk0aQk6l6oOut
         7JLe+f9MY9yUUvc95wrLKY4+Bqqvq5D7naAm8CBcLZ0phdwaRN9RvOrvf9kUdfd212+Y
         Eefg0K2P+qSI58UcY/KoNjnqjtcdw0EUrWAJXA36hT4HPiXw85GCkl9wI5cyNQTOi2ki
         XXyMYdH2vck1TApS9Rs44Kni+jM2oxx6qrEVTxD+ZEL6FErRTNDzCdvzpalPlIDiP9WO
         ArxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796122420; x=1796727220;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1X/q0uc3uMJsf7Up5Qo8uro7M44Us0N/Lk8MdAiTeug=;
        b=w3Yd4DlRwUTOt1u95RXtMhCeadR2PhsGOdATZfcXih59dcdSs/u9ec5/0xFhw1WFC4
         U+EE4lGPBctOaojysPWhlvbsXGtUdNZ+72K7x1wYOD0C3IxQ5NvYqE+9k7hvynmpM372
         x8hRwQT7oHilF5HkuTSHds0RGMuzxfcEhYIWbGmdUjc4jHXfuS+WHntR1iJ9AZnprFlm
         m6SvKSBokXJc9eloV+U/P68htYOt8N0OaN9OCGOE9vzsGOlgano+FOkc/ksUXf1DfUFu
         AM+th1OgEm6ht0Q9E91utou5tFaJZFR9zOYJsx1zyqTfbPgDz8Z4WGQpUGLWy6U1UUpa
         mqUA==
X-Forwarded-Encrypted: i=1; AL+hErEGnkQPHboHI+DdWboAYY0wApKmv1UqYfDuUryfOCEdgTvZgh1MW7TYn8w7qnFzGCamUY4LC84p5C0mkw==@lists.infradead.org
X-Gm-Message-State: APuU4Z+o3hmH/dziMj7cpNYukvriZ3OG1IrfmgkOHMrExDm+GCggprFc
	8R+xPNlQKA9ExpJm3BaN6Syq4TlNyGsIqzPG+/Leg9zLl1TIdVaHn/yuK+H0pIWuNntZtJf2Rt3
	iANdAaj+CZ1MGuvoOORL560A71ZzQcVQ=
X-Gm-Gg: AZFdTZcc7sPh271bxbYtX55ZYOcoaNVlMrSY/HFgLRZ0GGqpNY7Vn/Uim4KMeEqZXpb
	23aOMzrRzVilrPQgF6eYnb1pooLTZYcoDK71mvV7lUFlpL9BNkfmCD/hDci1VbpzyUwyOzz4Eo3
	MpONKTXrwhhoCxwG2bLGp4DFZyu7ZDzYItlrlnI8FP3xZpSjkgoso2iBx4ya0i9ckCi4gsKLprX
	DFBgMDTSdOI91+SbyDg69do3hddSaqLllsWnKQgsNWDDwcplnP8AggaS3iF/07KWgKHf3sWmCSG
	b9cuId7s+LDOgSTq1+BY25A96yG6sNNIHHQs4vhNsjX3TjaykNe6O3HO/P3xHZbqDGk7yNk0ZxM
	Y62QZsJfRiQTQn/0NivT42hr5wNoYP4mg8gteXA==
X-Received: by 2002:a17:90b:3d50:b0:3b4:d312:8fb4 with SMTP id
 98e67ed59e1d1-3b4d31292ebmr26119059a91.43.1796122420493; Tue, 01 Dec 2026
 02:53:40 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261105103125.2727341-1-chunyan.zhang@linux.spacemit.com> <DN70HEN4EFL9.RHMQ0H4T77RG@pigmoral.tech>
In-Reply-To: <DN70HEN4EFL9.RHMQ0H4T77RG@pigmoral.tech>
From: Chunyan Zhang <zhang.lyra@gmail.com>
Date: Tue, 1 Dec 2026 18:53:03 +0800
X-Gm-Features: Aa3M54oKVnFexD_SO-JyNStb9teBHLPXmTkIoUtTyUytHWqkreh3SaqMP6C4ASU
Message-ID: <CAAfSe-uyETDTxp4zyLWbLHAiRhtmz=AR_N3bOPhY_aqA8OYCwQ@mail.gmail.com>
Subject: Re: [PATCH V2] riscv: dts: spacemit: k3: add USB3 port A (DRD) nodes
To: Junhui Liu <junhui.liu@pigmoral.tech>
Cc: Yixun Lan <dlan@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, spacemit@lists.linux.dev, devicetree@vger.kernel.org, 
	linux-riscv@lists.infradead.org, 
	Troy Mitchell <troy.mitchell@linux.spacemit.com>, linux-kernel@vger.kernel.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_025341_665820_DE745E56 
X-CRM114-Status: GOOD (  19.40  )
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
X-Spam-Status: No, score=-0.8 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Junhui,

On Sun, 29 Nov 2026 at 01:15, Junhui Liu <junhui.liu@pigmoral.tech> wrote:
>
> Hi Chunyan,
>
> Thanks for your work, but I found an issue when testing this patch...
>
> On Thu Nov 5, 2026 at 6:31 PM CST, Chunyan Zhang wrote:
> > Describe the DWC3 controller and its USB 2.0 PHY for USB3 port A
> > of the K3 SoC.
> >
> > Only the U2 lane is described: Port A's SuperSpeed PHY has no driver
> > yet, so the port runs at high-speed (maximum-speed = "high-speed").
> >
> > On the K3 Pico-ITX, Port A is a Type-C connector behind a FUSB301 CC
> > controller, which is not described yet. Nothing configures the
> > FUSB301, so the port relies on its power-on CC mode. Enable Port A
> > with dr_mode = "peripheral"; it is device-only until the CC
> > controller is described.
>
> In my testing, this patch alone does not make the USB gadget work unless
> I manually run the following command after the kernel has booted:
>
>   devmem2 0xcad30040 w 0xA4080401
>
> 0xCAD30040 is a register in Port A's USB3 PHY. It seems that even when
> using only USB2, the USB3 PHY registers still need to be configured,
> so USB3 PHY driver support appears to be needed first for the gadget
> to work properly.

I re-ran it from a clean environment and confirm your finding: with
the DT change alone the
gadget does not enumerate, and writing 0xcad30040 bit[10] by hand makes it work.
So the U2-only description is not self-sufficient, and my earlier test
result was misleading -- I was focused on adb usage. Sorry for the noise.

Please ignore this patch for now.

Thanks,
Chunyan

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
