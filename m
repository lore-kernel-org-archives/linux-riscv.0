Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5D64606A322
	for <linux-riscv@archiver.kernel.org>; Fri,  4 Dec 2026 10:31:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lFN9AQRk;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=PPW1dX7a;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=exein.io header.i=@exein.io header.a=rsa-sha256 header.s=google header.b=RgzuyU8k
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=tqwVtdzXMCa/e9K4d/uPn6IlxRy4TO+nYDLZGHATe3U=; b=lFN9AQRkvVm6nSuZJscRzf9gBB
	bEHZlD9Yhwmdic7zTwUS3VqaY4w7goWYE4F0dkFtKMKFpDe/cr+EEH4s2PlqhMACpou1FWtMZRqoR
	USIXb5tmzoz4ZBM70+6VD7UQVojK19JZHZ6i+/4ZvCU3ybnvLJTLHEoESoF3Awy7PMDfGIhafN9Hv
	cn0kAz68sBWCIfGkiBXDh0iUhG7IVAVLLPD+xfNOC7qwi/nZLomXWyI5mG05N1u8DOfFZ9MK1RGEF
	Kx/pekgwRoEHW3e/QyBcD0g7QNSg+SVvm9ojLI73TbwA+85yxlSw36QUlZWah55g/hDDgaCt9rOjE
	vOiprA8Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZQZ5-0000000HZ4t-1UcZ;
	Fri, 04 Dec 2026 10:30:55 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZQZ0-0000000HZ1a-47jE
	for linux-riscv@bombadil.infradead.org;
	Fri, 04 Dec 2026 10:30:51 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Type:Cc:To:Subject:Message-ID:
	Date:From:In-Reply-To:References:MIME-Version:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=ZkqTDjEnZXtoniVOlvnUdI70P1kifhMUdHrWziNZLiA=; b=PPW1dX7az3+k9KF6NeeD5DKMCn
	fh0ZRGF1kqGNCUefLMIhnZ7dBAxN2bN8aG9KxcVu5HSdxLX8zetlzjqQQRz+AotsvlnYjleRLftpA
	zjq8igEUpTxCXpmh9Qzdu4Q8DR1bgkYOEZaxHipawmcz4shbT0E19d68wf/6Cn/2zeeyCLFOu3b0l
	hSYzO9HCamtVUW++V35CcV5ctAoYMRWTyQAo/0a+suukxcgnxm5RL/0GEZiFT97MJu70ZuptHd9Q2
	7cX3vTSSzdvFPwNUJRpCyv402f/TUqf8oQLtsYxsOnHeW0VsfM1IhsbkbFHymzC0w4e+u1PznAGog
	qO33xqow==;
Received: from mail-ed1-x531.google.com ([2a00:1450:4864:20::531])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZQYw-0000000EGXM-40dk
	for linux-riscv@lists.infradead.org;
	Fri, 04 Dec 2026 10:30:49 +0000
Received: by mail-ed1-x531.google.com with SMTP id 4fb4d7f45d1cf-6ba380cd8dbso937464a12.3
        for <linux-riscv@lists.infradead.org>; Fri, 04 Dec 2026 02:30:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796380245; cv=none;
        d=google.com; s=arc-20260327;
        b=cd07ebOFajlUPZM5MGanXXN/JyvZ+0wW41jxDnj2ZXVv11KXAimqFpZ+vmj/+Pt9A4
         mVuckoVghw5diHwQC++Y5E6dQ3zajVzUJxtrZ6Dmvg444C2roSqKU/rG/B74UrMyMgsh
         YUzVbBiONFon21pfhnKkTJABnEqcYjWPz5GUI4ELoVyYh/+G+JKUPtnhOEgU03qd/UxW
         4QfEzcrUPeH0kOYRd95CO25jwLNOmEvxlzZUk6ZyFw6f0/TcQu9YJfF2J3VXF/Bme9JO
         XDs0WiVJ90uIs3RWAl5MLHzojnOwYuYn9kihDrC3HicRrZdU0FoHDDqIXlqAFEdoF0kN
         ENbg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=ZkqTDjEnZXtoniVOlvnUdI70P1kifhMUdHrWziNZLiA=;
        fh=elaRcy4dO/98vq0xQsJqVibGC2VMdMYD0iR/EIR1Esg=;
        b=fbkn4aUV/hFGh9DOX60ID7Pil9zTWnfpxTRw6fNVeL5oEmuym3AEe9Znz9QQM55eio
         jRQhbo2uBQZ4kvMbZ3r22H2H1q195MYSfW6jS5zd013fn+vqxpPPeojtC62ynQlzMzhK
         sXoBKFejKGD3CMaoBrJMiw6qX93BsX7NtyW1wX1QTjFUdBKVvNPWkezSyEwvxthg/Mh8
         zSJd3VcW43s/8P9coEraVI5uqrpN5xyqW+BCMkBCZL27ztjFwrpcKViKh0tPik2W0M/w
         rhRzYtZGxoyoBdfxHIw57m1JMu4LfPa9avCfiVSWWoJeTI3fYjKESBTEOrcaG1FiNdl2
         GWFw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=exein.io; s=google; t=1796380245; x=1796985045; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZkqTDjEnZXtoniVOlvnUdI70P1kifhMUdHrWziNZLiA=;
        b=RgzuyU8kcA3+B1jgt1IDOvW9Yt7lLXdQPXpp7HMgZrJViseqg7JnUKmjQFNAWKBygD
         z/7+ao247tVn+wMsap2cBbLeADtuQDdjLplc1px2s8dgb9QT1YaaeXtARyXe3TfViXi5
         Gv5UUHdPee27CBuWuxUHGldFTCSlAOsULzSY4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796380245; x=1796985045;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ZkqTDjEnZXtoniVOlvnUdI70P1kifhMUdHrWziNZLiA=;
        b=tRIb0qJy0UBd5KJO9/zPtVOgya8n9B4cW/3W4Yfs1uuJhZClUhaUIGCCKiQCt0AQdq
         6a9/P9BWOQjCTSBe9KXEk2u1M+hbPUeQMCvqa59L4zmFI3s/vrBpp0SjDzExIbPIVBEF
         rvzJAPJ0Nq3P6ylgJUVxbcz1KIUouEOunDzmmRHJXAU7enlixC00Vdd/shEEIFnH4bej
         VqCN6jPnx9xxrU5HWRmpDDH61229rF9pTHMa3G/blu9RvD4ubMKa3z9ZQQXbt7Q6GLwm
         vE9Nuq7HX/bIv4qLqMsXfYvyAd37/WHKyvKPEj0KyNHjoyGvyCKcj33fQ56gh949CeYL
         Odcg==
X-Forwarded-Encrypted: i=1; AL+hErH1zMPd+vFSz3VjhxoY0XjoJ2dRc2SLPwq3aF4yWRPZNt/yT3fjShobm4T1A8KrDlpx6cKC0U3V/86lWg==@lists.infradead.org
X-Gm-Message-State: APuU4Z/C2Aop4UA44imKse3V5m6gWP807KNz2LK0tnKiv1gRBdzQ6bdp
	O7lhpNSZp9++Nh3JfwTjpqlL76TFb5lgcYkRZTSOMsAIp9Uhz0yniOpGvNQElG9pzKZkrcDXqni
	LPc0ZfXsos2bByp/goPcZ0Udaqw+wNnsBu4XeaLCBdw==
X-Gm-Gg: AZFdTZfGtQa3v/neeJMAM2n2r+OzYAsuFXgzsxm17CZMpsBzkIOXQNPe1/ZQ124udZ1
	K0idWe2Tsm+CWsB/D6IgogVTAB6t/KB7aTbQkzDPm0si0EstDEhHu03P+bRrasmnmXPOhJ9KNn6
	twm3naN30s3NQl9cTjRuK7qDvMyJtjQkHBiHkOW7vWlhbVhuzgr588fJDtZWDDHTD8HPY/yRP5q
	/0OEuXx9pGAi6+uiYy0kiYzdHNhSDKbvwSRb1FnS49dEg2DZMqPkwUJETqaIdx6M1R+ShEXfi+k
	jc/Y4UHQ+m7aWbEPwMdie5RibAqHZr87rLNkbMSNJHckOHzxRyPSiHhCmK/4hXEl0pXUoxab4Yr
	zE6YKr862o5MS2AiRJlwhr4v35pL9YYY0yS1S90SaSWuIogFXmPDj3JyT35Q6B3xgUy1wafK00l
	QtqDxnRcGHrowXkF0gN0i3ZVuk4cHUlqzigAu+IZHZqMDJzjDz06xWOOH8jbFkJRNjXivm5duwN
	5qU7uUL/A==
X-Received: by 2002:a05:6402:4441:b0:6ba:139c:47b2 with SMTP id
 4fb4d7f45d1cf-6bcc11418b0mr1035877a12.25.1796380245078; Fri, 04 Dec 2026
 02:30:45 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261124-fastauto-v1-1-32ec8da5af04@exein.io> <20261128004417-GKB27669@kernel.org>
In-Reply-To: <20261128004417-GKB27669@kernel.org>
From: Thomas Roos <thomas@exein.io>
Date: Fri, 4 Dec 2026 11:30:34 +0100
X-Gm-Features: Aa3M54qJfB9efG0aMrxuhMaFfScR7rSbZ5zUCCzpGxskQhk-kIcXe9cxP3X1zV8
Message-ID: <CAPgnmdx7hmLp7pQXGBZpivEdpCkYvVEjoz6dusnO-7V7NYWm5A@mail.gmail.com>
Subject: Re: [PATCH] scsi: ufs: spacemit: k3: change to FASTAUTO before the
 FAST power mode
To: Yixun Lan <dlan@kernel.org>
Cc: linux-kernel@vger.kernel.org, "Martin K. Petersen" <mkp@kernel.org>, 
	Avri Altman <avri.altman@sandisk.com>, Aurelien Jarno <aurelien@aurel32.net>, 
	linux-riscv@lists.infradead.org, spacemit@lists.linux.dev, 
	"James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>, 
	Alim Akhtar <alim.akhtar@samsung.com>, Bart Van Assche <bvanassche@acm.org>, linux-scsi@vger.kernel.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_103046_902314_074B6BF7 
X-CRM114-Status: GOOD (  21.84  )
X-Spam-Score: -0.2 (/)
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
X-Spam-Status: No, score=-4.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

(Resending as plain text, the lists rejected the HTML version. Sorry for
the duplicate.)

Hi Yixun,

On Sat, Nov 28, 2026, Yixun Lan wrote:
> I actually do get report of this issue on YMTC UFS chip, but haven't seen
> problem with Kingston UFS chip

Good to know, that matches what I see. I only have the YMTC part here, so
I can't tell whether the FASTAUTO step is harmless on other devices.

> Vendor provide similar patch for this, but I'm rather skeptical on it
> as a proper fix and ask them to clarify with IP/UFS chip vendor..

Fair enough. I'd be glad to hear what they say. Could you keep me on Cc,
or forward their explanation? If it turns out to be a PHY setting rather
than the sequence, I'm happy to test that instead.

> FYI, I'd expect to see basic UFS patch merged first, then we can address
> this issue separately. Besides, I do have several boards on hand, but none
> of them shipped with YMTC UFS, so need someone to help reviewing and
> testing the patch.

Agreed. I can test anything on the CoM260 IFX with the YMTC
YMUS8B5TH1A1C1, both your series and later versions of this patch.

> I'd prefer it iterated as a separate patch on top of mine, thanks

OK, I'll keep it separate and rebase it on top of your series.

> Just curious, is "HS-G1 rate A" mode stable without this patch?
> or any specific change needed to change to this mode?

No. I re-tested today with plain v8 on 7.3.4, without this patch, and
limited the mode by editing the UFS_SPACEMIT_K3_LIMIT_* defines in
ufs-spacemit.h:

  HS-G3B x2 (default): link lost, PA_ERR 0x80000001 and DL_ERR
                       0x80004000/0x80001800/0x80005800 in a storm
  HS-G1A x2: link lost, DL_ERR 0x80000002/0x80000001/0x80002000,
                       PA_ERR 0x80000010
  HS-G1A x1: same as G1A x2

In all three cases the error handler does not recover the link and the
rootfs on UFS is never found. My statement in the commit message that
HS-G1A works came from an early bring-up with additional driver changes;
it does not hold for plain v8, and I'll fix the commit message in v2.

With this patch on top of v8 the link runs at HS-G3B x2 FAST with no UFS
errors, raw sequential reads at about 1 GiB/s, and a 256 MiB write and
read-back matches.

For what it's worth, the SpacemiT U-Boot on this board already brings the
link to HS-G3B x2 FAST before Linux starts, so the device itself is fine
at that mode.

Thanks,
Thomas

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
