Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E76E606A31D
	for <linux-riscv@archiver.kernel.org>; Thu, 17 Dec 2026 07:37:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=A2PDyFWq;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=pcWyoI4W
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=X24P48A8ki9Zb9MSup1vhYwcmu7Q2PSlJqC+F3te9y8=; b=A2PDyFWqnWFiOFen4s+oL/Gyab
	tqw3SiORllJw+98FJXAuZUsLqf3gem9wfRffxbt7JfUnNfGnQi330tcR5T7W4XEJNKMpNnU57go0A
	w8+moG4NT9aYUfmrOVeESTsGzKAI08RRx0Ns7UcFPYzqOyelGBtnHot5xRBUsdodviWpxAZdYAEub
	kQaYrqe1FFS0WXUY6Ov+7rGefXIQb3euDnz1gAxtSeQH2MCx84maS892ul5hgz7PVfUsZojTZrKcw
	KJFvfCpH/GBDSpakUaUrV89iDmzMgUn9On8Lp/++vcyem+BVU7f/zOyXrzORfCy/iOVVh3QSj85gE
	I/6rgKwA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe63Q-0000000Fymp-0BRw;
	Thu, 17 Dec 2026 07:37:32 +0000
Received: from m16.mail.163.com ([220.197.31.3])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe63M-0000000Fyli-3NCG
	for linux-riscv@lists.infradead.org;
	Thu, 17 Dec 2026 07:37:30 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=+XKhS2W61oTkWeCJYhiCDYcTx7hJBErCBMHcrQ1GCGk=;
	b=pcWyoI4WL8PJExFeP54TvjjSRDAYi9reiwPK0mKiVWTKKVvm3nsAgT3pnIFqWE
	J43MilItACrSqB8XrWwppRriHYI4LSeGacr8vvpMWQ+qIbaABBLFX4NkVwlo4Q62
	DA0U8YOPNvSQiXy4tyhXNgFR7UgLKxsdWo9WNfKZDVfTM=
Message-ID: <4d276807-4c10-4d94-bcef-c18c5e7892fd@163.com>
Date: Thu, 17 Dec 2026 15:36:59 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [BUG] kgdboc: Intermittent GDB connection failures with
 nokgdbroundup
To: Greg KH <gregkh@linuxfoundation.org>
Cc: Daniel Thompson <daniel@riscstar.com>, jason.wessel@windriver.com,
 danielt@kernel.org, jirislaby@kernel.org, dianders@chromium.org,
 kgdb-bugreport@lists.sourceforge.net, linux-serial@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org,
 chenxionggui@lanxincomputing.com
References: <20261216120825.1396323-1-evers_chen@163.com>
 <2026121620-gallery-stoppage-0cf0@gregkh> <ayKWIW18A2bZ9zjz@aspen.lan>
 <db423def-2a0c-4acf-a48a-6e1f6a74c663@163.com>
 <2026121704-grinning-reproach-5866@gregkh>
Content-Language: en-US
From: Xionggui Chen <evers_chen@163.com>
In-Reply-To: <2026121704-grinning-reproach-5866@gregkh>
X-CM-TRANSID: PigvCgDnvTwbkSNrIR7gMQ--.65195S2
X-Coremail-Antispam: 1Uf129KBjvdXoW7Xr1kAF1xKrWUCF47uF1kAFb_yoWDJrbEy3
	Wq9390ka9rAayjqFnrtr95XFZ2g3y09rn7J34jvrZayas7JrZxKa9FkrsYvF15JrZ5ZFsa
	yr18Z397J3srWjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IUjVT5JUUUUU==
X-CM-SenderInfo: xhyh22pbfkv0i6rwjhhfrp/xtbC6x0PGWsjkR3BcAAA3V
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_233729_356459_B2990F54 
X-CRM114-Status: GOOD (  11.70  )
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
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-2.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Greg,

Thanks! I'll send a documentation patch and place the note
near the serial console sharing example.

Thanks,
Xionggui

On 12/17/26 14:38, Greg KH wrote:
> On Thu, Dec 17, 2026 at 10:10:57AM +0800, cxg wrote:
>> Hi Greg, Daniel,
>>
>> Thanks for the clarification.
>>
>> With the default CPU roundup enabled, sharing ttyS0 between
>> the console and kgdboc worked in all my tests on Linux
>> 7.4-rc1.
>>
>> With nokgdbroundup, I observed failures in 7 out of 8 runs
>> when the UART IRQ and KGDB ran on different CPUs, while all
>> 8 runs with both on the same CPU passed.
>>
>> I have not tested earlier kernel versions, so I cannot say
>> whether this is a regression.
>>
>> Your explanation is consistent with my observations.
>>
>> Would it be useful to submit a documentation patch to clarify
>> that a dedicated serial port should be used for kgdboc when
>> nokgdbroundup is enabled?
> If you think someone will actually read it, sure, please do!
>
> thanks,
>
> greg k-h


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
