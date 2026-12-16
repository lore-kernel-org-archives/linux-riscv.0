Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0148606A329
	for <linux-riscv@archiver.kernel.org>; Wed, 16 Dec 2026 04:48:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4vRQIBxs;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=Q+Xpbg4P
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Zd3pSFTdGEoEWZ0HZBDCmN4Au+9yljRkKV55yU+xBsc=; b=4vRQIBxsk+b9mU45HYZAXpxrBi
	Lxpsxt1RCznnoBY+7zOCLK6lgK2hnaGWjnXyEuYt4gNKyoKt/ok2pfN+EWOcAp0W4E3+WZyd6Cu/y
	Hmr5DDc4M+AnaGTStwZWSkKipOZSXe+GbivTnmIVTGsxm/ON/vKIMU3YygtBoTBxIiX3c6ybPmM9H
	DL6/ZUVFUzwVSH24t3ZX/uG7+cY89squqggj6jwsnV8Ctp66TBKncMngp7wgcEeCj9B9ktsZ30sO4
	cbmpc/8VmAV/i6g1zf62vo5e3i396pqu/XOakzpXowN/t5t/eK7UmWZcKti5CfhummcK6r9obKWHv
	csOWTyAw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdgvu-0000000CPob-0fpK;
	Wed, 16 Dec 2026 04:48:06 +0000
Received: from mail-yx1-xb12c.google.com ([2607:f8b0:4864:20::b12c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdgvr-0000000CPo7-20bD
	for linux-riscv@lists.infradead.org;
	Wed, 16 Dec 2026 04:48:04 +0000
Received: by mail-yx1-xb12c.google.com with SMTP id 956f58d0204a3-67da69e7c31so1739919d50.3
        for <linux-riscv@lists.infradead.org>; Tue, 15 Dec 2026 20:48:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797396482; cv=none;
        d=google.com; s=arc-20260327;
        b=E9FheZqAji1a8WVqnbV9ko5TrL7onJOSu+CBZ9LtIGKHnbVIIus9eFNmuJ1iq8Dz4D
         EIpcBSjHs3YI8l9MXIUzTvfSr7k/1h+FWUj7avyycFQ84pGCAF2LJXC9wB0y1WEtP5GA
         0ZIapdjs/Z3sNU99tsN6JZw7+B86Zmc6MBOBdWVtPsSZtqawQQDWy1wY3yVF9sKd5QZk
         4D1h8g7Q9nKTvSpWPOAxgwVcgZq8mt8SQoSVk2cCubkXYyn0cJ0UJX/CT4Qs+wDeYoJB
         3uqN9LkIFCCVThn4JP2KYtl+FUc1Js/61qxLhdtk9mpib+6fRVcesRBAhMemvJWSZzfI
         aM2g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=DOjDG5ekUaHvuToswsVz3hoTO3bQFz2DaI4446N8HDg=;
        fh=aPrG7aqZKM7n4gvm5PBlBYAM1ah3myaK3CDO3bEeW1U=;
        b=aPoRA3XUcwS5fkxAnUoNUGqpFtT69aZQ4yUIzzkmPeivKelZyUCVBFU5FKOsaXovm6
         cYjPE5UYDCULLapv6UEzdMT338ZheSi/Y/nRjQXqcs1JH8Vg3MUMg6QyZbh4pvZOcJ1E
         WTVkr7jfVC+DwUUkXKBwXSnXyyRQ0xbda4tjIRFeWA85/TLyWjKob1p6N+mBdrXkft/2
         GsviN5C7iAgly74nFoGtnwXXZ3NnE6Rdy6ibXUPyyTcugDSHK6BE3/cXTYgLNJB0zPhx
         2h7ws4CYI30GfxTteOpJtg9ZTr3ubtIn++I4z0Xh4ZcXKM01slanaq0DWl+QgISJr0ZF
         QZkg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1797396482; x=1798001282; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DOjDG5ekUaHvuToswsVz3hoTO3bQFz2DaI4446N8HDg=;
        b=Q+Xpbg4PKsvL5g5YrgqDCGhixooXKRXeXXLIeFRh7EcCfBkbJY7u5LLPLBz0Q5lC4z
         Iw3C6607GVeYGIlvOr01g5+QdTDGcC+YURnei1OzDcDrHbCKC5x0EHbNKuUrkLH7RKa3
         CWdtEA46nShhUg9pTN2nDG83Jve9RlDiBO+JOTQG56kul2ynrhxj8iqa3tCSFhbLJlKR
         4WdxGJwam5OKB1VuFPgSx+NjzJTeTAYLMHowDwILgPWo9RDa9ZlU3rqajT+mKZ2wFz43
         xoyHpNZQC5MRzLKgTnbaEkcHqZu+rraR2fEBxXCUukr4R1MwRgdxHP6oBV7V9q2z9wJs
         zD7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797396482; x=1798001282;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=DOjDG5ekUaHvuToswsVz3hoTO3bQFz2DaI4446N8HDg=;
        b=ZrD0VQdHqT64jK4nWF6wg8hw/2nsW8EWC/VaQOOIjZ2tA62ioq+z3JHEOKl6AkNQi/
         PPNBnIXSpojE4dDQx0NiOzflu1y48xHNRXJds6/PjC9rO29VWptjY1ypWcJg3EfPKNDx
         BghJGIScPqWjVWDq4H4RbgFsAWXwKAGmLKlD/nLTZBoSKZcnDzK61yHA9tNUbYzami5s
         Uqycbi1qms59+ReFOw8nRZRgIcobEnTaBjeGJaFv4aXzW0F5WXT6BtMHsQYHPONwRNqc
         d2eMA/ZAhb6/YLi8JvkkI2XfHPsVt5UimqfJTb9iEWCRZr2DhVlygWNIm46qT8AWoVDb
         57BQ==
X-Forwarded-Encrypted: i=1; AL+hErF8z7pIKGccDXOHyFzceRnTO0+vHGU48vvahr7dnQmYN48lWCR0LnN5yvHzYUm7DtM6qPkk4LJcydurtg==@lists.infradead.org
X-Gm-Message-State: AB4q+uFi1wETA7QSY+tNgqW1ELeeN0n/EAf983mRahdTXRghx8hpXqjU
	pE0K69VfVFIwmgNl7rVPpCiBGQSEaxpPQVrqfbjX2FcHvu4h4zLPVqMUT5i/mYwQkN5AJ5zNrXg
	RH+EdA/AS2TpyaINn4FUmSoCecpc6Lf4DWb+wA5sHOg==
X-Gm-Gg: AZFdTZeZc5eVrtn4RT+CykiVeZ4FTq2c8DZ1PvHFmUZSFcYUcre31fFsXsn8fAn6KF3
	QoUT0WCHn5jvCbTOcY/7vhWFHMU06ca1GVrWCHFqs297hOrsuzXjDTeG3zpeSTs3sBID/C6W3Tn
	6XVlQlGwVnkaP2Il4rK46WkxEu3HTqmENlVuvOseZPZToFhCRqEma+RIpgtLXU5FiRZjKCOGKDr
	XdEHdzheid2kD6kKwS2upk0k9/f3VuC2g7amS0aBRvKTxkYWbbU0zKyPYAM2//nrBOwlNC0pcxu
	Yf1XbozQMcl1nKPAAWHTJkkvbWEZbCukrUe5fAAVJuJ81t3ON3YL3cQVm33fRCd/DlO6lLyUANU
	eJTH5C7rQciGrjSwECc1jjKwPhBjwQhGfffIAsWLX/AA2tIE/VerLFTrBjWk2
X-Received: by 2002:a53:ac93:0:b0:67e:98f7:26b with SMTP id
 956f58d0204a3-680a3e2f7d8mr651722d50.15.1797396482003; Tue, 15 Dec 2026
 20:48:02 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Leo Liang <leo.liang@sifive.com>
Date: Wed, 16 Dec 2026 12:47:49 +0800
X-Gm-Features: Aa3M54qIOjfZQYi5TzIdvE50BkEB51Z1nmTpa4sXuQZxFtA0ssFlS27HEwocEOs
Message-ID: <CAC7DN2CFOZeRiw9aJ+J_j8ocNr3UvLXNqPHgvLpDA8ewRMPF6A@mail.gmail.com>
Subject: Coordinating RISC-V trace support across the three current patchsets
To: Zane Leung <liangzhen@linux.spacemit.com>, 
	Mayuresh Chitale <mayuresh.chitale@oss.qualcomm.com>, linux-riscv@lists.infradead.org
Cc: Nick Hu <nick.hu@sifive.com>, "anup@brainfault.org" <anup@brainfault.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_204803_529785_BF05714F 
X-CRM114-Status: UNSURE (   3.52  )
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
X-Spam-Status: No, score=-5.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mayuresh and Zane,

There are currently three patch series working toward RISC-V trace
support:

1.  Qualcomm (Mayuresh Chitale):
    https://lore.kernel.org/linux-riscv/cover.1795512532.git.mayuresh.chitale@oss.qualcomm.com/

2. SpacemiT (Zane Leung):
    https://lore.kernel.org/linux-riscv/20261023031505.2020925-1-liangzhen@linux.spacemit.com/

3.  SiFive (Leo Yu-Chi Liang):
    https://lore.kernel.org/linux-riscv/20261126-send-preratified-trace-v1-0-1e686fd75be7@sifive.com/

Comparing the posted series, there are several areas where coordination
would help, such as:

  - The arguments for __gtrace_comp_start, which differ across all three
    patchsets.
  - The .data member of (struct of_device_id) rvtrace_platform_match,
    where each patchset has a different usage.
  - Several other areas with diverging behaviors.

How would you like to proceed with getting our patchsets merged?
Should we go sequentially (Mayuresh's patchset -> Zane's patchset -> my
patchset), or would you prefer we first align and agree on the interface
design?
Thanks,
Leo Liang

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
