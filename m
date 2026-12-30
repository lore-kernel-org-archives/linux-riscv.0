Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50BD1606A31F
	for <linux-riscv@archiver.kernel.org>; Wed, 30 Dec 2026 07:01:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OO++eZcA;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=jcgj387J
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=3Ey35sRSeLdhiy5HTUS+7jOB0xIjSZJdurFnsTFa8Ds=; b=OO++eZcAPciTmmuBW9P/NdSEqW
	eFqtmFaUdmV7lc1+Iw7uh37uHBe/l2c6yrruLM8FQNQBBs1RH9Sqj7UmfIXgPkzuPohFBfisnF5vZ
	bHJGm7xWQf2kxH0oxkQFxiAVMAZNNQUCFyI6GDzLsb1ryCQaWmSo5Mhd2317RSQiTokD8hUYur+b1
	2E63gjm7Jo7+LauLZcC2JNBMp4RW3RcZbrnQbAcDgIliiH2t96KgHvQUaBP1gRDZ65hvx27i0Yoga
	qpTYpfG3sZmSrcq8q2JbSEWmsizCbx2DRLnTuLqCqhBosbp0thse/zy3vwKoO0Rlya0MJA1eR8uGy
	anpdHS8g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xingV-0000000586w-3xbY;
	Wed, 30 Dec 2026 07:01:19 +0000
Received: from mail-pj1-x1034.google.com ([2607:f8b0:4864:20::1034])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xingT-0000000586b-1NFm
	for linux-riscv@lists.infradead.org;
	Wed, 30 Dec 2026 07:01:18 +0000
Received: by mail-pj1-x1034.google.com with SMTP id 98e67ed59e1d1-3bca557f9adso946144a91.1
        for <linux-riscv@lists.infradead.org>; Tue, 29 Dec 2026 23:01:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1798614076; x=1799218876; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zPPSq6TztMTzmxCxn4eKTxy9Xs4t7QfMtbTWWTMOG5Y=;
        b=jcgj387Jmv+twKdLVqZp5TZKsQbVo0iM05xuKz5Ehbsr88k7gaTptG+xAPOaPoJ8My
         HBf6h7kxubl4hZPYa9XnX/0j4/59PWNJ2PW2g1AdyxkrVma39ea9EPta/Dk3++dOnKSQ
         xA5sgGBRP5vZrsu8ZIiVph0EM++IRurNg/EDJgUw9FNE5/69PHb5xEz36vnU0kutVPI3
         6NkMp+5aUzjyamp+jNM1HkEDv8lZU2GKEEBj7NJvvB2COaVB+MjDGxfqh1hTPmRJlBU5
         LW6OA95pKSt6GfMFcOt/2M0IaToeiglXbS/UqR0woRAHEAKbeAPPO3jAV92FrYCrgK4m
         PeTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798614076; x=1799218876;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zPPSq6TztMTzmxCxn4eKTxy9Xs4t7QfMtbTWWTMOG5Y=;
        b=EpY0pn1KtntTjPWD52XL6DJ8dH1T0WDxJ6vqgSVYebhL2UiYrqF75Pr+/K/m8JMT/K
         PTYDbfh6K/41c+z9Adg7q7wvGPP9COL074YhV3+jg7zLqtRJgR2knObFG6qIK5kf/2xF
         Ztp6P/5AUSGn0QLemuxkDc9n2fkpsqgWRSpYwKMaIKMiLg+PEh/rp3z2KZWNi5/vmcrq
         jKoDl+85ANVBw5sV0qnGZelDrO6C/LJKYexwctOoNUNQJJzQyCovAeSn+G2Jk3x6u54K
         bZvTV7ifbjHUdYGy/MMSNJPjBXcSnFRyZ83+6WxDJmH3TauSQ2ddnt1JeM2SzK5B+blV
         6ywQ==
X-Forwarded-Encrypted: i=1; AL+hErHQRqiKPFpM6bjKRQCgFuYjTAVuc0YCuuLwhXcHQYSiMQOj53bRkRy8JsJVPGtfp0NiC9xslXOjM4b3bw==@lists.infradead.org
X-Gm-Message-State: AB4q+uF922B6Kae1JONCokNC+up+3FmkskkotXBIKJ1UOy6xYaiz1z4z
	LnAvuf+/TH12YzVBVaIWMo6WLn72v4/76j4NC7Hohs5FNreeiSep1zFB7wfiY7357jo=
X-Gm-Gg: AZFdTZeZHcXz6fzic/LHU+aUIE8Fs9dSNszgrdLEWH03Sx+nsRjZbdNtYoGTtOslEEB
	zA7nw36qPJXHcWbBMDrvvnQmIMwHOIvzfuWfvpxLe9vMm5mDdRX102UWWPYDcNYhQYBElD/sLcx
	SCDFOYejZ2ICsE0A/erpvzJ9MEnrUP3yQtOKsxVPWvL2ZqeE4DTvBUOcVidUq49FWIZRT8H1NcW
	r3UMdKbTVpu5KrK4DoQZyucASCv3g8h2V2HhhbH3A+nfyc5iu1SEs2Pu+SZplxm4Tud9IPVzFRM
	cU9cv6xghhPS3QwFC0ocf/GGPmIbyfM3gS5rIxFaTzRmJv+eqgStu4IWKfgQdlnWs+ZJBodEE9W
	c5gU0cRknte0tv4XmR/r6thRJzfASNSo3oeU59DcOQzz5rJows3D/FJCfk6USiWwtmnxskX4fNW
	Lbpr/QqTDQAdGBCd3+c1ITyy+7G2Au83/PCo0S9bAYGLZAHb5FIVeEpiHEFesT7JFEbsVLlqzvr
	pRBzYYAzNsCml6P7/COLJOfxAwo3iN92XpE41QHnOXXOW5+g4grH45yBesjFt6qOJkp9r4IcVFS
	C7wv53HjWOcyNceqyU/zw4mUW3w7dA3zw1ueBHC+/0l+C3PCPmdWJIFedaSPIFsQ3O7jMg==
X-Received: by 2002:a17:90b:1b02:b0:3ac:a521:95e with SMTP id 98e67ed59e1d1-3bbbb7c3b32mr20871525a91.47.1798614076327;
        Tue, 29 Dec 2026 23:01:16 -0800 (PST)
Received: from plin-1878 ([136.226.240.189])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc453f585dsm25843384a91.7.2026.12.29.23.01.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 23:01:15 -0800 (PST)
Date: Wed, 30 Dec 2026 15:01:09 +0800
From: Yu-Chien Peter Lin <peter.lin@sifive.com>
To: Conor Dooley <conor@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org,
	robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
	pjw@kernel.org, samuel.holland@sifive.com, palmer@dabbelt.com,
	aou@eecs.berkeley.edu, alex@ghiti.fr, jim.shu@sifive.com,
	zong.li@sifive.com, greentime.hu@sifive.com,
	robin.randhawa@sifive.com, raymond.mao@riscstar.com,
	anup@brainfault.org
Subject: Re: [PATCH] dt-bindings: access-controllers: Add SiFive WorldGuard
 Checker
Message-ID: <azSsNbJNmT/1pWiF@plin-1878>
References: <20261209104031.190581-1-peter.lin@sifive.com>
 <20261221-inescapable-bipedal-boar-af7c92@quoll>
 <20261221-surreal-rewash-154b2d5272ba@spud>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261221-surreal-rewash-154b2d5272ba@spud>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_230117_398570_CD33EB64 
X-CRM114-Status: GOOD (  20.43  )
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Conor,

On Mon, Dec 21, 2026 at 07:12:43PM +0000, Conor Dooley wrote:
> On Mon, Dec 21, 2026 at 11:37:23AM +0100, Krzysztof Kozlowski wrote:
> > On Wed, Dec 09, 2026 at 06:40:31PM +0800, Yu-Chien Peter Lin wrote:
> > > Add binding for the SiFive wgChecker, a programmable access controller
> > > integrated in the interconnect fabric of RISC-V Worlds-capable SoCs.
> > > 
> > > At this initial stage, the binding is designed for M-mode firmware
> > > to configure wgChecker partitions during platform initialization.
> > > Linux typically runs as an untrusted World and does not require a
> > > wgChecker driver; instead, it operates within the constraints enforced
> > > by firmware-configured partitions.
> > > 
> > > wgChecker acts as an access-controllers provider, with consumers
> > > (protected devices) referencing it via the standard access-controllers
> > > phandle to declare their access requirements.
> > > 
> > > Link: https://github.com/riscvarchive/security/blob/main/papers/worldguard%20proposal.pdf
> > > Signed-off-by: Yu-Chien Peter Lin <peter.lin@sifive.com>
> > > ---
> > > Note: This patch is split from the RISC-V Worlds and SiFive WorldGuard DT
> > > bindings series v3 [1]. It is submitted separately so that the pending
> > > RV-Worlds ISA DT bindings do not block the review and integration of this
> > > SiFive wgChecker binding.
> > 
> > Also, you did not respond to existing feedback, so anyway dropping from
> > DT patchwork.
> 
> Some of my feedback from the original iteration about duplication of the
> reg property has not been implemented. Dunno if that's specifically what
> you're talking about, but figured it was worth calling out.

Thanks for calling that out. To your earlier feedback [1]:

1. sifive,wg-region is not a 1:1 copy of a consumer's reg. It covers
   sub-ranges (e.g., DRAM splits for static TEEs or APLIC root/child
   domains) as well as multiple adjacent MMIO peripherals. Following [1],
   it stays in 4-cell sifive,wg-region instead of partition reg.

2. Updating my earlier reply to [1]: wgChecker is meant to be programmed
   once at boot-time and locked until reset, so runtime reconfiguration
   via S-mode ecalls is not a goal. In v2, #access-controller-cells
   becomes 0 (consumers just reference <&wgc>), and #address-cells,
   #size-cells, and partition reg are replaced with named child nodes
   (^partition-[a-z0-9-]+$).

[1] https://lore.kernel.org/all/20260728-sash-reenter-a46eb414288d@spud/

Regards,
Peter Lin

> 
> Cheers,
> COnor.



_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
