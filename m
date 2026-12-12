Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDF1A606A31D
	for <linux-riscv@archiver.kernel.org>; Sat, 12 Dec 2026 19:51:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sRo0eFyb;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kSEuEapg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	References:Message-ID:In-Reply-To:Subject:cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=yp6IAtZtKmNM0/5R2wjvI93RkonUDqtud/xD+9OlBTE=; b=sRo0eFyb/RL41wu17il+OkDN8L
	DA68Z+nEmKArslvy/mLVFvY+YVnIzi7DwWXp0oeH650YvpeRoM/TMRZ+MNOnkv/Jwg6A64T4mGxXK
	2xCLK/5bX/5ZUaimwMX13hvOVVnsOefEt3iy1vZfSg+RpChseaURfKAhQj6H/PDWvOMDd2zxsY4k9
	13d9w76BwVJU3LTJ9WM7Do+c3uu1Ang3gN9k95j6hN9ClM2vxhreHxmr9neakXrSXXB4q3+4ij/Tx
	QMg5C8/43/iqZkuIAEojNWCLQSDmKbOuYVl8aq4/VpYle7FY5zi4sn+eVXFKO1Z8VVe4p0uqu4ZK5
	WAZaRo1Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcT7s-00000003YND-1wEn;
	Sat, 12 Dec 2026 19:51:24 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcT7q-00000003YMx-3gtJ
	for linux-riscv@lists.infradead.org;
	Sat, 12 Dec 2026 19:51:22 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4D6D640D60;
	Sat, 12 Dec 2026 19:51:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8BED41F00936;
	Sat, 12 Dec 2026 19:51:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797105082;
	bh=k71VvlziqFLS20Lmwdc0r0+sizKNQNOPF+hkHtd1KpI=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=kSEuEapguQfEUWuRxDQOKxANAqFppeOt/PUsaZpmfx3h7xAd6Se9ua5jOejrbOnIt
	 o1ORK/nosUZIpO/nYuVICY0460+5g+/apCebb2oajQwgDQAjYpvZ7czqecRS8azf4w
	 PmU0es6RIToGzv3iHQNaWS+Ih3XfoQZchU78Go8Zht5CLJ39MohAoMbldX7mKMvqXz
	 /Knk/XxYuUR5g7VbxrQw1k0caJexnlPZAae+eLev784GC3T6P42ASVGPTfDuRDCTUB
	 UzqFFcfj97PmSb5sGWy2c5aBCwlq3RCPRwJ3WwsltRieCHr5P1kQmP4BAHsncLKrY7
	 QeUlR/kc8e1fQ==
Date: Sat, 12 Dec 2026 12:51:17 -0700 (MST)
From: Paul Walmsley <pjw@kernel.org>
To: =?ISO-8859-2?Q?Radim_Kr=E8m=E1=F8?= <radim.krcmar@oss.qualcomm.com>
cc: linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
    Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
    Alexandre Ghiti <alex@ghiti.fr>, 
    Samuel Holland <samuel.holland@sifive.com>, Andy Chiu <andybnac@gmail.com>, 
    Guodong Xu <guodong@riscstar.com>, Zong Li <zong.li@sifive.com>, 
    Charlie Jenkins <thecharlesjenkins@gmail.com>
Subject: Re: [PATCH v2 0/6] riscv: hwprobe: do not report disabled
 extensions
In-Reply-To: <20261110175048.82208-1-radim.krcmar@oss.qualcomm.com>
Message-ID: <d543cbb4-d746-52df-2a07-fc0731f64f25@kernel.org>
References: <20261110175048.82208-1-radim.krcmar@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="8323329-334733382-1797105082=:511723"
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-4.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--8323329-334733382-1797105082=:511723
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8BIT

On Tue, 10 Nov 2026, Radim Krčmář wrote:

> hwprobe currently looks at the hart's ISA when it reports RISC-V
> extensions, but some of these extensions might be present in hart's ISA,
> yet still disabled on that hart.
> This series improves the situation by only reporting extensions that the
> hwprobe caller can actually use on all queried harts.

Thanks, queued for v7.5.


- Paul

--8323329-334733382-1797105082=:511723
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv

--8323329-334733382-1797105082=:511723--

