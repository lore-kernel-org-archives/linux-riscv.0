Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FD05606A323
	for <linux-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 01:51:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qx4A5aJd;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lgqXUGTx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:Message-ID:
	In-Reply-To:Subject:cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=IzaMoR1teFE2FMAj5WgGbmiBdpRb2XtOfETzibXMSVc=; b=qx4A5aJdkScGlIZpIDdMdWOgUQ
	U4gnTrwXn/AoUDW6UUPpchDDjs3d22ZizGegrXHGVYWoG8x9bcW/Egsj59gppns4t+Pfa9NEAQhPN
	mBPDUNwrBrizKb4VFrd4e7cgGqcQXn34xDgnheLmYNRAvwZvo3evdCjsAJtow+MAIajy5ui/b/MRZ
	5dQiS/MkG883zJifQT5r6MmkcTCOgyCB8f7mg7s0Ro3GdapJfa3+N/xXO5kWr9FKi2XjZpXJmf3G5
	Op50gegOA1vSTYXQX2B5JkPmD3OBvKX1lZa56xAaIwAzNgrdiynsRlgLfLexJA/cSnE5T8KfnQZqc
	PlGq6N9A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYZUj-00000009uki-1Y6w;
	Wed, 02 Dec 2026 01:50:53 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYZUi-00000009uka-0e6r
	for linux-riscv@lists.infradead.org;
	Wed, 02 Dec 2026 01:50:52 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 82B56450AD;
	Wed,  2 Dec 2026 01:50:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B3D31F000C1;
	Wed,  2 Dec 2026 01:50:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796176251;
	bh=qs34d+5WqaEPzY3GGGRInrbnpQj4C5/gZrC8DkQr6UQ=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=lgqXUGTxHljMezNtJKIEvAjTCQ1G6w0thNsbJAyiOIQXX/7umtZ4X1Go8eUCUvVSz
	 ypq8zVDrjfarwsZqRCqOgg7RQC3X899RFjn4Kn7uWtiWYpV0Vo7tDS7x8b/YtPVUsq
	 9UN+OBeOufkAeX17Mkq0X8T2hfm6pjkq2eHHp2hdTSSTkPkXRpZBvYhQNbMxChMpyE
	 +PD3sSRHsA8Mg7/0bmZkD4Kqr3ISoZASGSMLAgoS8d0qn0pc2Y1LfEKfgmVLAbb18t
	 WGnf+dp6Wy6CTR1S7Q/+1tUhylrcJUdEmHxn5r7r1hcVB+ojpRKnaith7qlmPM53Xa
	 2MMJvElRhir6g==
Date: Tue, 1 Dec 2026 18:50:49 -0700 (MST)
From: Paul Walmsley <pjw@kernel.org>
To: zhaogongyi <zhaogongyi@bytedance.com>
cc: Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
    Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
    linux-riscv@lists.infradead.org
Subject: Re: [PATCH] riscv: smp: Report an unusable boot CPU node
In-Reply-To: <20261127080300.93478-1-zhaogongyi@bytedance.com>
Message-ID: <d15ac380-fc61-8783-ec3c-03b9b066392d@kernel.org>
References: <20261127080300.93478-1-zhaogongyi@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 27 Nov 2026, zhaogongyi wrote:

> If CPU enumeration finds no usable device tree node for the boot hart,
> setup_smp() triggers a breakpoint during early boot.
> 
> Use panic() to report the device tree failure and include the boot
> hart ID so the corresponding CPU node can be checked.
> 
> Signed-off-by: zhaogongyi <zhaogongyi@bytedance.com>

Thanks, queued for v7.5.


- Paul


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
