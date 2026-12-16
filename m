Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BE19606A31D
	for <linux-riscv@archiver.kernel.org>; Wed, 16 Dec 2026 17:07:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2f1jzk/B;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gnn9h/uG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=1jFhvqLF7P47Bgp8IhBl7Qz92lbPHxeEI6a0LMstPsE=; b=2f1jzk/B3ruu2G+JUe32K/Wmad
	NGJ8jiy/6FcuD20mQmeZbRuNjBDAeMaPUnB3aYScbFr1YABKxV6/On/r6WrZu+WhsL4OXSz1l8zWk
	XMWYIzFA7AGSyRU5VLMrFqsh3orcBP/xrWwpAy0yxWtHMtzvFHg85T1gHN8YlxyLhiiH305ND6mk0
	eetpO3x3PNzbeszLs8A5zhrsyxslhueQltyGlMO5227RsWwgMji4NjYSQKL0vjZ46USPhz2mchA1q
	LEEbDvUodUoYa0/nH+5KwZP8dWWRVXdb81UdPnmzmb4hi2xglkEi9EK5QGV6dQ0GQ+WKDRrEF4Pzw
	s81eDs4w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdsTd-0000000EZHM-343D;
	Wed, 16 Dec 2026 17:07:41 +0000
Received: from mail-dy1-x1335.google.com ([2607:f8b0:4864:20::1335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdsTb-0000000EZGH-271B
	for linux-riscv@lists.infradead.org;
	Wed, 16 Dec 2026 17:07:40 +0000
Received: by mail-dy1-x1335.google.com with SMTP id 5a478bee46e88-38a18d15c4cso3395814eec.1
        for <linux-riscv@lists.infradead.org>; Wed, 16 Dec 2026 09:07:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797440858; x=1798045658; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WpAZC5+gTj80EkuTgjhflnh99ll6lZXbbbvpaIHfBWU=;
        b=Gnn9h/uGWlWSnRCW6vvtST/369IQVUWmrQZGxM+6HZOu62HjgNlwrOM1udobLjOfHp
         wgHwpZSnKDP4/EEZpVVMlR5kLXQIrW/c5CLxq6HysYEGapEt4ivQFdlVjDW10t69yMAD
         es4XLwHL6C8uXVduquJVnsP73sWjAqe1Fxjlpn/XquD2S81bJV6o/qK5yp1Rad44ko5O
         r2oCO0OP7fcLZs0DcToxgj+ime9kV4Uwi09DWK27OEiJS7GAqWQ79FDRsZO0LCWZMGzm
         8YWMXn/cJT2LkSQKZseo/ojIQEXGNkvEctIMFS/dmg8ZJBfk2FcilI8s0o84LJczhSZ3
         +LTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797440858; x=1798045658;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WpAZC5+gTj80EkuTgjhflnh99ll6lZXbbbvpaIHfBWU=;
        b=WinkedpCryeZ2jlEZYewV+t1YWKsMVo6xh1fcwPp4EbmuZi5nXPrBIvX1admfmw6x6
         4Z3SAn3T5d7MmBPuicNrauWddyexYPYm/nKGplrKvg9JvM1b9/1BP/uG8hp8zSZxhBf3
         M21dCRX/TIZS7ql/aDQf6a1RyPJsxujK/abNrAl77o8BCie6j9CFZNz6XzNxHTX0TQIU
         mDDifwWOmRTCqdt2AENn1Ji9AuPFUU/PeSI/2QztqSnWLqUzrTpCy0LAzSK0PLXivwoP
         VNhPmGQaUeg58YO+nJW7gdxQUQMkaTvSdORnUqf43vWabV/0DSmMhmqkBrFEP9T7KSNQ
         1czQ==
X-Forwarded-Encrypted: i=1; AL+hErERqk8Po2GUy+/cAKrRT0kgHqkzRWahN6NLMBY18PxHBipcp1h8M269JK2pe2jjsTMGo9DAMTsAEJzCOg==@lists.infradead.org
X-Gm-Message-State: AB4q+uGKigO5AbUCCwy1LArJwdJxjJtxqJZzmui4RNHcloshCHOmyb8p
	09UQByPWOeo0VK2TUmB9PlR0P3BVTQ5Ab2flUu3byCfULKm1UBYNC5P8
X-Gm-Gg: AZFdTZei1Ps6bVgNY3Bhm/rCKU8pk7gTww/FcPadP6poSZFTv8IfGPKjPwyhesD8snE
	k1yR4ejVMcmZBsl1CAb8plv8Fp5yMBWpYSwYDP0keKwl+BOYsZG/PhNErtFIBTt8ukTDMFLL1KK
	Mshf2c83++F6qW9g7HSXBXSjyoYQntlp5osc0xhwY3xRjCnaeH7bqgs9ti44yjo44TcHUhiNw1D
	N7GKhYjWxuqmLLa3iQEOfcloCDobcfpknumwCwStmAWQRAPSTwjourbMgRd+oFp0sh4disacQur
	pz9c5jNJYe3Ka57SajCnUfg4b7lrNdUMqCgaw6qWqCxruOiRCRmGZ3VJitNVVup82f68TLX5Kio
	HcCZkI/3ZwE4f44m+oG8aXqYv/9ZRKRAGcWwHday/T/lbh2EzIjw/L/vxfrhQS4BZ+M31V8YXtY
	EGFSMuVKOx60m4+c+gbBqBaGsLYrl5W5XhnCt5hrp0LFqLv6g+tgRCr6KoU0ohFGG76eTIEJdv6
	JKhKfMLQjOhyZbwTCu5sMBh8cE7EeXNcM6suPXIldn6HXSwdCOwHj1u4OaY9pKq/Z6O4HFggK1Y
	4q1Suke41b8Q6yZyWsn9fOn3mxFp5FOah4NFu9zT99pKAqM=
X-Received: by 2002:a05:7300:4350:b0:387:465a:8e77 with SMTP id 5a478bee46e88-38a542d72b3mr4312811eec.16.1797440858389;
        Wed, 16 Dec 2026 09:07:38 -0800 (PST)
Received: from duge-G3-3500 ([138.199.21.229])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7f6csm14235554eec.10.2026.12.16.09.07.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:07:37 -0800 (PST)
Date: Thu, 17 Dec 2026 01:07:19 +0800
From: Jiayu Du <duge1256@gmail.com>
To: Iker Pedrosa <ipedrosa@redhat.com>
Subject: Re: [RFC PATCH 3/3] riscv: dts: spacemit: Describe K3 temperature
 monitoring
Message-ID: <47hrezcwfcucnqbpn5vkvqmqt4tuyqodrpiiwyxjmelv7qrmje@bmzw6uq3fr44>
References: <20261204142313.137015-1-duge1256@gmail.com>
 <20261204142313.137015-4-duge1256@gmail.com>
 <01e113f5-0746-4818-bd43-733d6f1486b5@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <01e113f5-0746-4818-bd43-733d6f1486b5@redhat.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_090739_545684_7017BBAB 
X-CRM114-Status: UNSURE (   9.91  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Cc: rafael@kernel.org, me@ziyao.cc, linux-riscv@lists.infradead.org, robh@kernel.org, alex@ghiti.fr, dlan@kernel.org, rui.zhang@intel.com, devicetree@vger.kernel.org, conor+dt@kernel.org, aou@eecs.berkeley.edu, srini@kernel.org, linux-pm@vger.kernel.org, aurelien@aurel32.net, daniel.lezcano@kernel.org, spacemit@lists.linux.dev, krzk+dt@kernel.org, linux-kernel@vger.kernel.org, shuwei.wu@mailbox.org, palmer@dabbelt.com, troy.mitchell@linux.spacemit.com, p.zabel@pengutronix.de, pjw@kernel.org, lukasz.luba@arm.com
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-1.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Iker,

On Sun, Dec 13, 2026 at 06:59:09PM +0100, Iker Pedrosa wrote:
> On 4/12/26 15:23, Jiayu Du wrote:
> > +		thermal: thermal@d4018000 {
> > +			compatible = "spacemit,k3-tsensor";
> > +			reg = <0x0 0xd4018000 0x0 0x100>;
> > +			interrupt-parent = <&saplic>;
> > +			interrupts = <61 IRQ_TYPE_LEVEL_HIGH>;
> > +			clocks = <&syscon_apbc CLK_APBC_TSEN>,
> > +				 <&syscon_apbc CLK_APBC_TSEN_BUS>;
> > +			clock-names = "core", "bus";
> 
> Cosmetic: the binding lists "interrupts" after the clocks, whereas the
> dtsi places it before them. Aligning the property order would make
> review easier.

Thanks for spotting this. I've moved "interrupts" before "clocks"
in the binding, including the required list and the example, to
match k3.dtsi.

Best regards,
Jiayu Du

> 
> -- 
> Best regards,
> Iker Pedrosa

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
