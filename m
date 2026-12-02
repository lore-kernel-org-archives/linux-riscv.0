Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44721606A322
	for <linux-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 03:29:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qDHQPAxJ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=KywDTBdu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:
	References:In-Reply-To:From:Mime-Version:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=NH010EnKyuOOc2/T9bXGQj/xPDuSsTwSSM5XbkX8plQ=; b=qDHQPAxJoTjwaY8zsJ/eyEi2cw
	9DinkWB58bSjSxYv8sisLgNExPRZtgfkX6VogJu9ffPOk2QnEmAeXRjDBNQIgxt07C2WkpGvF3cBW
	EB46CdTtsgVd8A9KxPa611vjRh21iDBGM8DR6wbKXwmqoPYgMq6HH9LdGwvX/55A3oWglHAIKQa8f
	hRPPROvjyhlWOMfYEjbzRW8HTSz3NAwfpWx4rV4yRtHh4B+P24yQuZ4l2uFey4bjIjDf5VM57kmx+
	jy7KUS4fxLn7bDF/2NrT+pJQVG6rqdg9Rw5R6csBkavpwBuzIDH+w5wCnbtJKESXtLgr4Bu5WiD78
	baAVnegA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYb2L-0000000A6Je-2zjr;
	Wed, 02 Dec 2026 03:29:41 +0000
Received: from mail-yx1-xb132.google.com ([2607:f8b0:4864:20::b132])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYb2J-0000000A6J7-0icI
	for linux-riscv@lists.infradead.org;
	Wed, 02 Dec 2026 03:29:41 +0000
Received: by mail-yx1-xb132.google.com with SMTP id 956f58d0204a3-67c6a0abc2eso13473537d50.0
        for <linux-riscv@lists.infradead.org>; Tue, 01 Dec 2026 19:29:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796182175; cv=none;
        d=google.com; s=arc-20260327;
        b=MRuORr8eBl47J8Fq1if+aEf/pPjU7Dz+p7lKS3UwXUz7X3/zYR/webti+o5TDUYxi1
         RxQzP+6yD+XWGs0lGiY9gMkYTuJM2uVgOBDoHQxcjHuDyzSA2DKKUgfyZNIPsCbalvAI
         UbLR2ip8vmbNuJtnArXopGD5Vf560K/s8TLf6tAwNLb02ICXBhK1rennCmI//px14kd9
         JjvgiS1m0wgcSZRS+LCeNSCFE3ZNdEknIvQIwBiI3EzCjHz1HI5/SdCtJOa389QjgBkr
         qG1AAFN0xLNyASpMyLX/2/NVF4aROLO8M0/IGTrS2tCHkqKurznZOs+xDf8KMSG6M3Rt
         C89A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:user-agent
         :references:in-reply-to:from:mime-version:dkim-signature;
        bh=iB7IOc3LxqkZzf3DgwWQFh1dTGj0FgvwC+98l9AIeyI=;
        fh=1rxohE3aLEK8KM422p+vyt/og2b2eIx4Ej64lu3rhq8=;
        b=KG+AmtY0y2SKJHURX5epxU4srTCm342J9Te1VbK8skrqtyMUppDAFjnvdAr0Rb3eyH
         xNcsboMDSFGfcQ3hOeJHCPLAzmdX45wbQjsOhCrTxm0KO1QtCUWq/42j96SyxHRmbTWR
         viYwVG/Q5sfrDIMm1eChRVoMmiOV8YUz9x3uThTdOCzSVz5EphOgDli18DCynbtoEInM
         I1djvNsepXtF+hKKEpZ5ZWjjhhLR770cfaA30nJC3Uwh1rbgJQ3hThCKU7K2kt0BW3Zt
         zgWnYiBZshlxWhJprKhgejja5eStHoUYrmGIHtOSvzUowL+RZr1Uw83dJh5JZYaqILL1
         iHBg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796182175; x=1796786975; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:user-agent:references:in-reply-to:from:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=iB7IOc3LxqkZzf3DgwWQFh1dTGj0FgvwC+98l9AIeyI=;
        b=KywDTBduFjYaVd9mfBGlss13wpXa+HNMPF8/k+Oa4iN82uZ9usj1U/S3A0/DyS08Iq
         IG7oqGRESEQyAfuKLdgHRvT4ISvKaRfbeCePM8wH8XJkH9ko4W7SHh9Hff6AON9Rzip8
         gh7xMLX5QLA87gTEm8E4E+izEGUfp7n/OVNFdkLjC1barI78yhTwcgDvYM/5ukMFZZni
         qvJqXftOrVXbbaHp0drtrdhucm9k4DrIwLGX+ZH+MLNiOsiF9XEONSrEsQkq/oIesuye
         G8sVuLEkudozeJVgNyEKHOUdNIHrSUHwpbJrWv9iJlIYbVmIA+568F2lmO8fT2QD61HL
         jtRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796182175; x=1796786975;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:user-agent:references:in-reply-to:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iB7IOc3LxqkZzf3DgwWQFh1dTGj0FgvwC+98l9AIeyI=;
        b=Js8AbyApXL6bHeCu3SFEifWuUBXWSe7chvr9s9UCIExa4+SAUYPUQOflu5kkoLvyp3
         lMZ8e1y7E62YQyxddDVMxjmbscnUgx751FpP6Lseu6/oSRN1fXK/GExKv3EmX1bKJ+Ed
         RrqeYMpsBdDJrBhQWqYT+61VswplGEWn8WvL9/1ImmIupUB+NagAb5nURSEm16T5WaPk
         Ih6bEs7MfYuOKHLX220Bfwy2N79Ym1BSCiUWQaxv1NTMe8cNx7Nqr17y7imAO44CbXEd
         fsiTGXbl3mKguZWJ7t0Y8D/uXXsekPuBAHqiAurYBA0lcqnGwGw4SICxQac8hlAulIFx
         n96w==
X-Forwarded-Encrypted: i=1; AL+hErEepBsvPrO2+Qzmiw/Q5pX4UF5DucMcdV/w+L3tECMh4YK7X4jSH4/sjQVvqw00UkfJrsxodAEGmCEgzA==@lists.infradead.org
X-Gm-Message-State: APuU4Z+37SFqoBDWHM+Ag0XbvzsdZzGFvOEAnxdOtvNKR6UZn30x6cHc
	dQysq8WVFyVHcW/VCyzFHFDPLxnctUddzIRjMv9yFb9PoC1jPBbuZ4bWimqN6IlVOAn3fLmZNjn
	tjyEI9Vjn8B2Z5nvH3NaF8HvxU38Z1nZrvMDm5Adv5w==
X-Gm-Gg: AZFdTZcNmLndnzu1hH4MS+7pgaUXaYIzjBtA5oH/WecrKIU3pU6Js6ropfgJ1cj80rf
	TUudpu4BzIPbnkOmt/iX2UNu0PdZvzruWRazbzVJ7Au+L92J8l8ewI3XWEbloQZL5i3E8t/KuwL
	R8+wgDXNPtIvZdnUGUOIc3JrwLq2fyUtU1T12hhmI6T9rdgaH48o49BNlDwhI7e7ayA4BY7oLzs
	QjnH9UbcaT3Gzlhgl+Lk+1YPvA12aYdnVzSES+QDsCy0lB0X0pIkSmyJ7wFxauO701rWTRnldxg
	hLFS9jburq3MPWik+SfVcVPDjtuGGsswaa0GU+Lp+etMFyWrPChFdtfBMdJEkQ0p4DWVscb2eV8
	EEGMnGmCtQUypwGsfkpqcMEvgYg2NWi2WNd5NGA==
X-Received: by 2002:a05:690c:3505:b0:8b4:d8f1:cc92 with SMTP id
 00721157ae682-8b5204bb88bmr140281087b3.60.1796182175115; Tue, 01 Dec 2026
 19:29:35 -0800 (PST)
Received: from 44278815321 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 1 Dec 2026 21:29:34 -0600
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Original-From: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
From: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
In-Reply-To: <0305b6b3-8292-4a4d-a473-dc26a39beca1@linux.dev>
References: <20261119120824.13969-13-zhangzhanpeng.jasper@bytedance.com>
 <20261119120824.13969-16-zhangzhanpeng.jasper@bytedance.com> <0305b6b3-8292-4a4d-a473-dc26a39beca1@linux.dev>
User-Agent: Mozilla Thunderbird
Date: Tue, 1 Dec 2026 21:29:34 -0600
X-Gm-Features: Aa3M54pYsggjxD4MnuK4XStoCyy70WYD52t0R12pUj2u0KmvwpQsbkCzTw6h-bQ
Message-ID: <CACnXVnc=j1CNvEcsq_1nrMyV+L-mfvg-AEh7=UHrS+wKRXnNVQ@mail.gmail.com>
Subject: Re: [PATCH v13 03/11] riscv: sse: mask events during shutdown and kexec
To: Clement Leger <clement.leger@linux.dev>
Cc: cuiyunhui@bytedance.com, atish.patra@linux.dev, peterz@infradead.org, 
	pjw@kernel.org, mingo@redhat.com, acme@kernel.org, namhyung@kernel.org, 
	mark.rutland@arm.com, alexander.shishkin@linux.intel.com, jolsa@kernel.org, 
	irogers@google.com, adrian.hunter@intel.com, james.clark@linaro.org, 
	will@kernel.org, tglx@kernel.org, corbet@lwn.net, rdunlap@infradead.org, 
	shuah@kernel.org, yuanzhu@bytedance.com, yang.susheng@zte.com.cn, 
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, 
	himanshu.chauhan@oss.qualcomm.com, alex@ghiti.fr, anup.patel@oss.qualcomm.com, 
	conor@kernel.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_192939_564781_22E03F64 
X-CRM114-Status: UNSURE (   4.71  )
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FORGED_MUA_MOZILLA,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgQ2zDqW1lbnQsCgpPbiAxMS8xOS8yNiA5OjQ0IFBNLCBDbGVtZW50IExlZ2VyIHdyb3RlOgoK
Pgo+IENhbiB5b3UgcGxlYXNlIGZhY3RvciB0aGF0IG91dCBpbiBhIHNpbmdsZSBmdW5jdGlvbiA/
IGJvdGggZnVuY3Rpb25zIGFyZQo+IGRvaW5nIHRoZSBleGFjdCBzYW1lIHRoaW5nLgo+ClRoYW5r
cy4gSW4gdjE0LCBtYWNoaW5lX2hhbHQoKSBhbmQgbWFjaGluZV9wb3dlcl9vZmYoKSBib3RoIGNh
bGwKcmlzY3Zfc2h1dGRvd24oKSwgd2hpY2ggbWFza3MgU1NFIGJlZm9yZSBwb3dlcmluZyBvZmYu
CgpUaGFua3MsClpoYW5wZW5nCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fXwpsaW51eC1yaXNjdiBtYWlsaW5nIGxpc3QKbGludXgtcmlzY3ZAbGlzdHMuaW5m
cmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xp
bnV4LXJpc2N2Cg==
