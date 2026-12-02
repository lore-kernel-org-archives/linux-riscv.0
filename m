Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08675606A32C
	for <linux-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 03:35:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=i+eUCD+/;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=iKXKd2QD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:
	References:Mime-Version:In-Reply-To:From:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=elCgCCFgheYF79iqH7dYveRFLJtcoGzuaS9Jb2cRnx0=; b=i+eUCD+/KerXP1JCqAHZXEJ7c+
	x8ulrZrObBjqdU8rLu8CJEA9wupynkryZ6JMmyFdlbG6c7kI/qidzz5ib/xuhwppzbLw+w8ZoSf6f
	+bGPZUkcRh2sd70yykFu2YQtDn105gyTUwb1G5jGoxg3MXhaORGcatwp24TeESDCVczD8mJErnypP
	sf/Ch3aE6oVcxNiyYePsP7/bpX7qEbpxX/kXSpk85bSnb92p720hXmQ9ALAQm+hUEKMxXIvKTd38y
	bil7MWkMrNM9MaMtjMkXHL/Oj2Nj2vKn7Gk/CqqkpsC5hgFtjph7KhMDndFalNeh+aXSj35qwV4pl
	Fhb+2fKA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYb7c-0000000A6td-1pKv;
	Wed, 02 Dec 2026 03:35:08 +0000
Received: from mail-yw1-x1130.google.com ([2607:f8b0:4864:20::1130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYb7Z-0000000A6sI-2gqA
	for linux-riscv@lists.infradead.org;
	Wed, 02 Dec 2026 03:35:07 +0000
Received: by mail-yw1-x1130.google.com with SMTP id 00721157ae682-8b51389f58cso138434197b3.3
        for <linux-riscv@lists.infradead.org>; Tue, 01 Dec 2026 19:35:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796182504; cv=none;
        d=google.com; s=arc-20260327;
        b=jS5i3AiWEYRQ+AqM6fgOK15dONP4FrIHpFzik8ZXqD+Pd9euH5FJm6f8LDnrjJA+rs
         sZD5mXA9ePWexoIlHDyr1bCsk9A9vBhjeNo39pVUAQt/8+3+S31Jqr9y9QEv7hL7n1WO
         ah4e6sHlw+1uCB47NaBShZqNArawtiELYHs46jKtaYyaUahC45sp77S2uVnibd8a2KBr
         3cbAItCQ1ji3qsdxEzXmyGqaCOVoY5mm28DtQmR4+l6t36Ftb5UAUeAcx9fD7aK0NMvD
         D30OjCi9We01tl3yTVqV5MoJjNIQMXFHVyoC6nGKlJuhvTwlOpX+nu76jcj15iol6zNo
         4K3Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:references
         :mime-version:in-reply-to:from:dkim-signature;
        bh=jrrb6jRg+5Zynk3jdCbcwPMVfjicfYja0XXA0Qox9Ro=;
        fh=hSNszOkrFp5oiDJPRipVsnnT5+HJezztoMoeQ1DH44I=;
        b=cdf8IGCfPkfRMpCGFgk27/N0h5XEqNbg2XZqqi0v+3g2DNefvH0tV2SUkUer1y6Qm7
         WJv6ok51Br5NcNlzAaXhvrKo+dsrEkjSb2XBC2jQan9c9K+of5RH73hu24ZzVCjOspv8
         ksOm8rlB8h+m/ZuF1pPlz4rNJNVp9lsWfWqwUm6idU3+wdijrtjSR6rhaYsSs+fqoL6k
         v7Jgokddn98QL/GhX5QSY/SWK9hZ801CODheYWPlf6xuDBBcDp7KjSv04i3/E5vPH04D
         FUx39dQT+6mxfKzM3lWvpXSaY3GXnXgbD5Ny4k0GXtpQPUM7G8/3B8MqsEBz15c8UqCB
         Dqag==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796182504; x=1796787304; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:mime-version:in-reply-to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jrrb6jRg+5Zynk3jdCbcwPMVfjicfYja0XXA0Qox9Ro=;
        b=iKXKd2QD+aVDtVUsdfqXwbA3ZDKW9lMvYdOnbtPFw5TVQX6Oe3S/gQhJA8a9htrkjg
         53LHu2IbMS06igO6MQMmWd/jlzA5uvmD/tzbviZoDNeBeakyMfyFv9A47MruJEZyvuvU
         i1tbH7hmI9Kj0eyADRV2Hmv4Kwr5ePlSw+RNm485W5rJwZJlrgFFn3hDWq/ZzutGrort
         +hOulbuDDiL4u75+STXBxYEkLn6aJi94QkupsOSky4cZ5ok3CJ2/HTl1rubdxzt7DRpB
         5E4p132+sHSbw/HPdTDAtU5RZQ8FXuEpXxKq9i4ZCaSl0K2Cg7J9AGuxR7yLoB+qddbU
         2DuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796182504; x=1796787304;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:mime-version:in-reply-to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jrrb6jRg+5Zynk3jdCbcwPMVfjicfYja0XXA0Qox9Ro=;
        b=s4dHHgWPa4xOsAM5E+2LcF+wU4U5xrq1munAeTZESHkONQBCMW+EMbs0ceasuEDFGM
         OXz9b3Ti853zZOV0uKLvJ7lTTqDcBP0D+rYhB58sffAZFFWR71BeV+hyg2BhcScqoOD6
         exNmAYjOGoZxZpJAYjtYq5J2YY84UHYHwLxve7aF5knFAXJapZ5Qqx5YnsCBalU/XXYP
         /co4oOHN33X8Z92HnLVP5ZAcLWa9ay4KYz+CCoIEL5NEr2rBaFBm9+lvyxzooJEEME+Y
         ktkbctB8e6U2LE8hVXlTWI9sCDkQkHvBu2tWFC1UI1AqQ/jOwoEamVk/ksS/96ctJdq7
         eNNA==
X-Forwarded-Encrypted: i=1; AL+hErHU41ZjApqv/BtMqqiLey8CWas/V1sXlShvJhvWXMQHiVOo+EGmfgpq2UmG7TG0hSdZPIfbW2QgIlP5KQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z97VuVuRo21iSHxKEsefWQ7QdllnHELlvkYwxpVeE2n4RGbS34v
	PQTdPmGHXqHKCNfDhuzJNLpLnOg0AhcqN8prLEeYmAczLCu5U14Ls7Ozq7q8uTVd0kct9Y7b7zW
	VsEUTM7sYcQJ5WYPymP3hlwJc5X2WNMIs/eVOX5Z+zA==
X-Gm-Gg: AZFdTZeSpMLEj1RaCvaYXUKuZxxbisQt7L59TTCkYkV5naS6K7+k0IRpENWQmntfZEB
	o0BHCEIvGprDwmpnH2wm+0TMAS44ZalO/dxZZwCav+VNGLDqY+sYz17JkAbyVP99WFpNbuPbC32
	61jbwMyCkhgxQAhQEquWavguGWniL2TvaNQOiONHqzNUAUdxUK9m/a9GpgPJgxf9UaqW6fJVBQc
	FA/skjP/sUc1inaciF7aGZ68WrNYq/g/Y5pQQNKIaiwUHTteZDDViPvF3Ps/0wigfI7z+oT+phN
	HrqMetNtA3JaK0LEKHYIV+EWyb1HqpDDShUBPJCXPH8BmruO2vtkWcacESvBoBfgRyMCWQF4j3G
	STguAVA1W+/inm3YYiT0L3OI7PlwNT0jTGPI=
X-Received: by 2002:a05:690c:e3f3:b0:8b5:633a:d5ac with SMTP id
 00721157ae682-8b5633ad6b9mr96961567b3.94.1796182504195; Tue, 01 Dec 2026
 19:35:04 -0800 (PST)
Received: from 44278815321 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 1 Dec 2026 21:35:03 -0600
From: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
In-Reply-To: <69a099c3-082e-43b8-82f5-122d32df5eff@linux.dev>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261119120824.13969-13-zhangzhanpeng.jasper@bytedance.com>
 <20261119120824.13969-19-zhangzhanpeng.jasper@bytedance.com> <69a099c3-082e-43b8-82f5-122d32df5eff@linux.dev>
Date: Tue, 1 Dec 2026 21:35:03 -0600
X-Gm-Features: Aa3M54pQLKVOwp4EmEnJcuz13pWfpfTDtqJBCvIyW2mYBcDRiuqmFzhBgJjKt6M
Message-ID: <CACnXVnfdFzyqsMCkrAMvuQmMPMFP6LuAwoRBREg6SKpnyBhBOA@mail.gmail.com>
Subject: Re: [PATCH v13 06/11] riscv: enable NMI-safe lockdep irqflags tracking
To: Clement Leger <clement.leger@linux.dev>
Cc: pjw <pjw@kernel.org>, palmer <palmer@dabbelt.com>, aou <aou@eecs.berkeley.edu>, 
	alex <alex@ghiti.fr>, "himanshu.chauhan" <himanshu.chauhan@oss.qualcomm.com>, 
	conor <conor@kernel.org>, "anup.patel" <anup.patel@oss.qualcomm.com>, cuiyunhui@bytedance.com, 
	"atish.patra" <atish.patra@linux.dev>, peterz <peterz@infradead.org>, mingo <mingo@redhat.com>, 
	acme <acme@kernel.org>, namhyung <namhyung@kernel.org>, 
	"mark.rutland" <mark.rutland@arm.com>, 
	"alexander.shishkin" <alexander.shishkin@linux.intel.com>, jolsa <jolsa@kernel.org>, 
	irogers <irogers@google.com>, "adrian.hunter" <adrian.hunter@intel.com>, 
	"james.clark" <james.clark@linaro.org>, will <will@kernel.org>, tglx <tglx@kernel.org>, 
	corbet <corbet@lwn.net>, rdunlap <rdunlap@infradead.org>, shuah <shuah@kernel.org>, 
	yuanzhu@bytedance.com, "yang.susheng" <yang.susheng@zte.com.cn>, 
	linux-riscv <linux-riscv@lists.infradead.org>, 
	linux-kernel <linux-kernel@vger.kernel.org>, 
	linux-perf-users <linux-perf-users@vger.kernel.org>, linux-doc <linux-doc@vger.kernel.org>, 
	linux-kselftest <linux-kselftest@vger.kernel.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_193505_682976_D6EF94B0 
X-CRM114-Status: UNSURE (   4.82  )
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-3.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgQ2zDqW1lbnQsCgo+IE5vdCBzdXJlIGlmIGl0IHdhcyBhbHJlYWR5IHN1Z2dlc3RlZCBidXQg
SSB3b3VsZCBmb2xkIHRoYXQgaW4gdGhlIGNvbW1pdAo+IGFkZGluZyBTU0UgaXRzZWxmLgoKQWdy
ZWVkLiBJJ3ZlIGZvbGRlZCB0aGlzIGludG8gcGF0Y2ggMiBmb3IgdjE0LCBzbyB0aGUgU1NFIGVu
dHJ5IHVzZXMKTk1JLXNhZmUgaXJxZmxhZ3MgdHJhY2tpbmcgZnJvbSB0aGUgc3RhcnQuCgpUaGFu
a3MsClpoYW5wZW5nCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fXwpsaW51eC1yaXNjdiBtYWlsaW5nIGxpc3QKbGludXgtcmlzY3ZAbGlzdHMuaW5mcmFkZWFk
Lm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXJp
c2N2Cg==
