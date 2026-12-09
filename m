Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA195606A335
	for <linux-riscv@archiver.kernel.org>; Wed,  9 Dec 2026 17:10:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mxZLOhR7;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KJ+tGVpJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ANVYmeIK6Z00tdotSc2vy1uMhKryXvqUsDDKhPHQp/I=; b=mxZLOhR7SkIq2mkQfOqeGb2olo
	jC5wsFbjW5YxVUnbHzU4OGSNSqbmpNMr6rAmXoMCPDSPPDeTurBuDJngLHFlE+fQP5ImTPOMNXKar
	D5GWKYs0xVRmyg5fAcZpxLqM/iTDWaqa94mzNukYFxgS7AkyeXDFlxhpTwxLWArx1DdWXEY8wKYia
	FCMF9dahlIQbD+eWz8vKEhbsNlpxuqn76of5yooEoueu/ZC2IGJa8akJ3kO0rQuqaAL1eI6+IhWZg
	u+r3dqtiRD5MUp/eUUGa5gvvxBXSw+t5+WMOrEFBXnRvK6a6cg1AZHGBVNJ+ujck2w0QiNNqLai+B
	UgLlylRQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbLBH-0000000Co2o-2rHq;
	Wed, 09 Dec 2026 17:10:15 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbLBF-0000000Co2g-4AMu
	for linux-riscv@lists.infradead.org;
	Wed, 09 Dec 2026 17:10:14 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2CD7B61B41;
	Wed,  9 Dec 2026 17:10:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5BECC1F00936;
	Wed,  9 Dec 2026 17:10:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796836212;
	bh=5u4Tvw2KWUfPJLdAh6ey5cKYLjIe3AI6Eec1FM9kIDM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=KJ+tGVpJ0LxnNQGWKEX5DtXpVqQ+MlFTpeRIw9qmw1yhG5/IBhIRHl6+3ft484KGa
	 7GouqXts3vCxY/1jxYmDY5+T30V6CuZzA4pNVKLph6uVgbVyu/jZpk4gXBmAEWUEzx
	 +VevcThSCp0+lp8gricH+VFbHKDUb+fhXig2+2K/kwBI9JHtNE5jvfPRzfUGoVTqto
	 SFMcmtadKE5P4I/e/SV+NMrB48nDlFmp9+TH/mohtlYI+BsyuzsntzKI9XLESK783Z
	 xRG5LO8IO1k9AGf+kYNKI3xwC9fDUFwqW0c5pWhxA9Uxc0LS1qNlUeQsyuibbuS3Dy
	 NOa787HDdHtEg==
Date: Wed, 9 Dec 2026 11:10:09 -0600
From: Rob Herring <robh@kernel.org>
To: Guo Ren <guoren@kernel.org>
Cc: Drew Fustini <fustini@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
	Radu Rendec <radu@rendec.net>, Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Inochi Amaoto <inochiama@outlook.com>,
	Inochi Amaoto <inochiama@gmail.com>,
	Samuel Holland <samuel.holland@sifive.com>,
	Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>,
	Chen Wang <chen.wang@linux.dev>, linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
	linux-csky@vger.kernel.org
Subject: Re: [PATCH 2/3] dt-bindings: interrupt-controller: Add
 csky,c900-aclint-sswi compatible
Message-ID: <20261209171009.GB2241606-robh@kernel.org>
References: <20261129-sswi-v1-0-003d9b8b9588@kernel.org>
 <20261129-sswi-v1-2-003d9b8b9588@kernel.org>
 <aw0W2Zi9XcDYZ4MP@thelio>
 <20261207201827.GA3027345-robh@kernel.org>
 <CAJF2gTSGT=2aZssJRr2FGZHdo9ewGd6AYxjLDFkdpMBUk_3RLA@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CAJF2gTSGT=2aZssJRr2FGZHdo9ewGd6AYxjLDFkdpMBUk_3RLA@mail.gmail.com>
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
X-Spam-Status: No, score=-4.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 02:56:32PM +0800, Guo Ren wrote:
> Hi Rob and Drew,
> 
> Thanks for the review, and sorry for not explaining the rationale in
> the commit message.
> 
> The proposed csky,c900-aclint-sswi compatible is intended to reflect
> the vendor attribution for the XuanTie IP. XuanTie is the RISC-V
> processor brand of C-SKY Microsystems Co., Ltd. C-SKY and T-Head are
> now separate companies, and the XuanTie brand and C9xx processor IP
> are under C-SKY. The relevant company information is available on the
> XuanTie website [1] [2].

We generally try to avoid brands being a vendor prefix.

> JEDEC JEP106AB also lists C-SKY Microsystems Co., Ltd. for
> manufacturer ID 0x5b7. This is the basis for using the csky prefix.
> See JEDEC JEP106AB [3].
> 
> The motivation is therefore vendor attribution; the patch does not
> describe a hardware change. By marking thead,c900-aclint-sswi as
> deprecated, I intended to prefer the C-SKY name for new device trees
> while retaining support for existing DTBs.

If we tried to track *current* companies (and marketing part 
names/numbers), it would be a mess. So we don't. You are stuck with the 
existing names. The names are nothing more than a GUID. Don't read more 
meaning into them.

For new stuff, go ahead and use the current marketing names (or not). 

Rob

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
