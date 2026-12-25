Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6146606A31F
	for <linux-riscv@archiver.kernel.org>; Fri, 25 Dec 2026 04:42:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eOQoAZkq;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=WpLnRt4B
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:
	References:From:In-Reply-To:Mime-Version:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=6GrdFxAMxswytyHeOvCh5WGw9AJpOno6mlNfC6FyITM=; b=eOQoAZkqdOguv4Kliw2oOUmwEa
	jVOu8BeldpwLdpYSdnHVbd10wtnBNyeDIO4SAV/ZPxyGLieyetVw4EtTb4oz+ageln8nsF7qcnLPe
	oGdyBJD/Jgig37ktbpClkc8q448AJjxnTHRml1hik4la8E/ZO7X95IEnk+v3Bdx/38w6f0O5Qa1mF
	af3YB+NhelXEmIyE2wzw3LXSQbmpFmBEywLpebJyDydAcUtYeRk2f/Hq4WuKVTJyq6oSkufFVuE1Z
	G9n81yuXXgJx3suDIs96IEvmnsnhd4PiWdos+5YXToZRN2t4DR63NjmiIZ2/TD1jcoK/WnctAwblT
	8wDqyiJA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgx8W-0000000G00c-3OlC;
	Fri, 25 Dec 2026 04:42:37 +0000
Received: from mail-yw1-x1135.google.com ([2607:f8b0:4864:20::1135])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgx8D-0000000FzoW-1OcQ
	for linux-riscv@lists.infradead.org;
	Fri, 25 Dec 2026 04:42:18 +0000
Received: by mail-yw1-x1135.google.com with SMTP id 00721157ae682-8b8fd3018cbso29443407b3.3
        for <linux-riscv@lists.infradead.org>; Thu, 24 Dec 2026 20:42:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798173732; cv=none;
        d=google.com; s=arc-20260327;
        b=SJ4iODkNK2bWa7KMnKw5LQWVZA55NENqKQF6HHsMjZ6GqngkAH4vTLhxGu5WBmhXva
         VBBnm2IRUUy9sY11o0h7aMsYiQBxU/zP+nsFupiTlh1JppzhnRALCwlCofDqiemer9PL
         UH6yJo99Jr1MrFml+dXrXRGjNConXimsCH3huU/erdJVZ/hsEgZoHTJkW4kZNbXbDAPD
         bo/RleaEa7FXc7S1rjXEyAcL/6CB4If+U9w5zHHa0s8R0pCzC+kjO/H3aLiIKxUeJbF/
         /moljzjbRoP3u66N4vZ6At8fjseqN6FEgPYMykCg8WiZCVTUtg55dkSN2laFV2O21sNW
         F/mg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:references:user-agent:from
         :in-reply-to:mime-version:dkim-signature;
        bh=n7gk8ZyYQpholxuh3dIlBHgj55sPaS0tqUSScmXqy+M=;
        fh=tODWl6ipqrjZLOxC418jBtufNwS/2SA84Xn5ARFUDKU=;
        b=lpoyceXu4Q6iYgmGt+jycAiPQNgrzCVa5T9RTtwlkl6ia/BdSdLztXNv2nj54i/8+S
         rR1rrCY/+6CToMYtDVN+H0iyJOA/TGj5hy2162/nJgR3GWL5ky1RRbcdWy4OYF0lCse9
         gntuBcJfxMTWIggkJ00l/9ahbI1iCXOshX0+/EQMlm9EPKw6BoZhlj0KGClfTii0xUTs
         +DpJROMmiEW/+5UkQT4mDDNUob/u1SY+BOoN7sj+onrnr5OIxqYZwUXXw6Ew/i/jYAeE
         sZ3CrxT0+17bt80VDnUpHZaoyd7pzB733TFUwCr+pMQi+LLAi3fd1mQmXgoAwnjKuKmX
         4pAg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1798173732; x=1798778532; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:references:user-agent
         :from:in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=n7gk8ZyYQpholxuh3dIlBHgj55sPaS0tqUSScmXqy+M=;
        b=WpLnRt4BJOt+rfIfWJclDQz2F3Mf4lQhC5pY5bHTEZMvjwdjrTbuNAa08WBtnlBjeA
         SHpPJUFpc9fEBPTDRgxlvNKASrQNhTwhbY6g1UahSw+e+issx/f4TZosnmNP2NsE+E/I
         NW8+unr4NRSp5Ja3cneyUf+EpRouPmtVJdOLjf3oZchZPwTGk9YtNoykk32g3JQ/IriM
         1QmKPTi4V8ljQzvb0P25VswoQtC0BeMjCWdGz60NhzZbxsaeGf4iOOqDiJvSiynUQHcn
         BOIPImamsrmazVi3WHk7YsUztRqkCTXHdrgr0Jnn46pw5pOQIJdMVwcpp+dHWrKgZnJS
         R8Vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798173732; x=1798778532;
        h=content-type:cc:to:subject:message-id:date:references:user-agent
         :from:in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=n7gk8ZyYQpholxuh3dIlBHgj55sPaS0tqUSScmXqy+M=;
        b=hFfKXLnQGcpecFlR8y/vauxVeR24m/5R3zf+35bXSlXusoEz0DhNa3Rhm4o68DALmG
         Zu+UcHXdyOSfDoxgHFpYZVN9kPCBBGZ8V8nRYJI+vKEIOvWZ1PCaUEtcbb9y7lhQKfha
         cjO2xt5Pl5jT1ACelf73gCEK+F9HU3gn/V2xHEfm8Uu8GMMGgtA5UEfbV4how8oKR4Sd
         BhvNtSFfoDouzcyOi3isrJVoTM7b2qaEsz+DISuHPjda60yMzfBrlZbAQ762eyKRD7Y7
         f/YJDkG7pb9XdanIFpeJ2NIk37s+8Wy118ZSLjBIo0H2SLjdWY+iQoUbHvzgT3q51FMn
         +TZQ==
X-Forwarded-Encrypted: i=1; AL+hErG5qa7N9dOXa02fyZ8+f9kFDL6HE+4t/DdvJeyjfbhRdh4q9vtezOZ13n/AJdvlGnG2CjDUWXkwRO2sZA==@lists.infradead.org
X-Gm-Message-State: AB4q+uEGN+KqNG7xSnNLwYWOnnng4w3gkO623a+5M5ziRxn/HqmBU44+
	8oTvRv1DTpSrMtGcVRdixQHxo3hSPcJfBzybCqm7Z68E7J7uTiMJ2tYismqfxoIis3IOkyNHNV+
	P/OMiZmYpbLD/0ORWL7GZppXR+1FYqYjbJwk20nUjaQ==
X-Gm-Gg: AZFdTZdRfVbTwq3VsnmZkdMMgIJVKmlQPRhu/5KWIVfREj+3vB0Opg58Fo77o/91cGL
	DeYYZ+MkNhnoa8f0GBX42PY6H/04VO/yYJblpn6fnzjnQiR9GlfrU9oR0l0dOoUep3UuUkE3oXG
	FS6v3T3jsCcCK6qc5eSuBow28kgMXwu/iPTYxaAmmnxN6XtcpAjF6BxoiF9URFklLvLhoAWhJmY
	wQyAl09MXNN5yLgUMpWQsyG3qnaJFpOHLyvR/7b5xufs1IkLRQs4b3VtwbGbm2d6eY5U4bY/vkq
	c8qsh5oBBrS+CDyOtRQC84DBmY8cT68roabq0p8ppXG5QFXLx0gSJaGMcvun6b6UcqaLot78FjH
	VeHXxVYsRyed73RyWY6iq470bh/6P+8kgYzSxd2YP9RLoJ+cdTED55LT5ev1Sk0vaCpGkoWcc3f
	jXkA==
X-Received: by 2002:a05:690c:6d84:b0:8b4:cd96:e2e1 with SMTP id
 00721157ae682-8b91913da69mr35142037b3.3.1798173732037; Thu, 24 Dec 2026
 20:42:12 -0800 (PST)
Received: from 44278815321 named unknown by gmailapi.google.com with HTTPREST;
 Thu, 24 Dec 2026 23:42:11 -0500
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
In-Reply-To: <20261225112620890x98Udt9o-aXVkltI85Ttz@zte.com.cn>
X-Original-From: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
From: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
User-Agent: Mozilla Thunderbird
References: <20261225112620890x98Udt9o-aXVkltI85Ttz@zte.com.cn>
Date: Thu, 24 Dec 2026 23:42:11 -0500
X-Gm-Features: Aa3M54rZc9RDLkdB4-zqLsxOVWG4WPk7UmJ2BLqtlU-NEMEK7zzdagqYL1GCaQI
Message-ID: <CACnXVnc+UYAzmA8BVLh0-yOv_tWiZyVXabMd=uQDBXgQcD=VTg@mail.gmail.com>
Subject: Re: [PATCH v3] iommu/riscv: Use 32-bit MMIO accesses for 64-bit registers
To: zhang.cheng35@zte.com.cn
Cc: guoren@kernel.org, robin.murphy@arm.com, pjw@kernel.org, 
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	david.laight.linux@gmail.com, wangruikang@iscas.ac.cn, zong.li@sifive.com, 
	cuiyunhui@bytedance.com, yuanzhu@bytedance.com, iommu@lists.linux.dev, 
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
	tomasz.jeznach@linux.dev, joro@8bytes.org, will@kernel.org, 
	zhu.chaomin@sanechips.com.cn, li.hao305@sanechips.com.cn, 
	wu.yong11@sanechips.com.cn, tan.hu@zte.com.cn, jia.yunxiang@zte.com.cn, 
	dai.hualiang@zte.com.cn, liu.wenhong35@zte.com.cn, xue.lei1@zte.com.cn, 
	jin.qi@zte.com.cn, liu.qingtao2@zte.com.cn, ye.zhihao1@zte.com.cn, 
	lv.yating@zte.com.cn, he.yilin@zte.com.cn, song.yuna@zte.com.cn
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_204217_403834_A0FEF071 
X-CRM114-Status: GOOD (  10.85  )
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
X-Spam-Status: No, score=-9.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FORGED_MUA_MOZILLA,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Cheng,

Thanks for your feedback.

> Why does the patch remove 64-bit access ? We suggest that adding two 32-bit
> accesses support as an optional workaround while preserving the existing 64-bit
> access, rather than removing them.
>
The ratified RISC-V IOMMU specification [1] is the authoritative source
of architectural requirements and should take precedence over any
subsequent interpretations.

Chapter 6 explicitly states:

 > Whether an 8-byte access to an IOMMU register is single-copy atomic is
 > UNSPECIFIED.

Section 7.1 also explicitly permits software to access 64-bit registers
using 32-bit accesses. As Ved pointed out in [2], the choice of access
width belongs to software.

 From a driver perspective, correctness must take precedence over potential
performance optimizations. The generic driver should remain correct under
the minimum guarantees provided by the ratified specification.

 > The two 32-bit accesses should be a KCONFIG option or vendor specific
 > switch. ARM added a workaround for two 32-bit accesses rather than
 > removing native 64-bit access [3].

The ARM example you referenced addresses a specific hardware erratum.

I would also like to clarify that this patch adopts an access mechanism
explicitly defined by the ratified specification. I therefore do not
consider it an erratum workaround.

We have already discussed this extensively in previous review rounds
[4][5]. In fact, my v1 patch included the Kconfig option you suggested.
It was subsequently dropped following community feedback in favor of a
common access mechanism suitable for a generic kernel.

As previously discussed, the affected registers are primarily accessed
during initialization and configuration, outside performance-critical
paths.

Given this, what concrete benefit would justify maintaining two separate
MMIO access paths in the generic driver?

If you have observed any functional or performance regressions with v3,
please share your comparative test results.

I believe the current approach provides a reasonable compatibility
baseline for the generic driver. You are certainly welcome to submit a
follow-up optimization for native 64-bit accesses on top of this
baseline if there is a measurable benefit on your hardware.

[1] https://docs.riscv.org/reference/iommu/
[2]
https://github.com/riscv-non-isa/riscv-iommu/issues/765#issuecomment-4742941894
[3] https://lore.kernel.org/all/20200715070649.18733-3-tn@semihalf.com/
[4]
https://lore.kernel.org/linux-riscv/20260615064855.90316-1-zhangzhanpeng.jasper@bytedance.com/T/
[5]
https://lore.kernel.org/linux-riscv/20260713122903.9458-1-zhangzhanpeng.jasper@bytedance.com/T/

Regards,
Zhanpeng

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
