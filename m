Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85491606A322
	for <linux-riscv@archiver.kernel.org>; Fri,  4 Dec 2026 12:39:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qmTy1gjZ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nxV73cAE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/AT4NqNUobA+6l9Eq+UYdJ4eziv/CLVjQr9j9SUD6pk=; b=qmTy1gjZ850KTYkdqOs4K6OqO9
	Fl1sFxvscz03EVwvNPEwJimvsmB2c2act1KrnpGmiYIMTMS3QkUZH3ApKq8DW9edgfqFz8h3AeU42
	WdoVhGK5tH15ijRYOoLCMxfG6wHfaRYiPgrhD375lzerLrzEo+NtU9pUyHK6QwaFLc0HUXaRRg7Zy
	yodRD2Xn3NJtO6Qi1FjbyFbfmxolhaqh/2QCaKP7TMf4hwLOl3NAtY32GuNfLfr1qo50WB2hrr4RL
	hTnx44VeEdENpb7S7ETjLnBoLfVd3jf1NYJBhU1EBDsujU0dOpHob3vxSwH68Kgdk3d6ebTZUyox2
	4+lXbsHw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZSZG-00000000JGy-2YuP;
	Fri, 04 Dec 2026 12:39:14 +0000
Received: from mail-pg1-x52f.google.com ([2607:f8b0:4864:20::52f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZSZ1-00000000JBS-3pve
	for linux-riscv@lists.infradead.org;
	Fri, 04 Dec 2026 12:39:05 +0000
Received: by mail-pg1-x52f.google.com with SMTP id 41be03b00d2f7-cd61cef87f1so520165a12.0
        for <linux-riscv@lists.infradead.org>; Fri, 04 Dec 2026 04:38:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796387938; x=1796992738; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KYMFnnYqi7QdTiD9BQcDYSe+jh+1yfPApAhtxyK/fTQ=;
        b=nxV73cAE1Tm0T5ML1Gum7+Gd3UmVkXoVds9Ds76P/SsUrTtDKl94VjejQfyGUKtbef
         h5Nqv5L/pbJUgPbidG6qidgnAK31C5syt6EJvJ2uFoFv0mhvKiqZLhFe3t83pq9J4V4+
         mb287ceDRwm49lnwgH3+e/Bhl6oFcZCgVJshXKzbOgegRYGjF9k3+Z3DRbYm5LrZjEMz
         X2jtNaYuNpi47eyNyYlqELVyWny4WNk+YQdDodgDM+O3g4I0nzb3tIEDX9LeOJrJBS2P
         YtW73JwOpJ6KCIrBTB21ZuZDRBW8HEkFgCz/DUwC6Sh7LA+ZIJrc1nT1zPKsWQJ+tZWe
         4B4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796387938; x=1796992738;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KYMFnnYqi7QdTiD9BQcDYSe+jh+1yfPApAhtxyK/fTQ=;
        b=XAZFmu9YpoVwNDrXAUONysEwxPw9u1odpnUPRdaeIhdsf1stJW69+QHTIBtlR6Hqnf
         H3oUKg9sGn2/tCXfrmYLzgzpM3IkKZi0fQSkHLL/zvdyGerCFY4icCMQ4jCaYCijvnWC
         89/es3Zi/trWXdo+y+hNdk/0BTZULPiosCj6lq8CUbQlAUM/gDRjY/RfnmvWOtuRf+7o
         SAJ/ojPDwvx+hcnTDQDLOsz/M9Xonef5+S7PuD+ibdeyM1nf4PpzNvEb89lJVlrmpTYV
         adeow+E+ruQxVSrKW71G1F8zs32Mo8ivjq046n6yf8T7yVqgJmFEOm36KJQ5bJDvyUCA
         lKtw==
X-Forwarded-Encrypted: i=1; AL+hErGkIdq5CaNp0xoIPn5Iq3rY7E5L3iqt7a6OEJviGw1yjlqDNbi4o1AFFSCkKhNHjoP3Vd2ag3n+4b0KKA==@lists.infradead.org
X-Gm-Message-State: AB4q+uEJqxEQF2eIWwotNJGc9TjBVsF9sEIHKTXOx+D8voIRDuwQ1Ev8
	zlHwMCjXWDvFuS9Omr9WH2x6ndBYCo6qLpX4YXFEvfD+UAudzjcSrH+t
X-Gm-Gg: AZFdTZfmhs4kQC/cu3iMSqEvwfnyF6E1gZcZdRk3VgsJkj8OiofMC9ZoaxlW95feNSg
	gLUFCY8ese7CSGQ3C3tu4hqVnixpEGkf5nTDblhBVnTm2LEtxkp5dAmOU1As3/JVTIVSS4behP2
	jO2KQ73/P0Wyr0Mwz2rJWQ8eZCqeg/ytgRcvzkryjVZlPCj/f5wkk/owd0DKJ8asVmg7DvEeMkU
	dteLrzkaGlLIfypS6bFBjNSK92Kr/1uSNJEKebxyVeTchb/NAk4InjrBeCTXD8F8dGEI9fhOc5U
	9cb/S2HtWQ0fKXNM0HFWjNaWgurAaPHyVvyNiT1ocFkGUUwvbAt100z6uUSaAlyxG6+rqtYUkc0
	vI7Z4dQeOwVptP9RGKeRMk+VWNgHGbx4ppwSv4T6NIJAchJ2NG4Q8H/j+wP+kxlGGOLw4WqJiQb
	eKuc0lhHAVuNLtJTxIsTeBxvL5PtHdDKApMBVrzx+DD1Q2Iv7Xih3mn+HxM1UjGNsJ5vQXlfNin
	h/q2pPod8c9YN2LIXPVOOtZEYGJL8lDAKEiz3m4QmA4QbG7o6bXG6gDDDsWwq8LZ+tLSDVT55qj
	o0/QEso38L1O4805VE/itcgm
X-Received: by 2002:a17:90b:2749:b0:3b4:c66d:262e with SMTP id 98e67ed59e1d1-3b5e06723a4mr1343302a91.64.1796387938510;
        Fri, 04 Dec 2026 04:38:58 -0800 (PST)
Received: from duge-G3-3500 ([138.199.21.246])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d9893asm9183919a91.16.2026.12.04.04.38.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 04:38:58 -0800 (PST)
Date: Fri, 4 Dec 2026 20:38:29 +0800
From: Jiayu Du <duge1256@gmail.com>
To: Iker Pedrosa <ipedrosa@redhat.com>
Cc: srini@kernel.org, robh@kernel.org, krzk+dt@kernel.org, 
	conor+dt@kernel.org, dlan@kernel.org, troy.mitchell@linux.spacemit.com, me@ziyao.cc, 
	aurelien@aurel32.net, pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, 
	alex@ghiti.fr, p.zabel@pengutronix.de, devicetree@vger.kernel.org, 
	linux-riscv@lists.infradead.org, spacemit@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 0/3] Add read-only SpacemiT K3 eFuse support
Message-ID: <5mpfpf72pgxpouinr2y77npdkudok3tdpdwtrsnq73fdi4hlg2@j5esbwqralqb>
References: <20261129144250.3212056-1-duge1256@gmail.com>
 <619edf4b-b708-4f11-b5e9-03668e3a0c54@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <619edf4b-b708-4f11-b5e9-03668e3a0c54@redhat.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_043900_375461_1B7453CE 
X-CRM114-Status: GOOD (  20.48  )
X-Spam-Score: 1.5 (+)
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Iker,

On Fri, Dec 04, 2026 at 12:57:02PM +0100, Iker Pedrosa wrote:
> Hi Jiayu,
> 
> On 11/29/26 15:42, Jiayu Du wrote:
> > Tested on a SpacemiT K3 COM260 Kit. Both banks returned the same data
> > across repeated reads and five unbind/rebind cycles. Reads from the other
> > banks returned zeros. With the separate K3 thermal series applied, all
> > seven temperature channels resumed reporting after each rebind.
> 
> I'm working on SpacemiT K3 enablement on the K3 Pico-ITX and looking into
> the SoC thermal sensor support. Your cover letter mentions testing
> against "the separate K3 thermal series". I checked the archive, but didn't
> find it, so I wanted to ask if it is going to be posted upstream soon?
> 
> If there is a public branch or an earlier posting I missed, I'd be happy
> to test it on the K3 Pico-ITX alongside this series and provide a
> Tested-by. Otherwise, if nobody is actively upstreaming the K3 tsensor
> driver yet, I'd like to pick it up and coordinate so we don't duplicate
> work.

Thanks for offering to test this on the Pico-ITX!

I'm working on K3 thermal support, but haven't posted the
series yet. I've tested all seven temperature channels and
unbind/rebind on a COM260 Kit.

The downstream driver is at [1]. I've asked SpacemiT about the CFG
bits 25/26 sequence at [2] and am waiting for their reply.

In the meantime, I'd be happy to send the current patches as an RFC,
with that open question noted, so you can test them alongside the
eFuse series. It would be great to work on this together.

[1] https://github.com/spacemit-com/linux-6.18/blob/k3-br-v1.0.y/drivers/thermal/k3-thermal.c
[2] https://github.com/spacemit-com/linux-6.18/blob/k3-br-v1.0.y/drivers/thermal/k3-thermal.c#L242-L251

Best regards,
Jiayu Du

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
