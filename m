Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23ADD606A320
	for <linux-riscv@archiver.kernel.org>; Thu, 17 Dec 2026 02:11:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ueOLGMVy;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Vjr/RUSe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=WTS+jaX64p0bGzDA/Z7CcCak02sf3flbYS6ZF53eQAQ=; b=ueOLGMVyn0PbjNL6U2JfpHaCws
	B/vt7AgRwDCOxDpEaStNku1Ln5VbKasZUx0rUiLPohYaAny83FLQ1xS49LKD2pRQKFUM1RU2hPggv
	yGgNt6szj14YSg39HQFKv6kwOlbziMbvsxCLpw2YJytxJIVBULYEnKXwNFKSuMqyrux3foPIjERll
	ThXAJoRh7WWyJycD7R6RuVUx86YKu83aj6bJWBQed+xwUWCcekvYjnmspijEef3mcM6oGEhaYKrCY
	7DEOj5cJl3ls8mIuIsBUmPfHxfuYeuA6vPBlEYfqehh9udNC0xxsB0NkZEGvi2aUBqZ5QIcGnaf4U
	VxYUYayg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe0y5-0000000FXIz-355r;
	Thu, 17 Dec 2026 02:11:41 +0000
Received: from m16.mail.163.com ([220.197.31.3])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe0y3-0000000FXIb-0M05
	for linux-riscv@lists.infradead.org;
	Thu, 17 Dec 2026 02:11:40 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=fItgOFWGm/8vgEiMw6Knqz44rTc+rfkv92nx9FUuObU=;
	b=Vjr/RUSeKrmXKQUP4b4E4q3TbwfeNtUJ9W2PogpGLMm9sWksRr2E1AWyuTBR7m
	hC61k1eg0Mq/q3Lc6UVGIm49G80xLOfn4zV9xM5JByPf1nSKbSA2MhAeyWcVOZW0
	bmeSkzeOnIAMODBnDg1tR4FB05AkjUxLxE3n7JV8CjNUE=
Message-ID: <db423def-2a0c-4acf-a48a-6e1f6a74c663@163.com>
Date: Thu, 17 Dec 2026 10:10:57 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [BUG] kgdboc: Intermittent GDB connection failures with
 nokgdbroundup
To: Daniel Thompson <daniel@riscstar.com>,
 Greg KH <gregkh@linuxfoundation.org>
Cc: jason.wessel@windriver.com, danielt@kernel.org, jirislaby@kernel.org,
 dianders@chromium.org, kgdb-bugreport@lists.sourceforge.net,
 linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-riscv@lists.infradead.org, chenxionggui@lanxincomputing.com
References: <20261216120825.1396323-1-evers_chen@163.com>
 <2026121620-gallery-stoppage-0cf0@gregkh> <ayKWIW18A2bZ9zjz@aspen.lan>
Content-Language: en-US
From: cxg <evers_chen@163.com>
In-Reply-To: <ayKWIW18A2bZ9zjz@aspen.lan>
X-CM-TRANSID: _____wAXBDaxRCNrQnMJPg--.20463S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Aw1xWw1fGr4UJrWrZr4UXFb_yoW8WrW8pr
	4DtF90yFZ7J3Z3G3sFyw15WrWrA398Cw4j9rn8Ga4rZFna9F4Ig3WSga1YgFyUJr1FvF10
	9r4jqF95CF1qva7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UIZXrUUUUU=
X-CM-SenderInfo: xhyh22pbfkv0i6rwjhhfrp/xtbC7BLg6msjRLK6swAA3D
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_181139_517268_1B23865C 
X-CRM114-Status: GOOD (  13.18  )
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

Hi Greg, Daniel,

Thanks for the clarification.

With the default CPU roundup enabled, sharing ttyS0 between
the console and kgdboc worked in all my tests on Linux
7.4-rc1.

With nokgdbroundup, I observed failures in 7 out of 8 runs
when the UART IRQ and KGDB ran on different CPUs, while all
8 runs with both on the same CPU passed.

I have not tested earlier kernel versions, so I cannot say
whether this is a regression.

Your explanation is consistent with my observations.

Would it be useful to submit a documentation patch to clarify
that a dedicated serial port should be used for kgdboc when
nokgdbroundup is enabled?

Thanks,
Xionggui

On 12/16/26 21:46, Daniel Thompson wrote:
> On Wed, Dec 16, 2026 at 01:49:12PM +0100, Greg KH wrote:
>> On Wed, Dec 16, 2026 at 08:08:25PM +0800, Xionggui Chen wrote:
>>> Hi KGDB and serial maintainers,
>>>
>>> I see intermittent GDB connection failures on unmodified Linux
>>> 7.4-rc1 (6628e7d4c6b2) when ttyS0 is shared by the console and
>>> kgdboc. With nokgdbroundup, the outcome appears to depend on which
>>> CPU handles the UART interrupt relative to the CPU entering KGDB.
>> Has this ever worked?  Sharing a tty is generally never a good idea, and
>> usually never works.
> Agreed.
>
> In the roundup case then the console and kgdb can often coexist
> (assuming the specific UART driver is designed to let them) because,
> once all the CPUs are halted, then kgdb is the only component
> interacting with the FIFOs until we resume execution.
>
> Whenever that changes (and with nokgdbroundup it will) then you will
> need a dedicated serial port for kgdb.
>
>
> Daniel.


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
