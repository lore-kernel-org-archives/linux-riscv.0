Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FEE8606A335
	for <linux-riscv@archiver.kernel.org>; Tue, 29 Dec 2026 03:18:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ncNmF9zt;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xwFYECQy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=excsvI6BKy3PSMzQtOJJGifnsPY9iNvraXET/lHWFHU=; b=ncNmF9ztxWvN4qxtV6ThbK+y5J
	QOtu7YfuBMB6GWo5IQzGargnmxI0r2WHCGf9wczhP5i4oEP76hEDCfZMlV5VcBgBbGfq1sU9SHhQ6
	w05eMNgI7AL9DR833NltzwHEwPSSVDFWCp7pw4ShUW9blfLozhkpwqpRt+XSugsA8PVwE9loHfYCq
	4pa85x4mtBVSCh03TZ/CXb9S4Kmt/KE7QmejQovH+q+dp3sYwGUMMyc/S7sln76GkAPT5VYYSGxc9
	JxfiqrExPUz+y58vE+8sH7biySd/SNZ/KlFUS3rmXtHcpl9ZBI6wy/8evGd5+h4lbFG9DpDXydvQD
	10aiGuWw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiNit-00000003LeL-0Qb9;
	Tue, 29 Dec 2026 03:18:03 +0000
Received: from mail-pj2-x0a.google.com ([2607:f8b0:4864:39::a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiNir-00000003Le2-0brU
	for linux-riscv@lists.infradead.org;
	Tue, 29 Dec 2026 03:18:02 +0000
Received: by mail-pj2-x0a.google.com with SMTP id 98e67ed59e1d1-3bca6f0fc00so375389a91.0
        for <linux-riscv@lists.infradead.org>; Mon, 28 Dec 2026 19:18:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798514280; cv=none;
        d=google.com; s=arc-20260327;
        b=gdA1CHGgln0ZLZQzN9e1HEpI1xamZ3zP3UAmQY10FydcCAw2KcI55uAlG9F2BwaQNI
         sOfhRy+PPK4YnuPRjHf5qCY+LKXIhwQqhEHXzAW0bUuofSHUF1vKfxEITQPvXKrEapiN
         RygEXAYkYRN4B0D1PTfgNKkt70KqyQnWnU4hB9chIMpAEs8X7BeXews9KT+Ar7FoX1lr
         EMtxTT9RAQA2u+4sIajuguHqxRtoTpmmquip1uxlELJ8mEEBw50bAfqZLvmyiXwl2/Nc
         8GwQEEJwpmSJh/+H9lfedIbdajA19BLAgcvGDg6ZGATtKT4sRVlxpjLogYdIj7+WyxLD
         PGSQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=3Ryyt1QEPLSpX4dLkHRIxXYL6ByT+Ri0ZHJ+WCY7fxw=;
        fh=jY3actmm+MtavTwmvZ8xdecGxHjEVPUJ+EAVl1grAG8=;
        b=iSLLIHSXA96Vfns4Ys72N555nwCTEnRQZF5RRChRKXpL0v1fDtGvUQIbXd3b5Q8L6V
         0+KxBhGLbLqlmSGQP+lcW8Z9lzV/VJQKmFwbdmD07MZsWcIR+OFm7KNmKbOJoosTL1cw
         e+IjT/T9bOgF3uuW23xZ5/m/++qTi0b4JwLLlGCzQ8NNrFo/6dXqG34cQR6xTe19i29r
         lyhzSTyLrpMYa6mt+NIKzV1Lbkl6Qh9mXOl3rPuT1Nhftf043TTaKXl2EgqtYlaWU9iy
         gbiEB2Um0iYDexzMiS+HwDNCQ1zlJvIyDX4Yk78i+giA7E4RX5k4j33DDpJQRgLuINnR
         mWUQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798514280; x=1799119080; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3Ryyt1QEPLSpX4dLkHRIxXYL6ByT+Ri0ZHJ+WCY7fxw=;
        b=xwFYECQyEAansDNVsxfs5zQXGMfE68vUqlp6d92SPKTE07zTl4/asHGM+QtqxU14a1
         HoQ+A9CfKIHqoEjH5Xi6Soe1ppYQvkB09tiLAFJLyi4Mq2YEqxP6dqYRBh7PgxX6MEmJ
         +CPl+n4Qz6vZWc660/ooEmfHzCopYxpaoGySeSEcX4MXsqd4OK/FqUj2oqcdvywFkfOg
         hJEvL4RIovB8LN7AKs1jc7sNl/Or5TV74BqREGH9vv/7VLSpSW41amaiVytEPAbxbvqt
         iDGSIW1w3ymUljTB27CS0+l2UNubWpfDLIr/gqBFxq7c68X7FPZY072LE+q83jU4pMCr
         qbGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798514280; x=1799119080;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3Ryyt1QEPLSpX4dLkHRIxXYL6ByT+Ri0ZHJ+WCY7fxw=;
        b=WALM+MZgQWQj1+mGOR4Jt8kWHGIRj98VwnllxQBS8YZFxptcjTjiCcCDtTU2Vwubtj
         zQmUbOc8a6fT1Fg/VmiqeUgbYisJEBjUwLzXY6zEHEAwx9DmKuvr5JZ5dKovohQCMi4P
         BfjZP2t9SqWR3kswrCHbMmG+EagnzI1voUg/KypelUqLcq+LoTIeSDz1R/HRNu6lW84k
         4lICwwZ/tPkt5iEycpvkbNwHZ+cbesF5t8QalI4v8HcFM5tkJQUMTK++Rrw0ATDGG0xP
         S6ivbVZDw/5VP2Z2C21NvwGlNo417tFrWB8DIJNQgNzcvjDQACrNjYhu/bLmB/ugy51u
         vzow==
X-Forwarded-Encrypted: i=1; AL+hErGSO1WQmtCM4c23t2WiYPD9iO5ijyJ3NGujZriK0eToOOc4c6V3FHdr/OojZ1Lc/qiVQM0ZDb7dmfQlUg==@lists.infradead.org
X-Gm-Message-State: AB4q+uGQ/axDCnolP1L9Us2wOgMPWxx0tKVKE6o1xxDkbGOhdip2PK46
	rBDpCO9GxxVD//ZiF1gok5GB9zn5cUA+BT5/mKXbJ/OFLujAjk96a+l+1vMr0Sr5BxmvtOaKcpP
	a/Ug74+9HHfZXh00UDzTwtB57ZTm4U9A=
X-Gm-Gg: AZFdTZc7R6gIzhOFocV5XT/ADLqs6cy9uRi1KDPNMa07v63yEf2D5BtA4yM9myAbFDv
	dAC9ztuahluvR6Z+ySgMqjGQNTVd1nDKQwOvb1f22yt/TVAFtjopQDHL1/tZ+RHMvbQ5pwrPpsY
	Ab6mnXVbwQ/cyZ9w2DLMiWEpGfbklPIGc9g3Si/qNqTlqq3Gv2cpHNoLWEs48JerGb8/IHw4LTU
	K/OCha+w5227F4GUQEe/X2qWAnqwSdnstRst6muCjcbDdnUHGa+q2O7O5dVNsHGr2qvQIKTzOJD
	3Zcq6GJjxavW23zaliLNybVIUJc4pNbMOnuwoRH4+qc13vfhYfJH00u4lgGfP3Smdf2+zKS0mUF
	7yH3n2BN+4uDL2dtUtJ1lX3QYGQrLtniC3+pVMKdLSxh6Pzi5okHk1k4Wd5TS6puToqEFxzwxKQ
	==
X-Received: by 2002:a05:6372:45a4:b0:3de:b120:bb88 with SMTP id
 adf61e73a8af0-430daddbd86mr20479657637.2.1798514279460; Mon, 28 Dec 2026
 19:17:59 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <ay10-UVMJblwp4hf@bmak.me> <tencent_E1857CE0A7D1F65A624EABDDB175F32A7C09@qq.com>
In-Reply-To: <tencent_E1857CE0A7D1F65A624EABDDB175F32A7C09@qq.com>
From: Pavee <pavee.zheng@gmail.com>
Date: Tue, 29 Dec 2026 11:17:48 +0800
X-Gm-Features: Aa3M54rYpAS9gHn1ExSvYIT_yTTA5WddUEOYMvdDskdUWPHQf4MFA6hezdCYAN4
Message-ID: <CA+razEOV+edoH0GjXw6sBvrXeqbXqLA1BivwR7dPzi45Bq6zpg@mail.gmail.com>
Subject: Re: [PATCH RESEND] riscv: mm: make pud_leaf() only care about the
 leaf bits
To: Jingyi Sun <1045704958@qq.com>, Brian Mak <brian@bmak.me>
Cc: Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
	David Hildenbrand <david@kernel.org>, linux-riscv@lists.infradead.org, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_191801_209938_862EF05A 
X-CRM114-Status: UNSURE (   9.98  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-1.0 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 26, 2026 at 09:34:16 +0800, Jingyi Sun wrote:
> At the same time, note that with Patch 4/5 making pud_present() return
> true for _PAGE_PROT_NONE, mm/memory.c:follow_pfnmap_start() currently
> checks pud_present() and pud_leaf() without rejecting pud_protnone() (as
> also flagged by sashiko-bot on Patch 4/5). That path directly intersects
> with VM_PFNMAP 1G BAR mappings revoked via mprotect(PROT_NONE).
>
> Since fixing the full pud_present()/pud_protnone() contract cleanly is
> better long-term, I am happy to hold/drop my standalone patch in favor of
> Pavee's series once the follow_pfnmap_start() PROT_NONE check is addressed
> (after the holiday freeze). I already have a QEMU riscv64 Sv57 + ivshmem
> VFIO 1G BAR reproducer set up and would be glad to test v2 of Pavee's
> series against it and provide a Tested-by.

Hi Brian, Jingyi,

Thanks Brian for linking the series, and thanks Jingyi for reviewing it,
confirming the impact on the 1 GiB VFIO BAR path, and offering to help
test!

Agreed on follow_pfnmap_start() -- I saw the sashiko-bot reports on
Patches 3 and 4 as well, and making x86/riscv pud_present() treat
PROT_NONE PUD leaves as present would indeed let follow_pfnmap_start()
succeed on PROT_NONE 1 GiB PFNMAP entries.  The same gap also exists at
the PMD and PTE levels (as well as architectures without
CONFIG_ARCH_HAS_PTE_PROTNONE where pXd_protnone() returns 0), so in v2
I plan to add a separate preparatory patch before the x86/riscv
pud_present() changes to reject inaccessible VMAs and pXd_protnone()
entries consistently in follow_pfnmap_start().

I will wait until after the holiday freeze to send v2 (also addressing
the arch_pgtable_helpers.rst update) and will make sure to Cc both of
you.  Really appreciate your offer to test v2 on your QEMU riscv64 Sv57
+ VFIO 1G BAR setup!

Best regards,
Pavee

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
