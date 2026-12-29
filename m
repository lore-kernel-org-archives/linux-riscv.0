Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22BC6606A31F
	for <linux-riscv@archiver.kernel.org>; Tue, 29 Dec 2026 01:44:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LpFjy6Te;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZsDZpt9O
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:From:Subject:Message-ID:
	References:Mime-Version:In-Reply-To:Date:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=5A5b8OSOiIUmMiRL+cVSor3XpgEE1Pq1MxIA3PCW1Ak=; b=LpFjy6TedXjd2kdgRhv4hu9s7H
	L93VzL4nx2sGVvZBU7uryMC/GK/DSErdYSw9+UTxClT2hBUi3vKeKIKP98vk9pyYNzqNt6cm9WUr+
	rKtMPna+dHx/CZntMQPt5ofhD/aUs0xUQseFi16AlZEBtjF7vNphaTNtgWATqwqLdUKBEDcHk/Sp8
	BBHsYHN6iaqWGJ2gu/yv6zMyxT+QCZoij9r4OzP3kUT6sD6yJkqAgSwuFiy0QqolgbhNmIMMRCO/v
	0YVqdfNdpb1MYzRuKGfaJVK1uHZ1uhaM8WMIxklcs9Drox0s4b8EtlRF86iGjZpDB9Q+EeAYPhlSf
	twgHTqfw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiMGW-00000003Han-2iw7;
	Tue, 29 Dec 2026 01:44:40 +0000
Received: from mail-oi1-x246.google.com ([2607:f8b0:4864:20::246])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiMGT-00000003HaS-2vvT
	for linux-riscv@lists.infradead.org;
	Tue, 29 Dec 2026 01:44:39 +0000
Received: by mail-oi1-x246.google.com with SMTP id 5614622812f47-5735cd94235so5168094b6e.0
        for <linux-riscv@lists.infradead.org>; Mon, 28 Dec 2026 17:44:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798508676; x=1799113476; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:user-agent:references
         :mime-version:in-reply-to:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=NtRp/Sbx27tZrQ2dfvj0bTImgPq4N4t5MEMgS9v2RNk=;
        b=ZsDZpt9O3gp8cIV+e5mJkbuW21sy8K69Gv8gBR3TGpwGOjtQ06iL50tzpLn4EnlHAi
         vxb3IWt0NipS7/HS8q5k1rnb+ettcsv2AE/nrhFUfFhUE8t6Mc+ypWaMheFd0fRMKD8M
         QMljHkdCYRiB0DIuoDLOZoIFFMJNhuKwGIbHQhCWzorvQgrWYq+lmbAiDP39XaY251HU
         78Uz7CiHmbOVdNlGujvtuoCxxN5o+W80m5MZCgRKuIiNdd8KbCkZf8MqMSzPYTkyCIUI
         MH76lsjlcijnmonX58ULLHsbIDzW6FwC2Rb+42jZOiQDVkrPqXAcOkuNNzNMnlaXifLA
         lG+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798508676; x=1799113476;
        h=content-type:cc:to:from:subject:message-id:user-agent:references
         :mime-version:in-reply-to:date:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NtRp/Sbx27tZrQ2dfvj0bTImgPq4N4t5MEMgS9v2RNk=;
        b=qtebvqmv+3AO+l7Yp1I7c+hyittbWEvamE68lTDtIl0GyEg66/fVJ4U86+c4Fm9+HF
         oyiXXe6DDn/wRH+Jx6aINNZ6IYiKaqj4nNNdmIHzm85m1hc/nw71zUB1t7Sr/bO4hbvV
         aWcBV3vlL90H4976p8MT9owG2x2nRzjWyDvOF02iacX4qKikQKC4hQS2IufDO36S4/Tk
         eiHBXviRGh/2jlj3fzUhlrn3LnGNjOnxYCWmUMcD5/RdSGIB5HyyA+wbw2tlnAcSU7Pn
         r2QM0yqp8nIi7rm9aA0wxrOyhx/HOeykl3Fzo/j5a9c07MX87gynAGwp53MVx+U11EX9
         GQeg==
X-Forwarded-Encrypted: i=1; AL+hErEqg781ixMXk8jfPm6V0B0+PfJcSFaTeTBGEj61OwR26DyYEKWFkcf7w3f2ChO/Gai1xUb3yzwejNRmkg==@lists.infradead.org
X-Gm-Message-State: AB4q+uEJwSMXDStdFMLiGJNEoZ/gKviTqz+iDXPPMB76Jx78OnnyHtT9
	McUUtTDCa9L64nXethSu1FQU5iq1IvvO4Bik67+/UUX/0daXiWXw+xODE+1u0N9dn0BzojKYVq2
	owfsPB+DxKQ==
X-Received: from iowa7.prod.google.com ([2002:a05:6602:1487:b0:9ea:d3e5:958d])
 (user=wfelipe job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:17a4:b0:580:3512:e07f
 with SMTP id 5614622812f47-589a3ea390emr17784561b6e.21.1798508675479; Mon, 28
 Dec 2026 17:44:35 -0800 (PST)
Date: Tue, 29 Dec 2026 01:44:33 +0000
In-Reply-To: <CAMuHMdVTqmXLZ-Qa=2Tt0kOgf=M1QO+MLfCgzTEf9esZoO8vOQ@mail.gmail.com>
 (Geert Uytterhoeven's message of "Wed, 23 Dec 2026 14:22:50 +0100")
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20260818231646.804507-1-wfelipe@google.com> <20260818231646.804507-2-wfelipe@google.com>
 <CAMuHMdVTqmXLZ-Qa=2Tt0kOgf=M1QO+MLfCgzTEf9esZoO8vOQ@mail.gmail.com>
User-Agent: mu4e 1.14.2; emacs 30.2
Message-ID: <p973pkukkghq.fsf@wfelipe-west1.c.googlers.com>
Subject: Re: [PATCH v2 1/2] init, arch: make CONFIG_COMMAND_LINE_SIZE globally configurable
From: Wilson Felipe Pereira <wfelipe@google.com>
To: Geert Uytterhoeven <geert@linux-m68k.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Arnd Bergmann <arnd@arndb.de>, 
	"Maciej =?utf-8?Q?=C5=BBenczykowski?=" <maze@google.com>, Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
	Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>, 
	Alexander Gordeev <agordeev@linux.ibm.com>, Christian Borntraeger <borntraeger@linux.ibm.com>, 
	Sven Schnelle <svens@linux.ibm.com>, linux-arch@vger.kernel.org, 
	linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org, 
	linux-kernel@vger.kernel.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_174437_744653_E1CE37DE 
X-CRM114-Status: GOOD (  15.43  )
X-Spam-Score: -2.0 (--)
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
X-Spam-Status: No, score=-4.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-23 14:22 +0100, Geert Uytterhoeven wrote:

Hi Geert,

> Hi Wilson,
>
> On Wed, 19 Aug 2026 at 01:17, Wilson Felipe Pereira <wfelipe@google.com> wrote:
>> Currently, s390 has the ability to configure the maximum kernel command
>> line size via Kconfig (CONFIG_COMMAND_LINE_SIZE). Other architectures
>> define a hardcoded COMMAND_LINE_SIZE macro in their setup.h headers.
>>
>> In some use cases, such as netboot kernels, rootfs configurations, or
>> larger initramfs setups, a larger command line size is required. While
>> for embedded workloads, it can be reduced to save memory.
>>
>> Move CONFIG_COMMAND_LINE_SIZE out of arch/s390/Kconfig and into
>> init/Kconfig under General setup, and update every architecture's setup.h
>> header to define COMMAND_LINE_SIZE as CONFIG_COMMAND_LINE_SIZE.
>
> Thanks for your patch, which is now commit 1187dd34054e6815 ("init,
> arch: make CONFIG_COMMAND_LINE_SIZE globally configurable")
> upstream.
>
>> For user-space API (uapi) headers, wrap the definition in an
>> `#ifdef __KERNEL__` guard and retain the historical hardcoded default in
>> the `#else` block. When user-space headers are installed via
>> `make headers_install`, unifdef strips out the kernel section, ensuring
>> the same value as before for user-space applications including
>> `<asm/setup.h>`.
>
> Just wondering[1], what happened to "[PATCH v5 00/26] Remove
> COMMAND_LINE_SIZE from uapi"[2]?  It seems all parties involved in
> that series were CCed here, too, but no one spoke up?
>
> Thanks!
>
> [1] I still have an earlier version of [2] in my local tree, so I saw conflicts
> [2] https://lore.kernel.org/20230306100508.1171812-1-alexghiti@rivosinc.com/

I wasn't aware of those patches and I was wondering if they were still
used. I can follow up "[PATCH v5 00/26] Remove COMMAND_LINE_SIZE from
uapi" patch series and resend them here.

Thanks!

wfelipe

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
