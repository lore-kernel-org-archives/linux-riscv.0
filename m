Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 849D1606A333
	for <linux-riscv@archiver.kernel.org>; Mon, 21 Dec 2026 14:26:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bxrcuAQR;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xEA5357o
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=rMRKV/1PALrD0bqKCksTS4z9+JFJ0uU4VtvlPQgoR+k=; b=bxrcuAQRWs6SB7wfZ4/HPnmOIB
	TLQSItAGLVMPLI9gSlmbhPENx5m4yEJfZ26SkEmV7QjeyzmFFaqRgZmTHuhngje3l1FGDSjqQthWu
	Pwr08L7muSiB7Xcy77Fr6xJz9wQNbiRWpezCO0W7BV9lhwid1BZicMpX5uqFyPiTtiDDt6KIgbp83
	YXeq9IffnkaCidquMvbxQn3c/hNXtIwD6RiYoNovo7YKSmEimXAjNDO9B8pvigEimhfnfMHNI0Gsx
	SLS1q0EEqPPOGSPMPm/td5w2Dyj+LcnBYSIS8DUnL9UJ41IC+0OF2Om1Xa4oXcdzxwHmTQ9w81jyW
	UX/47/2A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfeLa-00000008HSD-3y2A;
	Mon, 21 Dec 2026 14:26:42 +0000
Received: from mail-ed1-x530.google.com ([2a00:1450:4864:20::530])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfeLY-00000008HRY-1KnP
	for linux-riscv@lists.infradead.org;
	Mon, 21 Dec 2026 14:26:41 +0000
Received: by mail-ed1-x530.google.com with SMTP id 4fb4d7f45d1cf-6ceed510723so1760511a12.0
        for <linux-riscv@lists.infradead.org>; Mon, 21 Dec 2026 06:26:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797863198; cv=none;
        d=google.com; s=arc-20260327;
        b=EmiPOoprgXk5S+2r4nDDOUTZKcae7IDtKL2OoKG7ys6vk4cBc9SVL7mE8jtvQ7cG6U
         XJM8IfD/bCO8l7n+kehzw5DjzdD6p4SDn4ZmM6DgZ0KmUjx3HFsd4qcdcg6QKJHlGFDu
         5EyVfrQlj7asgoPpyCqfyOjbIq8AI1mFVeBeM1qUwCP0voBhYwii1WryJCl68JP+grjA
         CufMX81Sm8qVIIUxrRHazdnkO57cmKMTdb0Y0Fte5ZjTezgffhYdKwgT6KL0Rqor6hZK
         bwPRNrnA3P9t4mOFznV0MpbRz7ITTPpkuCGK3GBn8CRnfsBGd0lUQ8NK9FIIGGtlqrv/
         JFRw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=1Pig3XbEmJlXsAsYH5C81elehi4OspIK3IMpHv9HnPc=;
        fh=VcPGggJlQ4R5dHPvSV0zvI0jU6xbWnwV7dBUglfpY+c=;
        b=m/3o+VydYJ/ZdJn9SwfwLKJILBUtNwlqBF2qMRy6HiyYyq14jNm21I60uWKXROCIky
         +9fn1T0tHLQg3z6F0+PtE3+virF806y9ntrco39Vehv5hzIcIQQaevjwv8rvhmTsb8JZ
         Fpl8wGh2JDR00vQGkjgG6A8e/AaeVsLQcdoVKwBxyaOEhwL6OSRQaDkWlcKl/RVpEc/u
         ZW5bJ1y3iAKon8AujNxMQNxp/ZB1ncHywnfwxXsmWEL4+vapAJPW3xEJgV4s+gtuQ7YL
         SFbqZj4jqkxoLb7IJq47Y2V8gXfMWa8ZUSO63d35pyW5c7YE7EDPQzRbYGygtgY1SmKv
         qsFw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797863198; x=1798467998; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1Pig3XbEmJlXsAsYH5C81elehi4OspIK3IMpHv9HnPc=;
        b=xEA5357otSgEn9Yp8V/hPCKBp83Zvp5oNrXU979K/rL6p1qI4+tistp9LQcyWRiT72
         rpuHFqQVf1RBl4kdTPTZOXlkhFCmE9smFYIDbo7o9TmokfCnj3JKPVOkqTVgl1Ig2QZ0
         NZUg+Sn79fC0PqSO94nKEXq+cWykqX7Ru4xdCp8suzFs/dymQZ88LnrZwJIBzGmwTr48
         wkTlXTtmNDSBqNHBHsQ7Xbiv5ZzXzJbSDRRl4X6P6AXKWoT0p0gUMI2e6R84lH6Pw3AE
         soK1zl2eh3MUNuu1IjQiNoVzlVjKKfytem6t5HuK//Ul5XlR/NXyAcqplhTJHKa2INOG
         Kp9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797863198; x=1798467998;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1Pig3XbEmJlXsAsYH5C81elehi4OspIK3IMpHv9HnPc=;
        b=EaIIclNF6jzdqSvoO9FV7vOZapiU++0suAcuScRjqnTbtqSJR6e9jrzm2CJPGemo8z
         Nt6DgXTZU9ONkpyE3lRTdLufJ8KPJFZaZwGW3nWe2WYLmWlrsEpSpB4aBCoDQw0/n0t3
         8sy9qJdDU+XyqxPcGciv6BrWlcGsTOekasyZsWe7/iGY1oN2Z6GkI40PojQ/aeaEGHeq
         a0ZQTUp5cqf5Rdg5sEMeqqm3RipbEne7Rq0Mvgbqq6OM6tyPVqMECiBrhcRBP43EQYI+
         VVhg2vCNQAO6tNg7fxu/pdx4Tc2qZOLPCljEgjXE5sQYbFkFLCgVUwfSNehU84b72w81
         6CSQ==
X-Forwarded-Encrypted: i=1; AL+hErHYSDYOGR5BuJ2SmNlNQ4YoXcmwcQNucm8GTKqT8fe5Gb/ZCvWU2U+0fHZgn6wcX6PmS8mKjf84FTzIBQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uEIgnr+zezcy4cyMWpluL30biei5UUouUHdYDTVud6lBuTaUvXN
	hcQ4MRcxft6+idfxnoo44l669Z4n8fmUMO5QHYg5Y/uNxC8OKjINlLm2X4kxZ8hXO86o99RERt6
	92/jWen83XLlgI+T7Ef5hFEqm+Ww1e2o=
X-Gm-Gg: AZFdTZeNV19j6i2KuYNZA7d7AzmSiIZ1RSEL1xJczJ9LeZ2Kb2wg44FtMB1A3FpuMM9
	CRkecWxt03/dozG2EVzuo2CLQrNbx5Ogk5JbfSHepynm21QTGL7oNi0H65JjJ4O7VHX8ck16MbR
	RLlBZy+bsBuPvuBjARbHrJT33TluCmwW+xqhxu5AS91pimxv+oeY9p/74uzV3v5hNMKPB/n9jm/
	L47TLn3SnVGRgiqU+u14GYN/UdsDLdXkCJ4sxCYDHZB0IHqFPVKVNL5aeHxWihNe2aM/obYOw8A
	nrLHLsFEAwncEP0NzJJLCnozLGKRO/S/tffNxpifjFd3/ZNQry4VuLSAathZ8P2yfpRfUESauws
	50GBw/qi1i/p3F4Q352fNDOC0nEgmZF5rCpOQiM2ggSR//pZd3RmyI7Qg2w==
X-Received: by 2002:a05:6402:1ecb:b0:6d0:e82f:de08 with SMTP id
 4fb4d7f45d1cf-6d0e82fe121mr1656087a12.20.1797863198324; Mon, 21 Dec 2026
 06:26:38 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261221121140.36526-1-matjss3346@gmail.com> <20261221132715.34498-1-rabenda.cn@gmail.com>
In-Reply-To: <20261221132715.34498-1-rabenda.cn@gmail.com>
From: Mateusz <matjss3346@gmail.com>
Date: Mon, 21 Dec 2026 15:26:25 +0100
X-Gm-Features: Aa3M54oe4iJhehurSJM5cRGTKbvYUZ028yoo6fI8bLSmuLSSY7BFgirU6yCqYgA
Message-ID: <CAHuHQG3qqjXc5UXfNTsSnQtqYFM+0jFdq52ecdodj8613cXmsg@mail.gmail.com>
Subject: Re: [PATCH v3] riscv: errata: use the T-Head cache operations on the C908
To: Han Gao <rabenda.cn@gmail.com>
Cc: pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	guoren@kernel.org, qingfang.deng@linux.dev, linux-riscv@lists.infradead.org, 
	linux-kernel@vger.kernel.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_062640_372896_12D8567E 
X-CRM114-Status: UNSURE (   7.22  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-1.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Han,

Thanks for testing this. How did you test it, and was that with or
without the patch?

It is easy to miss here. Only about one of 140,000 packets is bad, and
nothing reports an error, because the Ethernet checksum is computed over
the wrong data too. It needs data written by the CPU right before the
DMA starts, so forwarded packets do not show it. I found it with
software IPsec, where the receiver counts the packets that fail the
integrity check. I had 23 bad ones of 3.4 million.

Could you also send me the marchid and mimpid lines of /proc/cpuinfo
from both boards? Mine has:

marchid : 0x8000000009140d00
mimpid  : 0x8a000

If your cores have another mimpid and really do not need this, I can
limit the patch to the one of the SF21H8898.

Thanks,
Mateusz

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
