Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57FFD606A31D
	for <linux-riscv@archiver.kernel.org>; Sat, 12 Dec 2026 17:01:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=avNHeZZb;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=pigmoral.tech header.i=@pigmoral.tech header.a=rsa-sha256 header.s=zmail header.b=QZ705aOX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:Cc:To:From:
	Subject:Message-Id:Date:Mime-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=It3b9HOur6IA1Y4PqsVDV6tme/bvKcDViWXLu1pond8=; b=avNHeZZbEKVBVUC2hFqoVrWxTI
	x0H3r6KDPWujIp502TZYGt187ykeeTsZS8J+2btibH2A+glEudyLd9A8DmvaJZc/JSapb5YHcnjRe
	DQPspXAOsc2qu1X3pITO8923sypQuXwu5mwwBs3fl71uS77I2JCGItuygFEv2xwUT+6qD/lcrdldC
	e691FOdBhfXNEt5g/g+2evtBejW7FypyLD+1zOVWldMVI/1VMACOaBiFdP7uj+37EoRNzNR/MsrKi
	4pcYBahwwQHF3dI7Rn+0SeSD5tq4sLNtLfR3CTrsriVkkZduF4+XPKbDGFDDSoguIBtRMmAVFmaC3
	/ldHBxBg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcQT4-00000003LaC-3cFl;
	Sat, 12 Dec 2026 17:01:06 +0000
Received: from sender5-op-o15.zoho.com ([165.173.182.15])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcQT1-00000003LYD-1MIF
	for linux-riscv@lists.infradead.org;
	Sat, 12 Dec 2026 17:01:05 +0000
ARC-Seal: i=1; a=rsa-sha256; t=1797094727; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=LpuD8XHAD2HpCT9JI7qCMsswMJ+JX6vkU8XxfkQcI8td2YxlG7Yst875yGgPOHfIRiYVoN+yzWVGmdSohgH5kFySyWsrXFjAwf5t7sgUScKKX9OGIjs/aRd36iionqNB6znj8oMJwZtYFukxZky8lO7Ve3QEV6CpNbH7kTK7Exk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797094727; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=z8sGtf3eoOGuVF54Hop/yV63y5ekAFiirJybDGxTHuQ=; 
	b=XyEMLxn0FS7unqYt8Fmj/BF1/mt2RApSxxSuNo6qei/GKmwKiDa9Nd7SHRbQhWrCA/iW3rdh3rrYZdICfyTjLcaoFQl7zanztRUqpKCdN4KgQUR+2+Cos13X4g0B6btDzBcUfqIaf4ixrEngZXnqXq+LLqyqzqC4joB5i7p04l4=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=pigmoral.tech;
	spf=pass  smtp.mailfrom=junhui.liu@pigmoral.tech;
	dmarc=pass header.from=<junhui.liu@pigmoral.tech>
DKIM-Signature: a=rsa-sha256; b=QZ705aOXIoe4Z4ZDXLjBodc771BGvhGhUyZjsxfftLVpAkQnRGDQLXsmrksMQlpm4k658rWPa5xNdSRSyVP5aECWIjKmGCdpLGtrtMXZkLMT10lgYsxpsz1jVLbQxGEdeTrVVOPnsHEd4veiBcDt3c0mEmko+DNtE4GlWz5SI6Y=; c=relaxed/relaxed; s=zmail; d=pigmoral.tech; v=1; bh=z8sGtf3eoOGuVF54Hop/yV63y5ekAFiirJybDGxTHuQ=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797094724642806.730746768663;
	Sat, 12 Dec 2026 08:58:44 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Date: Sun, 13 Dec 2026 00:58:35 +0800
Message-Id: <DNIWWR161JUA.3ERM361S3S0A8@pigmoral.tech>
Subject: Re: [PATCH RFC] riscv: dts: spacemit: k3: Disable the ACLINT SSWI
 node
From: "Junhui Liu" <junhui.liu@pigmoral.tech>
To: "Guodong Xu" <guodong.xu@oss.qualcomm.com>, "Yixun Lan"
 <dlan@kernel.org>
Cc: "Junhui Liu" <junhui.liu@pigmoral.tech>, "Anup Patel"
 <anup@brainfault.org>, "Troy Mitchell" <troy.mitchell@linux.spacemit.com>,
 "Rob Herring" <robh@kernel.org>, "Krzysztof Kozlowski"
 <krzk+dt@kernel.org>, "Conor Dooley" <conor+dt@kernel.org>, "Paul Walmsley"
 <pjw@kernel.org>, "Palmer Dabbelt" <palmer@dabbelt.com>, "Albert Ou"
 <aou@eecs.berkeley.edu>, "Alexandre Ghiti" <alex@ghiti.fr>,
 <devicetree@vger.kernel.org>, <linux-riscv@lists.infradead.org>,
 <spacemit@lists.linux.dev>, <linux-kernel@vger.kernel.org>
X-Mailer: aerc 0.22.0
References: <20261204-k3-dts-sswi-disable-v1-1-a852d915128f@oss.qualcomm.com> <DNCX31CXPHLC.37WA7PGMYW1Q4@pigmoral.tech> <dae3d6cf369264b2aff9defe3089cb0b.guodong.xu@oss.qualcomm.com> <20261207072305-GKD107080@kernel.org> <20261207074256-GKA170650@kernel.org> <dba6329fd1dcab98dc8b60f6317db599.guodong.xu@oss.qualcomm.com>
In-Reply-To: <dba6329fd1dcab98dc8b60f6317db599.guodong.xu@oss.qualcomm.com>
X-ZohoMailClient: External
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_090103_760649_8C658079 
X-CRM114-Status: GOOD (  13.77  )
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
X-Spam-Status: No, score=-4.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Guodong,

On Sat Dec 12, 2026 at 2:34 PM CST, Guodong Xu wrote:
> Hi Yixun,
>
> On Mon, 7 Dec 2026 07:42:56 +0000, Yixun Lan wrote:
>> On 07:23 Mon 07 Dec     , Yixun Lan wrote:
>>> hi Guodong,
>>>
>> ..
>>> > >> +			status = "disabled";
>>> I'd suggest to set as "reserved" status which mean it should not be enabled,
>>> and can you add a brief comment for it? To let people know why we are doing 
>>> like this
>
> Thanks for the review. Will do in v2: "reserved", with a comment.
>
>>> This approach could also apply to aclint_mswi and aclint_mtimer, which are
>>> not used.
>>>
>> Correct myself, aclint_mtimer is still used by opensbi, so keep it.
>
> According to Junhui, aclint_mswi is used by OpenSBI too. His commit
> cc6371a7f519 [1] says:
>
>   "MSWI and MTIMER for machine-level firmware such as OpenSBI, and SSWI
>   for supervisor software interrupts."
>
> and his cover has this OpenSBI log [2]:
>
>   Platform IPI Device         : aclint-mswi
>   Platform Timer Device       : aclint-mtimer @ 24000000Hz
>
> OpenSBI skips a node whose status is not "okay". Would you mind if I
> keep both as they are in v2?

I checked this with OpenSBI on K3 Pico-ITX, with both M-mode IMSIC and
ACLINT MSWI enabled in the DT. OpenSBI reports:

  Platform IPI Device         : aia-imsic

IMSIC can provide M-mode IPIs, making MSWI redundant in this
configuration, similar to SSWI in S-mode. 

So I think it is okay to mark MSWI as "reserved" as well, using IMSIC
for IPIs in both M-mode and S-mode. MTIMER should remain enabled.

>
> [1] https://lore.kernel.org/r/20260918-k3-aclint-v3-6-cf4fd4050e14@pigmoral.tech
> [2] https://lore.kernel.org/r/20260918-k3-aclint-v3-0-cf4fd4050e14@pigmoral.tech
>
> Guodong

-- 
Best regards,
Junhui Liu


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
