Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DADD606A320
	for <linux-riscv@archiver.kernel.org>; Wed, 16 Dec 2026 13:41:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EI9m7esS;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=WySJwruY;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=P1Tryb7a
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Subject:References:In-Reply-To:
	Message-Id:Cc:To:From:Date:MIME-Version:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=2yHlwZNPM/J/FrMujISBtmz20glfpfKDRAUOMl2eiGY=; b=EI9m7esS1MnpBpr9zkB4xq7NXc
	/vnKisAN62xwmIq5GFgmiqOhlAnSXJkuWGsW12SN5oswVNPmEINRn+5WEojkxVb+5AP5/IF7dxkmd
	H65q3AhcXC8C2CtCEAXa28R/KQxHKVnQ4yNisbIbULETqxcpQ61nzeMZjAkBmAGxrvhlGsnGOnqul
	VmMYDEXaOmRIKGuzI8nZ9/pL0SmBkvJAcjpnwJozsDhaqEzUHg+iql6XBTl+C86Gl1ttUSvOkVp/E
	1c45UvwZpV1IfTxaXfzklwHzjMkfmgEX40L6LwMtkDBYulCwYuG/ixYjIl71CPIJGE7FP/fuXH2Xn
	XhzAyKFA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdpFm-0000000Dtse-0AXW;
	Wed, 16 Dec 2026 13:41:10 +0000
Received: from flow-a8-smtp.messagingengine.com ([103.168.172.143])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdpFi-0000000Dts8-3yqP
	for linux-riscv@lists.infradead.org;
	Wed, 16 Dec 2026 13:41:08 +0000
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.phl.internal (Postfix) with ESMTP id 71E72138032B
	for <linux-riscv@lists.infradead.org>; Wed, 16 Dec 2026 08:41:05 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Wed, 16 Dec 2026 08:41:05 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=glider.be; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797428458;
	 x=1797432058; bh=dJClKh9D715jhbTV5bbBlr4do8pDB084K3cJuyegaqY=; b=
	WySJwruYGjQH1+YFxkWj/AS06DWo4kvfu9eNglSnrUYoE0b5nKf87G3Q1cMWX0hp
	Z7R5AmHBQrcpS8XH5RRbV/3z9cGE99p9e+53kLNZ01PI9le2tYQwumSzxeXaDdWV
	dXBZmJnQj75WCpWl6XF6JbWMPFgSHXblE6l2AJXd4jxZ7R9fWvIMn/IVhf4F40p5
	oNrBGTvyWmtxuW5dfPc9PhIYkdV0ltMEBHzKqxpRFaaj//kcO1DBOlPN0NmrTQyY
	02FEPkIiqpNyw1YUBeAwksy8/JE1L5Gzzst6fLGj+XfTsno+lCdF1ZW/AMpT4d0k
	hcmR42PNTeEoyFlOx9K7uA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797428458; x=
	1797432058; bh=dJClKh9D715jhbTV5bbBlr4do8pDB084K3cJuyegaqY=; b=P
	1Tryb7aS5nRqz/h/qARr+RHn6KPNNlhmkmr2PNwmAskr39TOrCZZUOBh2bVG265b
	jpOFj+q3LdFJOMYQTIhRK6p+tjcEE76pqMTDLz2TlgQXc2/EbDOzoPPfo7EiHQDz
	6BijW9uqa+HwDMUH6rQkN3U3Yo9XQsEgI7TlNP+bMnQPx7/Yni6gvOFTBAbpeiw/
	ZUe6YV7Jsl2vyUzIq4SHeiO+mK/minVodGUC5SH5MzZR6H4jwT8lMwYkhc76xDTa
	4n2Tsd2An8sDsZoSOUC4zbGTOnyRUiPhFBQBg3Hn7C7TTNYqVafdLkyXc7Q3/p0q
	bccCZZgg10ssq/nJLDZ4w==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=glider.be a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797428458; d=glider.be;
	mf=PGdlZXJ0K3JlbmVzYXNAZ2xpZGVyLmJlPg==;
	rt=PGxpbnV4LXJpc2N2QGxpc3RzLmluZnJhZGVhZC5vcmc+;
	s=fm1:rsa-sha256:mqxAYQPEq9LxTgcxNh8gm4uzNBo/JSPMqSpeszBUZgHwTe9
	V7zxeRLE6D3Fj8gXIYee+u1KVpU4RS/YtMo7mjCEQ9uVti4djh6KVEhbJPbrhER8
	KrUJQ5JlU6MSAjsqGfU+uMOHA3jjjrzZDe/rUCjV8QYfz++k+CIm25i8vT7uUoVQ
	6k1fYYezcA/VC3hWbyfUq3meZfKFu7LN26/zov3Y46FBSbH4NpZLWYZoT/Fo9JHd
	ryG5xIadtBG8wgRXw2KV99hxvYJuKIhEvUPPwfsx1A2dwz/sVdrKq4PKOwUilpNn
	ZXaTLuLQcSzpcnqcayVEf4XLNYJTHKEzH58uZjA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:jNr680Crp2hL1Z42+VG9WMmp40ooapZYZkvP29nlg9c=:LKrqJ4hLcrXIiNXfT5fNBRprkmDquR+10jNVg4RKI8c=;
X-ME-Sender: <xms:5JQiawHSaCqYI9lbY5aQ67G0SguWS8gH1IucE_dft4Vy_YRNoYENpA>
    <xme:5JQia0IkyY1EMFIaKHnj_nwZq74k6HCV4y8Kfuu22n-g2m3gH9cBSptwEe9BND8_-
    Kom3Mqr7vuGFqIlV1ivQA-LzM78T0kMjpCyV0IzkXYFiLKYiPNeHQs>
X-ME-Proxy-Cause: dmFkZTEN8kUqn3XAYVDyGVZlYeGHab7JVvQ4ytpBisOdy+hZc8Qy6o6CSvOMFKiwvyMkvB
    kSNuIE32ygS4TOLFWa/5SBy5AfzjcRH76nM9JtrkH9g/YlseSE3+NmlLvcK5gMf5z5DGCs
    OHIRMRfPvQ0C2qp6LZdMnB/uNmCWreDGPlVzY949O6A3jJC73sUEeCdIXCl7+zpirZVUtR
    n+O312EvXQDGuXFS9EWVIEGSOwWq0nErmXKeF8crNlnPqTBArrF7Djzfwg5HsiUQiOMN0C
    jYDyoyybwseDdyvBRNvzgWoa4KdNOAtijE2AYbOywzEGFtf3YmHN9Xde9p4bTVUfYzOkNv
    zCg1UGz0mIhTNhbnIqkrr+1Ah0p44+i+0CbjYmORmSDboq9Z99wJu7l3faDZe30FRgeGX0
    o4NksoaHXATN1JmPhehB5SNGZnKzDZJPSwPekem2hEMdre7RTu/kEDdhD8xjY5BScle+ah
    sxqMS9vsmQvYTyaiQhcL/BBZkJyt8obiqLCSDkl1w8EHkyvuYGtE+XBg5cMsUYsTsHUiqF
    A3ngytEk7j8gCEB/nHcs2h8EUfSzHEWc6zcGx+5T7L+T9rgOlg/2tn57/psumgsEIQn6/Z
    t8nn073VVLqGbs5Y0yV0RWwIdMrCcP51jsAce6vu56SCzId9boZnSIGX9CYQ
X-ME-Proxy: <xmx:55Qia3o99Tl_aiR08Fa54W84rDgFo9Qz93APLeBzG5AhQzwmZuTYCg>
    <xmx:55Qia6ZkRxin0iYdhguSqXJhvry6IvexO13WQnxX8Z-uNG-swOXegw>
    <xmx:55Qiay4eeoLEA-e4QXtgM41tp0Lp4tXn67kRiwIxDj_g6B-JhhkgdA>
    <xmx:55Qia9TEnl3sqQxywDF13v3_QftEzPg4x6Z6wxdVYLgEpf83tre3Qg>
    <xmx:6ZQia-DyCk3JnTe9QLMa_kJlraq6ljEEsa2vFP4pgrXrVEX55h6sm_ZT>
Feedback-ID: ia0f84a9e:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id AECFEF8009C; Wed, 16 Dec 2026 08:40:52 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: AnFnv81FK2Dw
Date: Wed, 16 Dec 2026 14:40:32 +0100
From: "Geert Uytterhoeven" <geert+renesas@glider.be>
To: "Randolph Lin" <randolph@andestech.com>
Cc: "Jonathan Cameron" <jic23@kernel.org>, "Rob Herring" <robh@kernel.org>,
 "Krzysztof Kozlowski" <krzk+dt@kernel.org>, "Paul Walmsley" <pjw@kernel.org>,
 "Palmer Dabbelt" <palmer@dabbelt.com>, "Albert Ou" <aou@eecs.berkeley.edu>,
 "Alexandre Ghiti" <alex@ghiti.fr>, "Magnus Damm" <magnus.damm@gmail.com>,
 "Lad Prabhakar" <prabhakar.mahadev-lad.rj@bp.renesas.com>,
 "Randolph Lin" <randolph.sklin@gmail.com>, linux-riscv@lists.infradead.org,
 devicetree@vger.kernel.org, linux-renesas-soc@vger.kernel.org,
 linux-kernel@vger.kernel.org, "Mina Hui-Min Chou" <minachou@andestech.com>,
 "Conor Dooley" <conor@kernel.org>
Message-Id: <89251764-3288-40f9-965e-8e4bc24c3d2f@app.fastmail.com>
In-Reply-To: <20261210100008.3628967-14-randolph@andestech.com>
References: <20261210100008.3628967-1-randolph@andestech.com>
 <20261210100008.3628967-14-randolph@andestech.com>
Subject: Re: [PATCH v3 13/16] riscv: errata: andes: allow ERRATA_ANDES_CMO on all Andes
 SoCs
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_054107_228007_E304B367 
X-CRM114-Status: GOOD (  19.14  )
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
X-Spam-Status: No, score=-15.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026, at 11:00, Randolph Lin wrote:
> From: Mina Hui-Min Chou <minachou@andestech.com>
>
> ERRATA_ANDES_CMO depends on ARCH_R9A07G043, so it can only be enabled
> for RZ/Five, although other Andes SoCs, such as those using the A27L2,
> need it too.
>
> Drop the dependency, and select ANDES_LLCACHE and CACHEMAINT_FOR_DMA
> from ERRATA_ANDES_CMO instead of ARCH_R9A07G043, so that the errata
> always comes with its cache driver.
>
> As ERRATA_ANDES_CMO is default y, it is now also enabled in the riscv
> defconfig. It only acts on Andes cores, so other platforms are not
> affected.
>
> Signed-off-by: Mina Hui-Min Chou <minachou@andestech.com>
> Signed-off-by: Randolph Lin <randolph@andestech.com>

>  drivers/soc/renesas/Kconfig | 2 --

Acked-by: Geert Uytterhoeven <geert+renesas@glider.be> # renesas

Gr{oetje,eeting}s,

                                                Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                                            -- Linus Torvalds

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
