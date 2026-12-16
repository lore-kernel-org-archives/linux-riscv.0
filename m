Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1184606A31D
	for <linux-riscv@archiver.kernel.org>; Wed, 16 Dec 2026 13:36:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hQ1Icxls;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=NAFVYFre;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Zuo7Oer8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Subject:References:In-Reply-To:
	Message-Id:Cc:To:From:Date:MIME-Version:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=oGCT75q0VYsRK3QvvvO55Xluw4WhFv3N/iMn/bBs3nA=; b=hQ1IcxlsTLPDeY/fT2c0qnG2+Z
	AVEnmLoO2CPyg8e29QaojVpfE0OfJIE74JHINyH32ZBCQs+sAyL5Cq+qFUlJd8OTX7lIxL0YprkTh
	y86RNmKAnh0vxC+4V5t4apj/cD72XhWoeJwGVGqedEU7sdXKGcT+B4ncMvyKpZ4gQlftNrIhK3GPt
	UwPDrmy9T+hWJyLce3kZgy7jwTOaWBV73dpL6IYH9srm3KFObyBR6FtyQpLWgrWSQKw1hIL1r2W/S
	wKVmNK6StNxaTdbQp1UfGfb2Pt41OaeDFK4vu1LbAW8GG9X6S4TVJKI1UzYOJfKmvqRq8+dIcT1T4
	B7zn8e9Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdpBJ-0000000DtFy-2mJW;
	Wed, 16 Dec 2026 13:36:35 +0000
Received: from flow-a8-smtp.messagingengine.com ([103.168.172.143])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdpBG-0000000DtFG-3ltq
	for linux-riscv@lists.infradead.org;
	Wed, 16 Dec 2026 13:36:32 +0000
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.phl.internal (Postfix) with ESMTP id B4FBA138033B
	for <linux-riscv@lists.infradead.org>; Wed, 16 Dec 2026 08:36:24 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Wed, 16 Dec 2026 08:36:24 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=glider.be; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797428177;
	 x=1797431777; bh=OKmLFR/3XS95QE7wvaKTnk1AwVHE+H6DhBixa7KhP+s=; b=
	NAFVYFreClBmHjlk9fz0fx1kpzwOxz8kHRj7Jdndg24/jRsmRn3AZJkMDMFkon3R
	+ySxXqEnfwcyYKs9xZn2RSotGFP1dukr1ACbns3geQ2mvLokFWtImTTT4CduagNk
	xZARgg7i3B74l85NOUkB5vA9BTUkbkdYpSZVmSHdJo6OpFmK1/ULJqvth7gsL0ms
	Hi/GE8D63TOBG+LUHiYwVhvnjma9tJJiptQY+Qnl4kfThZmO96HoruotIEcfT84F
	ar2nTlLkYVX8Ov3Aznd9NAxLMjQxDud8DWEoPid7/nZYx+2EsDyPCoO8GXu46nP2
	ZwsnnFLhzsIHh8sY20u4nA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797428177; x=
	1797431777; bh=OKmLFR/3XS95QE7wvaKTnk1AwVHE+H6DhBixa7KhP+s=; b=Z
	uo7Oer8nyQX075bMXNHXTfuq8mON5m7ZETwWH1PdJfHGM2NteN7ajizVlV5ADcH8
	/lh3fnaE2IoUblU7WLAVHv3n1s83RaMwTXtXlEZ1wg3Mry2hc2Kzxn0PDKzwQXMc
	ZEM9D40cseY5TeyUwqPYGxKYSiJOm+3ynFwl6N08L5iWdkqbZDWnY41TvScMqe0s
	LgNj46AQOo0CveW9jGzQF5DFHFI/aFtzqql6U1oaDF8y82Ky3m8MAtVQg32WOTyA
	XCEBGQ4K9NTgKEsy+r+iCS+3PADN3qrgklSDWem8NyDkkWEADMfH9EL5fnubv7ny
	FuFt6pbFw5iEBNdELcIjA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=glider.be a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797428177; d=glider.be;
	mf=PGdlZXJ0K3JlbmVzYXNAZ2xpZGVyLmJlPg==;
	rt=PGxpbnV4LXJpc2N2QGxpc3RzLmluZnJhZGVhZC5vcmc+;
	s=fm1:rsa-sha256:gDLxaz48vPw001GcqpN8C7i2k5HsS3cu4UIQR31Cy5kmrGp
	43ur9J6W/Q3b3npJmrErhyXaOs+AtobsoYIzkJCnjsHAJaWMXNIc+aCVPLHwzkja
	n3Fo+WxK+e+p0JJYNp4llZu8fWid5QokX8oLHeC6CUgMcFjxbUMm7qG7lq1LkoMj
	zAxFuddWNObihrUa8Je+nrykgIYRTIcss5L1SFwtUxsEDTyP70HDnDzIVp61bEzF
	2eL8HKAekbSNoZAwcG7e8LxcU2d+gbLxehlAObdVlfKIj1M0G2q5zefhWXZToK4I
	2NcqFESjhlnAgKJ0gbE3pE16NspKgShqBAwRqkA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:PWXzYz7EuqHj+ixH4yI714XJB9x2g5W3bwW7sdSASHI=:9FkhvDW2Ryjfsqk46cZoGPehiTKDsNAVTXBXJ2sY1Vs=;
X-ME-Sender: <xms:ypMia22TBJFO_ko-SUX1L3Y1nbOFbAuB9tUo-J8OovChfc4Hrv3XAQ>
    <xme:ypMiaz6HcSV5H3_WLBfLJ8Irw1A78rAQU6yzbiddsgPrA5jvTlDL-mVmHR3O9I-m4
    48aeZKO4aWb826xP0AiSQoCwN93SsBAf8bPuqy0nRxJ4dc_6zLEzHJy>
X-ME-Proxy-Cause: dmFkZTGgJ8YCF/DAIZv8cxHOj+xMMrgbmhe7iurtQC6wAZ7sdDkxVCQ7O6Vmev1CLjTYwE
    K6ko+WyuHJxDbmAJ0jK0M50/I0edfPINYBzO+iOKN9ZIgIyEghCf5BtXyPQeSzpOx3hj8S
    n55rOJvQw/YnBB/nWK2RkebJI65gcQVvL17Zj01QWOxJP/FJfyMY6dYctWzSRrsmh064jR
    gLhzd4hN2VHGbRcJrtzG3xkRGvErkQZVLN0QIXzgp3bBhsPBRHTo7PgLeH+uAIf67c9aLj
    /ffJY4Y2BhXj6PpAfE8Eo3q14ROzsjbGXdWim0U/d5A8ffhOUIhlwikRxmZPxaluibNedI
    tvKyEEDg/88W7uuMR1Q2ftWYWqtx2zk07XUWse3K9l/SxKl66y8ElLAe/UClkOMUSELjtP
    2TuPSNuXJ9/fYfC6/4BR3sq0A+ucFG9jr4cXmAPEe5HGybceHDIF/0iu4RPy6pGRMFoMjD
    XTsGSF9COjAsrrtV8zAmxcBeF1srfFkMW2rd3w6V0CkOWRPo7whK1rPnuWLID9e0rS2jqt
    fZNzGUE1I4u+z9iKQoAH67KYUOihqNEVWA8ydrYK4Q/RL8hwOE0gzQ14IPZI0XyVdyy+Ps
    KXwivU4u6P3RWgCAGGAJIb+vwn9EfZJYqxHBXdO6WBKwzOvk8DjgWEmP0KCQ
X-ME-Proxy: <xmx:zZMia2JM-gjNxvRWzpgrjpj2PQQuCVUd4Ck2qakm1T_mbKUmmhPX_w>
    <xmx:zZMiazqxKWSFypXvrEB26RP_toGuU5ulA8uERM6f0YlURmBn4m6q-Q>
    <xmx:zZMia_AojSqUlbMNFN_ZgF9y_mqo8ReA1ixbBsAzdFoq9tidzT0TVw>
    <xmx:zZMia5fN2GmmJZWVPGMHvr4fWQi7FJMIegdLG9Dzvhkirrwq68ArKQ>
    <xmx:0ZMia3p2GhoPrh_B86lZ3-wQgPc7-jvh0ebcIf-RfcKEfmtpc6gILC1g>
Feedback-ID: ia0f84a9e:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id B329AF800A2; Wed, 16 Dec 2026 08:36:10 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: AtH46bWF0e6g
Date: Wed, 16 Dec 2026 14:35:50 +0100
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
Message-Id: <348ebadc-a409-4a44-9ea7-f0b7ec9888d3@app.fastmail.com>
In-Reply-To: <20261210100008.3628967-2-randolph@andestech.com>
References: <20261210100008.3628967-1-randolph@andestech.com>
 <20261210100008.3628967-2-randolph@andestech.com>
Subject: Re: [PATCH v3 01/16] cache: ax45mp_cache: use __initconst for ax45mp_cmo_ops
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_053631_171792_C0130CE3 
X-CRM114-Status: GOOD (  14.53  )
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
X-Spam-Status: No, score=-10.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026, at 10:59, Randolph Lin wrote:
> From: Mina Hui-Min Chou <minachou@andestech.com>
>
> ax45mp_cmo_ops is const, but is placed in .init.data with __initdata.
> Const init data belongs in .init.rodata, so annotate it with
> __initconst instead.
>
> riscv_noncoherent_register_cache_ops() copies the ops into
> noncoherent_cache_ops, so the struct is still not used after init.
>
> Signed-off-by: Mina Hui-Min Chou <minachou@andestech.com>
> Signed-off-by: Randolph Lin <randolph@andestech.com>

Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>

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
