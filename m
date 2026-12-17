Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46086606A31D
	for <linux-riscv@archiver.kernel.org>; Thu, 17 Dec 2026 07:10:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=H9bdG09Q;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Co8LSPYi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=lnTBsaVMjtF/5EOxZqwDLf80N5J9P8NgP/AbPP5abGM=; b=H9bdG09Qa5OBcgYl6Ekc7U8Low
	aF7e+yM0hNQ9ArIaBDeedoc5SPUkLBYd1Q+9/n9pAkx8U58RguWx+1EFw2LBYwq2c9k+p2f/jtrd7
	yUGwnKpvtsOJBcN7HAYE6gkrL5roqvryA3O1IZVwxVyV+BX7/pPT0bUb4bw6h492TQhTvyPyi7gSh
	kBkNlDEHoJo9VA7jiiwIC//TQIEAnxVMWw8C91YhRNHQdBGJu9Aou/TQfW05z/XLrdKbeS5omiyIz
	HvUhnRLGe8vZPnho1y3BTrPiYXeiYGJOjUszQeEQtMsP7FF3z0FS68c8/XXsBjMCbjRSssrRzllTG
	+VFFXoxw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe5cd-0000000Fuqh-06Kw;
	Thu, 17 Dec 2026 07:09:51 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe5cb-0000000FuqH-1VUh
	for linux-riscv@lists.infradead.org;
	Thu, 17 Dec 2026 07:09:49 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6AEC560E57;
	Thu, 17 Dec 2026 07:09:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A18721F00936;
	Thu, 17 Dec 2026 07:09:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797491388;
	bh=w6uxgagNwJN9IoHx2OKJRJNViB7P9i/Jpvpv+Cj5R2s=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Co8LSPYidXL3zP1Ggo9XzGA7EAYBPJO6B+qGUOAu55ssHUZWhRaENgj+Ktc3s476S
	 5GWVavPX/diRJc3ZUkOA02RxuKOhNeEoVNuzk0jG5hnVYGyWZ0zbeo/rY39iKFDnHZ
	 mck+te5BO6AUIGWGC5MEMS3JtxtPZznC5PxsBj5Q=
Date: Thu, 17 Dec 2026 07:38:19 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: cxg <evers_chen@163.com>
Cc: Daniel Thompson <daniel@riscstar.com>, jason.wessel@windriver.com,
	danielt@kernel.org, jirislaby@kernel.org, dianders@chromium.org,
	kgdb-bugreport@lists.sourceforge.net, linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org,
	chenxionggui@lanxincomputing.com
Subject: Re: [BUG] kgdboc: Intermittent GDB connection failures with
 nokgdbroundup
Message-ID: <2026121704-grinning-reproach-5866@gregkh>
References: <20261216120825.1396323-1-evers_chen@163.com>
 <2026121620-gallery-stoppage-0cf0@gregkh>
 <ayKWIW18A2bZ9zjz@aspen.lan>
 <db423def-2a0c-4acf-a48a-6e1f6a74c663@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <db423def-2a0c-4acf-a48a-6e1f6a74c663@163.com>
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
X-Spam-Status: No, score=-5.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 10:10:57AM +0800, cxg wrote:
> Hi Greg, Daniel,
> 
> Thanks for the clarification.
> 
> With the default CPU roundup enabled, sharing ttyS0 between
> the console and kgdboc worked in all my tests on Linux
> 7.4-rc1.
> 
> With nokgdbroundup, I observed failures in 7 out of 8 runs
> when the UART IRQ and KGDB ran on different CPUs, while all
> 8 runs with both on the same CPU passed.
> 
> I have not tested earlier kernel versions, so I cannot say
> whether this is a regression.
> 
> Your explanation is consistent with my observations.
> 
> Would it be useful to submit a documentation patch to clarify
> that a dedicated serial port should be used for kgdboc when
> nokgdbroundup is enabled?

If you think someone will actually read it, sure, please do!

thanks,

greg k-h

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
