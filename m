Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC49B606A682
	for <linux-riscv@archiver.kernel.org>; Mon, 28 Dec 2026 02:46:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sTP31VXw;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=D5fxNx1D
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:
	In-Reply-To:From:References:Mime-Version:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=6mXu1MflQnn7D6d0Bj5NPSkYm2fy53gHPq+FR9F+3cY=; b=sTP31VXwXPvSDUGrLbO6btgdAl
	vlZrMZsmuemmgmrM3v+6FjhDfEo7ofYJbaNOM98zgiv4hIiw7KJVJDCxa9eHO2nihN0ST9z/U3qQs
	ySHgf6k7MVmxtEw1osoXJArRNJR3D0SWoRXPd8cxfN9cHC4lKYWLkj1lLyzCEFGMybTbALq+nnbNc
	Ow9h17gGBbWgVvuMuSXujkKEV5x9TGNiCwGtGJyAskJjm/nSMuoD6U3xme1wwMSPpc0Yq0EFpvEgc
	fYW4r7dn9NXIef6merLKxbx0PES4dzUfR7WkGeLKCOliCrCWPnSSpTHxIiy9jY/0Jec44GTGeI/UT
	+a6c5JOA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi0kL-00000001TdR-2fxw;
	Mon, 28 Dec 2026 02:46:01 +0000
Received: from mail-yw1-x1134.google.com ([2607:f8b0:4864:20::1134])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi0kJ-00000001Td1-0OQ8
	for linux-riscv@lists.infradead.org;
	Mon, 28 Dec 2026 02:46:00 +0000
Received: by mail-yw1-x1134.google.com with SMTP id 00721157ae682-8b7a47e4595so44618727b3.0
        for <linux-riscv@lists.infradead.org>; Sun, 27 Dec 2026 18:45:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798425954; cv=none;
        d=google.com; s=arc-20260327;
        b=jMowF54TU+WAptT+eRYnoP/QUp/oj4TaXaPkXaiTtn+QrAh4WLUl8YjDVSCa9zH+hC
         u2gVB2eCCr1IL3Bi9xaz+46uKTd7NdXLauVzBUIvIKBr8XT+8phJnIzc91mluPMd95Ef
         X2eavxxZNTTfF9DfUShTOMRRtpqmUIkY9ujKHu/AixYedvUnrKTk4/hs4qbL+Vmmzll8
         HlcrAZphBSrLRvLzzFB0CCzv6fP1U4xfVu5gzfA8vrrE5pk6NM3u1kNJf9QpR0YL6eEy
         iy6Jyp3Ekj4AC4xVMazcJsTXz4IoEXGMM5lXkBKj7C08sv/wcVMmxOblZkrb2i1mVvVM
         vcww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:in-reply-to:from:references
         :user-agent:mime-version:dkim-signature;
        bh=+dZuhlSPdMRXcFQQlNozm6a5B+dZD0NvJKlyBabN4rk=;
        fh=nmO0/97Vx/0zzKB0eRxam5MWa6TDNYsP/RpBu9qUu8Y=;
        b=rARsAgm5zBeZABANdfgrrL+juJFi0ACFqOeFF+yYrlUZu4weavB5pc582D4zY42MrT
         isX9dvD2BgVBPeHGBVEiLQH5Vmhx/AyTXGybzSeBn8ZPtvNGJ55OzG1y/canAD13n6cC
         jqIuEp0KJQGJuxPYljzvVF/y8Rm8Pe9JAX5VWrKzHRvuDcWb06vzYqossaeUw6ZWSiiU
         K2hP4NCbG67OnKNyJUWUUEPL+tQXFB1i2kLj72RRTEbd+8IU8FsseE7sdHPKeGVxSQgo
         w9+lFZBTzgrgUfkLBm63KZLCDOWBM5CQPSpwo2Alnv7DzNqdlnROFOZ6kNZYJGKhBKja
         Kw3Q==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1798425954; x=1799030754; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:in-reply-to:from
         :references:user-agent:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+dZuhlSPdMRXcFQQlNozm6a5B+dZD0NvJKlyBabN4rk=;
        b=D5fxNx1DrZ3ROk2RCOKeTGoR+6bDvgvlqKGg4r6jmAAxB0mYML0rbKq2S6GNk0mRlw
         XzIhior+scqgbG2c8nJM+JZa9qnmBgi3e0RN1mEH3lwkTVTLH9mqWlGRPqSmXEeKMbb6
         luXTzwaL8wxJFOmTK0/2U81EoSw6BZgwi+tmlyIu/1oLR1qtYUCIq50G5sd7I81Cm6db
         08IXyCYX9e+BBlGGL6ehDQ8PBctlT89y+81hk/ZSZdBZt7+8rfH34Z/s5t3IkoWmnevw
         kt4zztoovRcgpCiBaRu2Ju5qB3esdg8bCnYFu5COZkiHPH4rl+KE7mt+NyRJD0C/9a52
         nAAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798425954; x=1799030754;
        h=content-type:cc:to:subject:message-id:date:in-reply-to:from
         :references:user-agent:mime-version:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+dZuhlSPdMRXcFQQlNozm6a5B+dZD0NvJKlyBabN4rk=;
        b=WOIFBQw4MUHrHcF15XBlm1CzJOV+u7gn5dGqAx5Um6RPU82HckxEWh8Pvn5qYWj6Nr
         gxPQgU9JN/xy3y1KEEjTlxb7L3TT8uRLSFbpgv8SuJFZ1jNmipwDEfwfCKp9opyqLJKT
         tpTTfzco31SB0we+6HmQd480n3IfHW0iyVwRzlGW3Fykq8+zOKtNgkg4ZY1d1yww3ZPh
         RFU63fw+Tv5AQx6L0MDnIH/KEDW4kP+16/KOXj62Guvt4fKDXXEYMxIYBQpuVYZkr+8H
         YXVn3+2x/X1zqw4qb8O5jg37uSBZwzEtAG0Vce7przAvI8jjnIHwNo2el+kAbAZCREE9
         O0jQ==
X-Forwarded-Encrypted: i=1; AL+hErHvDv1dPRWq3dgS83DIxnYovNj8e4Mh5DPfKM5VGpi/DMkRvfSbc8KXocAncWvT1XmpngTtoZO4jSiRCQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uEmziRwof26/gzfC0/IhGbnsV1SMZCR04BQG3TfjhpHbXd3taMZ
	gvsWm3giNBUX1CqcQZhO3FR/KMJPdaGD0jtiSRMyt845qqXlUFzKZTWgrUcES1gyeGIsh8LA4I0
	RvOZyKfKjaGF2DhFkPSnu13r7eIWtEMgD0rYxnA4RCA==
X-Gm-Gg: AZFdTZd53zIzjCq9RrC5LmOSBkopebp/01kzq428Qsxc/ZbfD4aXK697qFykPhABa+n
	C/+ab3daxjcpHZU1AccPzx76ZB1NgUMuqZTf/eKB2opnjDj9zEvypUnF5aLmuasRGuM6Bw3rFDQ
	KGPcHHygJmM4kzKAK2fMvZlKrxSkhBgBRfIhZxBy85Za1Qb34Y19PJDQ6p1O6GdisQYKz6KXhBd
	JAGdeRsXhQV9rCaUEKZW6vxP3FjbojmWPPOrDqid3kKCKH3unaqA8I0P7eBwcZ7fcEjDaL8dyNl
	77Q4p7wvB/piynLhoGT06fYfax400O7bQQObcDMzkwa2M0qTbwPWpuNDhj4R60slc7LEoKDd7CY
	lSYYWb7kMZf3OsinVOoj7zDmwSS5ehPoEezod7UWJZ8lYu+aDfbpwzB23
X-Received: by 2002:a05:690c:39a:b0:895:8474:3c6f with SMTP id
 00721157ae682-8b918f754eamr64838627b3.0.1798425953874; Sun, 27 Dec 2026
 18:45:53 -0800 (PST)
Received: from 44278815321 named unknown by gmailapi.google.com with HTTPREST;
 Sun, 27 Dec 2026 18:45:52 -0800
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
User-Agent: Mozilla Thunderbird
X-Original-From: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
References: <CAJF2gTQmcdFODc2Z+6ehR7TEYeKSUX2f37aSqBN1TzPooy38RA@mail.gmail.com>
 <20261226083806.1182153-1-tan.hu@zte.com.cn>
From: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
In-Reply-To: <20261226083806.1182153-1-tan.hu@zte.com.cn>
Date: Sun, 27 Dec 2026 18:45:52 -0800
X-Gm-Features: Aa3M54r_H717rz3D2Dtue6ETX7Al_So8fTyjMSYp3e0wSf6cVP_Nb5k64GEpssQ
Message-ID: <CACnXVnfYK-pV9CJcUc-1-is7BFq1PeZV6KtM_7U5hfhx1ctG2Q@mail.gmail.com>
Subject: Re: [PATCH v3] iommu/riscv: Use 32-bit MMIO accesses for 64-bit registers
To: tan.hu@zte.com.cn, guoren@kernel.org
Cc: alex@ghiti.fr, aou@eecs.berkeley.edu, cuiyunhui@bytedance.com, 
	dai.hualiang@zte.com.cn, david.laight.linux@gmail.com, he.yilin@zte.com.cn, 
	iommu@lists.linux.dev, jia.yunxiang@zte.com.cn, jin.qi@zte.com.cn, 
	joro@8bytes.org, li.hao305@sanechips.com.cn, linux-kernel@vger.kernel.org, 
	linux-riscv@lists.infradead.org, liu.qingtao2@zte.com.cn, 
	liu.wenhong35@zte.com.cn, lv.yating@zte.com.cn, palmer@dabbelt.com, 
	pjw@kernel.org, robin.murphy@arm.com, song.yuna@zte.com.cn, 
	tomasz.jeznach@linux.dev, wangruikang@iscas.ac.cn, will@kernel.org, 
	wu.yong11@sanechips.com.cn, xue.lei1@zte.com.cn, ye.zhihao1@zte.com.cn, 
	yuanzhu@bytedance.com, zhang.cheng35@zte.com.cn, zhu.chaomin@sanechips.com.cn, 
	zong.li@sifive.com
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_184559_307808_E1F5865E 
X-CRM114-Status: UNSURE (   6.81  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: 0.2 (/)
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FORGED_MUA_MOZILLA,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Tan,

On 12/26/26 4:37 PM, tan.hu@zte.com.cn wrote:
> [...]
>
> 4. "Registers that are 64-bit wide may be accessed using either a 32-bit or a 64-bit access."
>
> According to the specification, 4-byte atomic access is mandatory for hardware, but hardware
> is not required to support accessing an 8-byte register through two 4-byte accesses which would
> require additional design to ensure correct semantics.
I disagree with this interpretation.

Section 7.1 of the ratified RISC-V IOMMU specification explicitly permits
software to access 64-bit registers using 32-bit accesses. Chapter 6
further describes how software can perform two individual 4-byte
accesses while respecting the register side-effect semantics.

Furthermore, since you referred to Ved's clarification, please also
consider his other comment in the very same issue [1]:

 > It also requires naturally aligned 32b accesses to a 64b register to
 > support RV32 implementations.

If you accept Ved's interpretation that hardware must support naturally
aligned 64-bit accesses, you should equally accept his clarification
regarding 32-bit accesses.

The specification makes no distinction between RV32 and RV64 regarding
the permission to perform 32-bit accesses to 64-bit registers.

Could you point out which specific register access sequence in this
patch violates the register semantics defined by the specification?

If there are hardware implementations that cannot correctly handle
architecturally permitted 32-bit access sequences, please share the
details, including any relevant hardware errata, so we can discuss
how best to support them.

[1]
https://github.com/riscv-non-isa/riscv-iommu/issues/765#issuecomment-4799890318

Regards,
Zhanpeng

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
