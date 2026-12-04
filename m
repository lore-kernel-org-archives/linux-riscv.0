Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E08CA606A33E
	for <linux-riscv@archiver.kernel.org>; Fri,  4 Dec 2026 13:28:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=31nmp7Az;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NwO7qZdW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:Subject:To:From:
	MIME-Version:Date:Message-ID:Reply-To:Cc:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=otOequE4JvrvW7CxC89SYRXLDjwR5VZUxdaG3oQwQIU=; b=31nmp7Az1aUSBX0/yQvlydDEtD
	ufb/z7Lf5uezZjlD5FXACeAAfEm32cMv9mz4Uj/fAd/1uk9MCA6be57nVm2LYnrZlthit2WA6ak/s
	VcTywswq2MPzyblYRIbEs58kTGZu0bJxQmnHKAHMDzuKM1alaSN4mmLsJPhT5hQKxWg/STn+5OwvD
	guy+UQLSQFxlrwLv7BeAJ6+pFSpONGi4lyFWBpA7h9wdptwxaNtPkWuzxSo6yqKmRvPJNmIQtEj8U
	IFAnEmdWchcCTvVNXNvohB6GvT0mK4aHTqNj0KTmVQ56JE/FQh8TWui0ufvqpHY2HPRuNqLkawO41
	Hr8rqTqQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZTKA-00000000ORx-0Vax;
	Fri, 04 Dec 2026 13:27:42 +0000
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZTK5-00000000OMt-2Tdc
	for linux-riscv@lists.infradead.org;
	Fri, 04 Dec 2026 13:27:41 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796390856;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Ba8ezA97EsuuLbKsX+LdZ37dl9OwbWKfDbggl9fPm+c=;
	b=NwO7qZdWiwD0QBo2TDA41HOyBqQJcZTBhVl89dBxDsubH20VInE4RC8s6uzVK9opGBPu2g
	zC6/m1NT7g6g0iMouBw8nPr66tPGhrCKCwakYnVYuFRX0R0JZwTF4OuYxPtxVes012sTKT
	lbCH5uPDtPL+uc8DLhDJPz1McUDKhFY=
X-MC-Rep: binary re single
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-390-vKP_TmyTM8W9pZdM-FG0zg-1; Fri, 4 Dec 2026 13:27:31 +0000
X-MC-Unique: vKP_TmyTM8W9pZdM-FG0zg-1
X-Mimecast-MFC-AGG-ID: vKP_TmyTM8W9pZdM-FG0zg_1796390850
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4bb6bbc025aso9312815e9.3
        for <linux-riscv@lists.infradead.org>; Fri, 04 Dec 2026 05:27:31 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796390850; x=1796995650;
        h=content-transfer-encoding:content-type:in-reply-to:references
         :subject:to:from:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ba8ezA97EsuuLbKsX+LdZ37dl9OwbWKfDbggl9fPm+c=;
        b=Ud8+P1YfhTKwDPb3Qhv9j2pKp7r7EvXO7Bn0w8GIJ/lB3hbZ65QxTf0dfRIOQdedl/
         NCQc1OWcncnFcWG8bAS+rvCBqBRStT8muT4H9FtXrfJdVehq4bkLHO4HpMDRFtNGX0B2
         f05AsZ2EWHuxHFQWCUEHFY1x7CmDVRXVmyEY/2ylf+WiP7nhE74d4Gm+Fq+Yva+Uj0Dr
         oLEIUcywkQ34RrjfhJeY2wRQPDl7oBemBuzmLpQYSrUtniDTVemZlMF1Kvi5fov4fqHW
         oUO0j3CkxRjs3XjWAUTVgGS6rXrG3YuTHPqTTPdJk55zVXYEu+VD7dFa153dQnDh//EE
         vKQQ==
X-Forwarded-Encrypted: i=1; AL+hErE3okw/sWlIAH01p9VHq7D5ugccE8/a3U8piqmSiQWS92Z+2fQnTTvFYk4hEEyvb57usJxfq/3kOU/zbg==@lists.infradead.org
X-Gm-Message-State: APuU4Z/2qH7sSTey9s8aYB0/1otwZ+WuOGRH9wRlJ82ViG2YXeiA5aND
	1A+yIAdW+tE/pBK/Thzoakdg9SAV4CH6n/kcU4t9NBmKX1l1KZlA3vRWvy5snTDYKphAa0BLOhP
	d2F0h4Z7wZpQvOpRwzL90hBEj+XDWUIygyMt81b4IOPOcIV+V+NMItdwl9WNKjX/IS9tpwg==
X-Gm-Gg: AZFdTZfI1Jiqf2TM+/IpOlIk7n/EagJru+22JzgfyxSemTuMLXyL0fdMVztbNSSSoHC
	xXEm8l7JEmv8o2a2k+mDrqRhwn2gOF9fLra0+NTVuJ7OfwY37WB4bLva56UBEU/0f9HQQQ80bha
	t66ThAoa5C7lLUsg9Py4FcLMjS6veYQeS2/b8nv5A/Iy3fnnOUJCjvXcvwPc9Ky4j/cqt+vMKn9
	TGpzOb0mrpztBkyvt50XCgrVywA4YWZj7Oa2c2rzmXvaCHtPfZBW4u8F7JzyMitoLU8L4kJ50dZ
	KTedKj+qOmq1dNSIdikkG6JQ8EKjD+WrLoTtWFNvsCm+WWdikm8Z3O5+rYXWl6sfgyTE7JpVhr0
	lbM84lzpesDaIrd0m1ehc9JlvN7AvPaNTypsYbeBsrLRR1yQ82fkvWLx4ccdmib1Lg+o4XUOhrL
	AvARjizevW5Zllk8nNAPBDS0J8mMIKzceXYePmFrlD44iXRb4ytQyLuMCvnxL5SD89twruivbCU
	SSLKBXEpMsUdzzVJljea69zMNwlf8dUDqb/aPcpuCPimIzk2RLQtg==
X-Received: by 2002:a05:600d:1c:b0:4bb:e561:dda2 with SMTP id 5b1f17b1804b1-4bbeb8dda5emr30318325e9.23.1796390850533;
        Fri, 04 Dec 2026 05:27:30 -0800 (PST)
X-Received: by 2002:a05:600d:1c:b0:4bb:e561:dda2 with SMTP id 5b1f17b1804b1-4bbeb8dda5emr30317965e9.23.1796390850155;
        Fri, 04 Dec 2026 05:27:30 -0800 (PST)
Received: from [192.168.1.99] ([67.218.237.198])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17302b0d4sm5617290f8f.29.2026.12.04.05.27.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 05:27:29 -0800 (PST)
Message-ID: <2d47882e-8139-4b4e-a0a1-cec3ea949b3b@redhat.com>
Date: Fri, 4 Dec 2026 14:27:28 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: ipedrosa@redhat.com
To: Jiayu Du <duge1256@gmail.com>, srini@kernel.org, robh@kernel.org,
 krzk+dt@kernel.org, conor+dt@kernel.org, dlan@kernel.org,
 troy.mitchell@linux.spacemit.com, me@ziyao.cc, aurelien@aurel32.net,
 pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr,
 p.zabel@pengutronix.de, devicetree@vger.kernel.org,
 linux-riscv@lists.infradead.org, spacemit@lists.linux.dev,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 0/3] Add read-only SpacemiT K3 eFuse support
References: <20261129144250.3212056-1-duge1256@gmail.com>
 <619edf4b-b708-4f11-b5e9-03668e3a0c54@redhat.com>
 <5mpfpf72pgxpouinr2y77npdkudok3tdpdwtrsnq73fdi4hlg2@j5esbwqralqb>
In-Reply-To: <5mpfpf72pgxpouinr2y77npdkudok3tdpdwtrsnq73fdi4hlg2@j5esbwqralqb>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 6Y49eXk9u5BWNE9L8thDkBm7UIbBYCCzq3lPeKwy2nI_1796390850
X-Mimecast-Originator: redhat.com
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_052738_569687_0ABAE355 
X-CRM114-Status: GOOD (  10.10  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jiayu,

On 12/4/26 1:38 PM, Jiayu Du <duge1256@gmail.com> wrote:
> In the meantime, I'd be happy to send the current patches as an RFC,
> with that open question noted, so you can test them alongside the
> eFuse series. It would be great to work on this together.

Sounds great! An RFC works well for me, and please CC me when you post
it. I'll test it on the K3 Pico-ITX alongside the eFuse series and
share the results on the thread.

Thanks for the pointer to the downstream driver and the CFG bits
question as well. I'll take a look at that in the meantime.

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
