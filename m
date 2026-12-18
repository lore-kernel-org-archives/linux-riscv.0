Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72EE9606A338
	for <linux-riscv@archiver.kernel.org>; Fri, 18 Dec 2026 11:04:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eFVnBLMh;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=n5Mlqaag;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ONZWZYFo;
	dkim=neutral header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=JP0KV0Lk;
	dkim=neutral header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ONZWZYFo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:References
	:In-Reply-To:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=t+IXKcnPjtNoMqx7YIDyQEAXXvcc/DQzY8i4MqbcunE=; b=eFVnBLMhM/GlK33ESysrkZVECD
	vWohJGhBQM2EgR37V+L7rfudNhpUJ6sgzpJdSBree3kNvf8zKiyT/X5NkpPR1yDU/GrXYIUbdagqQ
	mE3Z9aWWhUXB3WhoG3s6RJyJypeGmxY1Ecp3BwsiLh3Gruj3srIUTE8jDJjY4DVgoEjt43SgkG/PI
	ouksw0kNTfa8Blt7g69JGKKPKwSkxudRV080dfz9cnwSAFEGB2xCYYe6VttmagLw9Z/F+NSx+H8hx
	iQTPe2C/NxKlwo/Y36WtxaoGKs2yYSNVbG4PiJwhoCn59UkDfza1c5+TCh42in+xeaJA6AQ9L5/kr
	CoDJFmfg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeVlE-000000026qi-19ZG;
	Fri, 18 Dec 2026 11:04:28 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeVkd-000000026i9-2W7P
	for linux-riscv@bombadil.infradead.org;
	Fri, 18 Dec 2026 11:03:54 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Type:MIME-Version:Message-ID:
	Date:References:In-Reply-To:Subject:Cc:To:From:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=ZBcH8bXa33AUWVSElFxYY3DYUZ3HDvp1cNTNede1+cI=; b=n5Mlqaags7QZEo7Y1Jmb9AHP9t
	p9ZeBospeFKr2wQp6C5fmA7QqKPQhvAeO5drmsSjCeDp3djWzZxfQRYhIMSVm98pGSPyy504aj34F
	7rJWu9triC2lOBUE5uaHw+AcvAeiKA7oitXL/N5k/qQPF20+5HDroOOV5h8RpOWVm9L1j6RL/ZTCm
	UWMmnK5jUBgCdTodzULkw0y1K+L+K+gim+Eemo7EWh4JJ2iLtTv8oHdrGzSpQXKf7SdmAuZdvRxOD
	v20QfkFs+ZIVGQo/ZT7vtcGmT8lxNkkEI0HyuXXs+y5SpxrZHo2vleR8mL+lotwKI4x5IPbYGmotn
	m2dMKsMQ==;
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeVka-00000008T8k-3Zcc
	for linux-riscv@lists.infradead.org;
	Fri, 18 Dec 2026 11:03:50 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797591817;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=ZBcH8bXa33AUWVSElFxYY3DYUZ3HDvp1cNTNede1+cI=;
	b=ONZWZYFoEzbh4d8s3pB+SZjA20nTu3kfc3tYGsEuhFt1QqjfVNYxMl2eF1Y+oov7fFgxVn
	zMgccbeTr2qIlPda+XsKaDaqNi+/fYg+KFUWY8LFkhcUSluUI/EbEjHQKtYpPpLq3AJeB7
	CvFfniA/6CCLi/DU7g9jTLddiKb+2qI=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797591827;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=ZBcH8bXa33AUWVSElFxYY3DYUZ3HDvp1cNTNede1+cI=;
	b=JP0KV0LkA2x8oRDE4HrksqFuXigFlHp+AVEbGCfBuVGz1Icb8ZXN1abTK+cPPpzrnPE9j1
	51e9jgF4qSIWEId5b/p/3IE2x4lP/FmT66r+OHx5WzTPXd8kmXsDiyWRvF1gLj0D3zTQNJ
	0iO7oCZAUK5SfVb8McmTsLCLRFd1Ev8=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797591817;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=ZBcH8bXa33AUWVSElFxYY3DYUZ3HDvp1cNTNede1+cI=;
	b=ONZWZYFoEzbh4d8s3pB+SZjA20nTu3kfc3tYGsEuhFt1QqjfVNYxMl2eF1Y+oov7fFgxVn
	zMgccbeTr2qIlPda+XsKaDaqNi+/fYg+KFUWY8LFkhcUSluUI/EbEjHQKtYpPpLq3AJeB7
	CvFfniA/6CCLi/DU7g9jTLddiKb+2qI=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-434-0C8VQGI9NCe-eXHSrOW0NA-1; Fri, 18 Dec 2026 11:03:35 +0000
X-MC-Unique: 0C8VQGI9NCe-eXHSrOW0NA-1
X-Mimecast-MFC-AGG-ID: 0C8VQGI9NCe-eXHSrOW0NA_1797591814
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-4e3359d4d4eso1434240f8f.2
        for <linux-riscv@lists.infradead.org>; Fri, 18 Dec 2026 03:03:35 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797591814; x=1798196614;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZBcH8bXa33AUWVSElFxYY3DYUZ3HDvp1cNTNede1+cI=;
        b=T8DfwCQTCUU6o4g5NhPkCaIJU5ou7zatdPUqX5AwlbfT+gREQSDfC45kWgfPXyHF1C
         WKmYtxPgG3431lE8QZ+9lJ7QTJSWfyHMYqsFfB8Uw6jwWzNTjQbI+ZgVmh/nz67HuZ4U
         3HcUsuWQGzytIfV3EzSQqGdreOsQIZO+vxmQQ1U3Vb/BX5CcAclEKrJ7rxZ63bfUIv+8
         owTcURx5w5zs69HlNsXBFt1oVRhIen3WA15xbAF99iNd16XOqNe+pSeGtzJcM34iNQLE
         rN1/zYFlt7YjwLouQeAADRyI6dQKSKwNrIaFW6usJrhIJ6YWeYak3fpsqBJR3VpvWwfV
         6Few==
X-Forwarded-Encrypted: i=1; AL+hErFHybCJcU+aUN99ZRtMbgqPjys2uBr35hgZ7TcJzE0AniSwuwo6IJs/emEElvxA2KJOK1Ww6ZaUSeWRog==@lists.infradead.org
X-Gm-Message-State: AB4q+uEJwzEW1YUvSZkx5dveSRpJbImXic7wbsY9NSVm5MRKHn8ZFdzJ
	WSZtcKh1pWuWAf38sW18486yrWwZ9FIdI9FNLdaWwbcmSg5Q6CxXeZPbbIjLDakucSw/ZwvzFyX
	11uMrhirYtbBOHO0uLUAzLPQphdttdszZwVKkKilv/1VWuQFnflzgsrtm1VrKJH/x3Z0GSOLxWP
	mipoGZdvzXhz8jN/DREDL5EmSVGolOL0qHuBl54GOX1jXcw5lA5g9WkQ==
X-Gm-Gg: AZFdTZdfVoKvXvcanRO8oWs4M3e6yCzIL9IOBEmiCxtLuPAGhzNQ1MVJEcYixl6vsWA
	zmgYBmY8BVZYhsXhzb08XZ8e3eppKu26our+APAOgyL7dTykT+zsfDNVOnTmftWQ0/RV6YkW1OH
	BoI+YgijDHt7+Vz9JtiG/0MLEReD91vT3xgrmsWQFt+06vtQAYunlokdmgtCJ4W7BdayNhCRjYt
	4rRCqeNPEzuzWRmArGWAwUZP2ugctQLHt6toDMIpRKVrxJJLvgJTbh97Rz5btgCMQJaov0RohWk
	akT+ggQ2xE/m1jz93kb/9MYIAUk5U8Q3YjcuxG4NViwshwwA9/X90dMCRU7vKwOAP01WgzdoBWK
	YHddW/EogMpv2aooDr83cAhwtmsd0XOyE2bZ0PcMdnab0CL5xYdn8N5cCfmja6SM7owqzR0nif0
	uN6BbJr+jF0869nRJoGyJTQxYBw9HcSohGOhSgBLOTb338
X-Received: by 2002:a5d:5d0d:0:b0:4e4:a56d:1eb1 with SMTP id ffacd0b85a97d-4ec1ecd4c6cmr7456407f8f.28.1797591813895;
        Fri, 18 Dec 2026 03:03:33 -0800 (PST)
X-Received: by 2002:a5d:5d0d:0:b0:4e4:a56d:1eb1 with SMTP id ffacd0b85a97d-4ec1ecd4c6cmr7456350f8f.28.1797591813444;
        Fri, 18 Dec 2026 03:03:33 -0800 (PST)
Received: from vschneid-thinkpadt14sgen2i.remote.csb (213-44-135-146.abo.bbox.fr. [213.44.135.146])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c6f2sm17991796f8f.27.2026.12.18.03.03.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:03:33 -0800 (PST)
From: Valentin Schneider <vschneid@redhat.com>
To: Peter Zijlstra <peterz@infradead.org>, Ron Economos <re@w6rz.net>
Cc: Ruidong Tian <tianruidong@linux.alibaba.com>, mingo@redhat.com,
 juri.lelli@redhat.com, vincent.guittot@linaro.org,
 dietmar.eggemann@arm.com, rostedt@goodmis.org, bsegall@google.com,
 mgorman@suse.de, kprateek.nayak@amd.com, linux-kernel@vger.kernel.org,
 oliver.yang@linux.alibaba.com, Paul Walmsley <pjw@kernel.org>, Palmer
 Dabbelt <palmer@dabbelt.com>, Alexandre Ghiti <alex@ghiti.fr>,
 linux-riscv@lists.infradead.org
Subject: Re: [PATCH v2] sched: move stack_canary to the start of the
 randomizable region
In-Reply-To: <20261112153427.GV1779021@noisy.programming.kicks-ass.net>
References: <20260509035014.2220372-1-tianruidong@linux.alibaba.com>
 <20261106160730.GJ1779021@noisy.programming.kicks-ass.net>
 <xhsmhy0b2ntmh.mognet@vschneid-thinkpadt14sgen2i.remote.csb>
 <34f2ff11-8156-4c32-91dc-e4576807cf3b@w6rz.net>
 <20261112153427.GV1779021@noisy.programming.kicks-ass.net>
Date: Fri, 18 Dec 2026 12:03:32 +0100
Message-ID: <xhsmh4icaonp7.mognet@vschneid-thinkpadt14sgen2i.remote.csb>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: MCeFVXtpZA2T7JKa8UCtaI84uw_FU0rShae7PFKgcpM_1797591814
X-Mimecast-Originator: redhat.com
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_110348_918963_1D244961 
X-CRM114-Status: GOOD (  13.03  )
X-Spam-Score: -0.9 (/)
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
X-Spam-Status: No, score=-10.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/11/26 16:34, Peter Zijlstra wrote:
> On Thu, Nov 12, 2026 at 05:33:16AM -0800, Ron Economos wrote:
>
>> > 
>> > Not-signed-off-by: Ruidong Tian <tianruidong@linux.alibaba.com>
>
> Signed-off-by: Peter Zijlstra <peterz@infradead.org>
>
>> > Signed-off-by: Valentin Schneider <vschneid@redhat.com>
>> > ---
>
>> 
>> I'm seeing this build failure on RISC-V with gcc 16 and
>> CONFIG_SCHED_CLASS_EXT=y. The build does not fail with gcc 14. I've tested
>> the proposed patch with gcc 16 and it builds and boots (on real hardware)
>> just fine. So for what it's worth:
>> 
>> Tested-by: Ron Economos <re@w6rz.net>
>> 
>> Also re-adding the RISC-V folks.
>
> Hmm, they went walk-about? Do they need a re-sent? I'm thinking this out
> to perhaps go through their tree, given they're actually seeing the
> problem.

I stumbled on this going through my todolist; Ruidong, would you mind
submitting this as v3? Or if you're OK with giving your signed-off-by for
the changelog, I can go do that.

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
