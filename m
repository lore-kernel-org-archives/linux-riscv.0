Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 274DA606A31A
	for <linux-riscv@archiver.kernel.org>; Fri, 11 Dec 2026 18:13:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QviIaEb2;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=qBV5hX0p
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:To:From:Subject:
	Cc:Message-Id:Date:Mime-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=RQ84jvQ6d9qnI2tnFgP55/I1a9OP3A4fr6fTN1Q+XIw=; b=QviIaEb24M0WFulxYVzk+mH62a
	dLp6s0A9ldoAIdCvu1qv/NZoe+eaIhhwp4U8Qsz/ekpMu9Qz+8GFiGSqnwzKmElW5Oi5c92E7Ixji
	ITzNRCCz7c0Qatyf6j7sr/zW8QpfFMfvI5Y44krcYiawNdFzQ3tSM7Hqbd2vZ8CZ/sKPSPe3R+OXf
	cmYgO4n8g8ueD9NjKWoxfmwxaXb7UCprJVvqL0gaExBEphSVaHxgoUI8ccIEEOw+V8lNuZ1j1XdCo
	Eu44jxc3sJULy08Q5w/UKRad0Fdzwt3QYuZAYKA3cfzo5B9rlB8eDV2ARsQ/jS/oNs3G2734nnCbh
	eV4Kfhpg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc57S-00000001ahG-2m41;
	Fri, 11 Dec 2026 18:13:22 +0000
Received: from mail-pl1-x636.google.com ([2607:f8b0:4864:20::636])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc57O-00000001afj-2T9A
	for linux-riscv@lists.infradead.org;
	Fri, 11 Dec 2026 18:13:21 +0000
Received: by mail-pl1-x636.google.com with SMTP id d9443c01a7336-2f03eeda984so7147535ad.2
        for <linux-riscv@lists.infradead.org>; Fri, 11 Dec 2026 10:13:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797012797; x=1797617597; darn=lists.infradead.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=MCOfG9ki+cMhpXmsZGj6AfW844sxz31EKmg/Taza5E0=;
        b=qBV5hX0pFrl3keVNvIHXagD0g1aP+hxnxewR2JNXRaYWT3UusVSrUdrZAYGxE9dDhT
         Ft6lxmLzkXo6Le/GL10SbtGdBHwSf84UGpzILjA4a/9rOBcBBl6gwZ/jQ3sqVL1VGe8N
         C/OsHCJp0rASiNIJcBQL8tlWv/WLAk0a1YmPspLBffHV9iAL+Y09tPBp7DJJ5oQ00nmr
         Ab5hyYdwMlpSV3OqtrTcXUN+LJEfUI+oq7brZ8Umv8KinzCcucxnm5XZQci0CEdDoS6U
         Bje21k1vzSxjZ5TiRjIWS3N8Ti6AbdK+3VeDH4CfBQShS/Wr0SgbYteX4FeNSbGOwjWW
         +Jvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797012797; x=1797617597;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MCOfG9ki+cMhpXmsZGj6AfW844sxz31EKmg/Taza5E0=;
        b=2qVJZu5S3wbQyApqGrA7mUMr5Z3cAzTa0F9byxqoe8F0q5zTpuNQBGDFVgN1tta3Bv
         NnfaXzMHdZXbBx50uBbb/gbFt59F9j/q6/IHpqmj/UNBsM6YFDaCPDicF7OSlkUUiwZj
         TNGsi/uS3rbR3K6tAkUnuBkflv2mgnA5p1mfh0ZVeO4yCzk5m1s5nABaVftDP2a4q6qz
         NPbcb2QSPVHZiTOhhm7BkS6DaOneXhXgPlFoS1CfRcKlF81XrW7mlRrHAGN3AUD5+kKb
         XhmTl3PNOXcZzFQi7mdTgxVZiQocxuYvV43JobAIkRhhtuVa7nSkFGFFtWDuqF0LuNZm
         NcHQ==
X-Forwarded-Encrypted: i=1; AL+hErFI3Ir4qN9GBWgzIc6eiLfBghXeoz7wp3aI4bTibW5wzzsgulurLX5xEirguw5BeoaAmaaCZz+CH9Lubw==@lists.infradead.org
X-Gm-Message-State: AB4q+uE+VaiZlw8m4BXBi9mBtJl7l6GYOGUxmL8qNIg+P9kmKIB7niFI
	URJ6eKuLvJ3p8ZEabMjqm4bbnbpPi4WeWIWsXP1vDPhPw1i8dT3CS2MituO1l2Qm8A==
X-Gm-Gg: AZFdTZdvzbRDoQh3VbAByNOOnjgBo6fL9p0yVMztMXroQKLhE+8/WKhqxmygeH4JUOG
	hNLdi4nWLOwkt4lhbOaUPCvD8l62zIjVQVXQzkGjY26aD1rd7IClZIpAORKyFxWd3RXIVfaE1Uw
	i/SSAJThITWDW5857XxTl+gcckZnjQibSIP1gAAvWz7SWXwFVV10YYFyJu2S90I+gOmz/JfiDjd
	8Y6/IFhFtlYPpb8iUjNeM2y49bDcyXq67fVfYNfoxGRoDmSqLGYUPzGqlKf/5gl6PR7hyKCUbVM
	dgINdg9GPhCjmKFrKrqHNh59IWcXXX2D8bTec8Uv5JfQ2DJff06Fd7lh13wbGcwKZTBwlSqI0rO
	FuTGSrsdYg3TWDanNdIuakmq4AW9h+5DWKnciS/M1fDjtir8tjGHFw4g4lNAXrfJl/f9mwWEywe
	ctJyMM45oeN2m2sBi2VJawQvtGFkiNabIxWiDI13A1qz8FE6T/QjrQ0cFJGt+pdirYlw6/iHsd+
	4jAqnCEvpJTelDsFqGJ7byIlltfT72gZVn2hR6/zK1dRNzGTrMQDhTSFFb98sKOQ2RqQgmTlcfT
	Q/16w0v2MlYCRqLwUfmYzDf+YqsoYiBijLoXoYxnKPIi3s5QI5y6PnqzWspN5T33mJNo7wTPR9v
	ftPBUeg4M8A==
X-Received: by 2002:a17:903:2b0c:b0:2f0:4ebf:84e5 with SMTP id d9443c01a7336-2f47bc42876mr39937765ad.45.1797012796141;
        Fri, 11 Dec 2026 10:13:16 -0800 (PST)
Received: from localhost (33.79.127.34.bc.googleusercontent.com. [34.127.79.33])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d8d0511sm23776465ad.5.2026.12.11.10.13.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 10:13:15 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Date: Fri, 11 Dec 2026 10:13:14 -0800
Message-Id: <DNI3VD8KKTYH.OUB0S41QAKTU@google.com>
Cc: "David Matlack" <dmatlack@google.com>, <kexec@lists.infradead.org>,
 <linux-kernel@vger.kernel.org>, <linux-kselftest@vger.kernel.org>,
 <linux-pci@vger.kernel.org>, <linux-riscv@lists.infradead.org>, "Albert Ou"
 <aou@eecs.berkeley.edu>, "Alexandre Ghiti" <alex@ghiti.fr>, "Alex
 Williamson" <alex@shazbot.org>, "Bjorn Helgaas" <bhelgaas@google.com>,
 "Jacob Pan" <jacob.pan@linux.microsoft.com>, "Jason Gunthorpe"
 <jgg@nvidia.com>, "Josh Hilke" <jrhilke@google.com>, "Lukas Wunner"
 <lukas@wunner.de>, "Mike Rapoport" <rppt@kernel.org>, "Palmer Dabbelt"
 <palmer@dabbelt.com>, "Parav Pandit" <parav@nvidia.com>, "Pasha Tatashin"
 <pasha.tatashin@soleen.com>, "Paul Walmsley" <pjw@kernel.org>, "Pranjal
 Shrivastava" <praan@google.com>, "Samiullah Khawaja" <skhawaja@google.com>,
 "Shuah Khan" <shuah@kernel.org>, "Vipin Sharma" <vipinsh@google.com>,
 "kexec" <kexec-bounces@lists.infradead.org>
Subject: Re: [PATCH 01/18] liveupdate: Export symbols needed by modules
From: "David Matlack" <dmatlack@google.com>
To: "Christoph Hellwig" <hch@infradead.org>, "Pratyush Yadav"
 <pratyush@kernel.org>
X-Mailer: aerc 0.21.0
References: <20261202003955.3607156-1-dmatlack@google.com>
 <20261202003955.3607156-2-dmatlack@google.com>
 <aw_GRSQ9qoLhShG4@infradead.org> <DNAF5ARP5PDX.U9IPGTUI5XB0@google.com>
 <axEgAvVcYmO606II@infradead.org> <2vxzzeumtyul.fsf@kernel.org>
 <axwgO_o0CmKt5Tiu@infradead.org>
In-Reply-To: <axwgO_o0CmKt5Tiu@infradead.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_101318_755360_4812ED0F 
X-CRM114-Status: GOOD (  14.17  )
X-Spam-Score: -17.6 (-----------------)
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
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri Dec 11, 2026 at 8:09 AM PST, Christoph Hellwig wrote:
> On Thu, Dec 03, 2026 at 10:58:26AM +0000, Pratyush Yadav wrote:
>> >> it, since that's how drivers like vfio-pci are expected to preserve
>> >
>> > The main concert is adding it without a real user, which is a complete
>> > no-go.  But even with a user like vfio-pci (which should have been part
>> > of the series) this looks dangerous enough to not be exported globally.
>> 
>> Why do you say it is dangerous? What's so bad with modules being able to
>> register with live update?
>
> That you can now persist arbitrary state for every piece of loadable
> code.  This includes every bit of malware.

For this series, I'll drop this patch in v2 and make the test driver
built-in instead, as drivers/pci/liveupdate_test.c behind a new
CONFIG_PCI_LIVEUPDATE_TEST option, so the selftests won't need any new
exports.

This patch is also part of the VFIO [1] and IOMMU [2] Live Update
series, where vfio-pci and iommufd need these exports. Is your
preference to use EXPORT_SYMBOL_FOR_MODULES() there?

On the concern itself, couldn't a malicious module that is already
loaded corrupt the next kernel with or without Live Update, e.g. by
modifying the kexec image in memory? And that is a broader attack
surface since it affects normal kexec (withou Live Update) as well.

[1] https://lore.kernel.org/kvm/20261102153656.1431701-1-vipinsh@google.com/
[2] https://lore.kernel.org/linux-iommu/20261123044949.3610702-1-skhawaja@google.com/

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
