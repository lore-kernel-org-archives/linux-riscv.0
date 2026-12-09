Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B0D2606A32D
	for <linux-riscv@archiver.kernel.org>; Wed,  9 Dec 2026 07:22:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4ebB2w/b;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HvKZOZ00
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=4MTeqgHsvxWR/mESmCxsXLyMnsLwG9YSG1oMKJhc30c=; b=4ebB2w/bZia25eulC5mSdjAf16
	JXQhvvlRA8+iZ1RO6EgkQ07Wt2kgn9xiqIcX6rXPzpfNoiUn3F5Lzb1vO7ENJ9Q9V9bCd1D5Lhcg1
	CTovUv14y3d7rie0H8OOZlNQL3Z9BqECoRoBsGK2n6uHkKWAy6/qcovIWxHEMXpH6QHyWIv+4SHUi
	aXad5IXMlS6IahLYZJYjkeyetDALcGr2mvr5Sy28Dk1BntsF5MDoCIKfj7QWFOrL3k6BCwumEvgNI
	CjhflYwTe/ajf+Uf4hEaU63OfSm0THes5iZjZvTOdl/5xRKp5OzCV8PfM6Vzilj5gxJ5OeiyK5Z5L
	U8fyfGAw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbC0f-0000000B3tp-2q3b;
	Wed, 09 Dec 2026 07:22:41 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbC0b-0000000B3sy-1ECV
	for linux-riscv@lists.infradead.org;
	Wed, 09 Dec 2026 07:22:38 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6442D618B6;
	Wed,  9 Dec 2026 07:22:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9695B1F0092B;
	Wed,  9 Dec 2026 07:22:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796800956;
	bh=mf16HQiUudMmdNgeZmlr9ty1Uw0rImjVXSlGmPK4n0M=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=HvKZOZ00LQKKhKwWRYMIHlfBdsXhU+c5b/la8m5b1SD1WR52F+urZ2X5IiTWUCxYJ
	 p8QTzQSf+WA+v0ts5rIHkv6PgoA10plWjQ5+cqiHqjifXX5cA0RqBil3qPjwa4EfvD
	 +QMyJhAqKD2Iorj8uRJKYSXa6HjioxfWXxO8NeqgwgqqXtm/5+pVBTGMn7q+V63tLk
	 lly4gWxN5+VxRWV6V1Mr56hXGWhCbL3JrmSe+EiIFSjtSxxiMKL7gQoYOZoCJvq4X1
	 i4Y1fmv30uq/p+9z5fWZtfYEFbceGPw8RQJCepTi3NH6iiKmYPl7TXSCXoINCaNtyk
	 rfbVudSqYgnvw==
Date: Wed, 9 Dec 2026 07:22:33 +0000
From: Yixun Lan <dlan@kernel.org>
To: Troy Mitchell <troy.mitchell@linux.spacemit.com>
Subject: Re: [PATCH] pmdomain: core: connect consumer with supplier via
 device link
Message-ID: <20261209072233-GKC92780@kernel.org>
References: <20261112-01-pm-device-link-v1-1-8932e0862378@kernel.org>
 <CAPx+jO9+5r-1Qes+euXM+vJY8MhT0dMhw-vYj=Z59KONjj0f2Q@mail.gmail.com>
 <DNBPPXJ9EX1J.KI844SAGT596@linux.spacemit.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <DNBPPXJ9EX1J.KI844SAGT596@linux.spacemit.com>
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Cc: Albert Ou <aou@eecs.berkeley.edu>, Ulf Hansson <ulf.hansson@oss.qualcomm.com>, Alexandre Ghiti <alex@ghiti.fr>, linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, Ulf Hansson <ulfh@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Paul Walmsley <pjw@kernel.org>, spacemit@lists.linux.dev, linux-riscv@lists.infradead.org
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-4.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Troy,

On 05:51 Fri 04 Dec     , Troy Mitchell wrote:
> Hi Ulf,
> 
> On Wed, 2 Dec 2026 17:09:44 +0100, Ulf Hansson wrote:
> > > +       device_link_add(dev, &pd->dev, DL_FLAG_AUTOREMOVE_CONSUMER);
> >
> > To properly track the consumer, we need to use base_dev instead of
> > dev, as dev may be the virtual device that is created when attaching
> > by genpd_dev_pm_attach_by_id().
> 
> base_dev makes sense, but the consumer is then unbound from
> device_del(&pd->dev) in of_genpd_del_provider(), under gpd_list_lock.
> A consumer that is itself a genpd provider takes that lock again in its
> remove, e.g. imx8m_blk_ctrl_remove() (disp_blk_ctrl consumes
> pgc_dispmix on imx8mm), so unbinding imx-pgc deadlocks.
> 
The problem here: imx-pgc creates another device link between its parent.
But I've not checked further about this deadlock, as I can not test for
imx-pgc platform. But even it's true, that I believe it should be solved
in device link core framework..

Speak for K3 platform, we should not encounter this deadlock issue,
because the pmdomain act as provider only.

> The return value of device_link_add() is also ignored.
> 
I checked comments from drivers/core/base.c, if flag DL_FLAG_AUTOREMOVE_CONSUMER
is used, the core will handle removal of link automatically, so the
return value is only checked to indicate if the link is created or not,
 which is not that useful in my opinion.

-- 
Yixun Lan (dlan)

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
