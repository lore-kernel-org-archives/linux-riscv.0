Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBA48606A31A
	for <linux-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 03:49:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YPpGZgWq;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=Xj7JK96i
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:
	References:Mime-Version:In-Reply-To:From:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=Iv/7uK24lMW1ToLi0cEQeMrL0ybLBMEZ9oFYotZpeYY=; b=YPpGZgWq1tdnXvVgPvHiac4oxU
	b2u3wtMBJf5t8kCvsTVarSIiImoU+H2UKmwWtajlETOswmRMuXS/ulaxk/SaUkC9LEClbB2yhR5K/
	QfBww3TQSuAT/eUdNdC+G/c05SsPKdrpXCpaXLt+h9gyQdz5gxqJivxbW/mv53DIG0rUVF7PiNlCn
	pI3zUViNS+7cMK9gCs01R7q34SADQkSZdWY0t0RCHRG0eEhfjo/7bJ0SVv9fYV2zVgAePHYuwjRQC
	OoPIqmNmabxfycX1TnxVIJITh0x5/YXNDZQP5zbPCRvU/X8ABG0qdKVEmFYbz/enqUlaebkPQTD+Q
	WfOkaIfg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYbL7-0000000A8Le-2y2I;
	Wed, 02 Dec 2026 03:49:05 +0000
Received: from mail-yw1-x1135.google.com ([2607:f8b0:4864:20::1135])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYbL4-0000000A8Km-2MXM
	for linux-riscv@lists.infradead.org;
	Wed, 02 Dec 2026 03:49:04 +0000
Received: by mail-yw1-x1135.google.com with SMTP id 00721157ae682-8b3402105b9so90984927b3.0
        for <linux-riscv@lists.infradead.org>; Tue, 01 Dec 2026 19:49:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796183341; cv=none;
        d=google.com; s=arc-20260327;
        b=i0Y0PX9BmgnIZn4E2h7P39CUdr4zcaHujupCjbEBt4UHwXXX4Zj4dTWSL7otuDROA3
         7k70saaYthvHlMRglp1YNstnlGT6s8hWrNvoupGd1YoFRy9+wFcpR9U1gh9cKYSqaUVu
         raEXLcw8okxaRVksSa5EDF8bvDExfSYNpJOFBMf+zZWa4Whq42etx3CTePtflpTl+3Hz
         305vrBDCOfak6oPcMLxOY/VVaDhW5NQNEalkUfQiAU7MVxDMBsasPRvx+8P5uD0bZT5T
         +oe8zmH+WRxZgO9xKSpIRLeIbcMVoDOLhzMZhK7sYUtOdKKGVpHpSPkf82gGtLpey0kk
         nldA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:references:mime-version:in-reply-to
         :user-agent:from:dkim-signature;
        bh=Yv7vuCNVjJfwZvjd8TCCfAI+iwXnGHf5gRJgCY0U6oc=;
        fh=Dx1ry8xvlIl97pT+HkX9ZV4sX76MVpaa3wG9ld+E7xc=;
        b=NKsiaxTLsEKMK/83kh85ZPFOIHizsvuKlES6ADoLhGSLizqTa8oJcB3m9Q1qJAW7t3
         9bAEREuQwGzmMFVK116aB+4rO7SXeNgOLBveQFkpLyqI0wTP8TqPZKbAz5rIyMAZQFdf
         SSnN285YcEjxxCeHT6OXccT3IsHmKoXnj/M1B6Ivd04KB9/ioKbRz55kPCgnVmmZLJH4
         enb2V0cQXMLm5aP893sffiPL2NrmULGMRt4IxQQwndvMwjxF/p2KT/8HNxJxu7i/rPQ2
         QryfUhLPBhsDRvDUztZeA34rUCeQfSQ3kPKBoVYRpdcTKYUMxo0+TKuLni3iwDf0kfV2
         J4gQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796183341; x=1796788141; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:references:mime-version
         :in-reply-to:user-agent:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Yv7vuCNVjJfwZvjd8TCCfAI+iwXnGHf5gRJgCY0U6oc=;
        b=Xj7JK96iIimJP5DItUWt5ncwqRkfnM+8/TkVpSquALGp6B2DVdb0FL9KIXL/mBSA+Y
         nkcrmb6Djh9GN2wkMNQJTW2wzcz8/4O8b6V6jg0JMkMAD+npe76JCsARc4uBf/7vLwGe
         8F5YDNEytuJlICD1+D6cdR8vO4B7EVWuTkyIolHH7TSUsCdc2aH8pEl2/Wslp7CPYvZL
         VcXrGH1MVr7sS/cppO45S1mo9dbgkY06ZNdub/TKsZs5/KiIx/SYQq/CfZTX9/eA5I3q
         4e9r5GsBOGGpcprTlQTr15YMD4seZQVmFx09He32Ke5isixxdLO9w7w71yaQK7H6fWF9
         6XTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796183341; x=1796788141;
        h=content-type:cc:to:subject:message-id:date:references:mime-version
         :in-reply-to:user-agent:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Yv7vuCNVjJfwZvjd8TCCfAI+iwXnGHf5gRJgCY0U6oc=;
        b=ykUcLDCpQsUrdm9Znm0YiD91ftiyfrKC2HPJWN4MldQM0zE2xMvzePfCowgFHSkfXM
         Qyp6Xqzi+ijMFoHZrnkGd025s0WUj6rgOoh1+8ph+PmL1jyFXOjOh5J2P/t3RKnaWveU
         eiikKkxUw/pb6jFjDxjjMhA//EsRa68QcCakLHGQGgq/HWbrfa2b0nRREiZtaFqRbIc0
         Dd10It/1L8c7NlzIuvIglody3Hj71gNhXb+21aRUORbgEvTiY/N8HT3N4pWXv+I8rnp3
         kZqEj9btH5AxOvGN0RtyOiY+hWHta+A95n2HucwD+ktVE6mcI9cnATFiXhr4djYArdfl
         h74g==
X-Forwarded-Encrypted: i=1; AL+hErHJFF6rIqpsEIhm2c+nABesagkqnZ1hVbbsgqnKfjVlyefGnK71ZF/ISivu3zfkpQA/TLVffDW7cTGZFA==@lists.infradead.org
X-Gm-Message-State: APuU4Z+C6HJfJc9sIhyK7SfY7/fXShTSDT+A4dbTIGTAygEC6/fUVt/N
	RnNUdLq54hp08zGo5D1rzc+ciX21sq5tpnbbWYw2G2o+OtMyJN5UABRfFTydMKLix9JMh16jYOm
	0oMA3yqGMb9Bd4cnzt29PCt6FgpD6LKiQzAQTBfqXiA==
X-Gm-Gg: AZFdTZdDXuSMEwaLLX8MTnmNDYcQBuqxTdrLzqnRLhj13/gThOwPwAZ77Ji/lWue0CC
	tAsrg6baPdHfMODQV5ufH52OObm1U+t1ZVred/nFnUIG1FBXS5FOwHq6HsBGq/E7S0UjV2X2sQT
	azo+MnvXOFT5AHmK0vG7P4zCO0eQhnL4nLiw6eZaQOZa63yemGTNZOhrfIa1e1Ku1MG+evHW/xy
	xvp+8LgyqesranITn5KKVFO+wj5m12b+qdhmuzvgbTJn32ZbsQ2GbTyWjkpAHd36MB9lRmKjqYm
	U1b11LLYB3kgilOzRQBQ8VimlC6QJ/yVdX4Z1aJiPCF8rjbiaTq8YwtRsuzOt1/pKE6u35Ph357
	CzVFJgYOSy+DfZe4yjZRdA8OQP7evk1R5UlM=
X-Received: by 2002:a05:690c:9a8f:b0:8b5:942b:135d with SMTP id
 00721157ae682-8b5942b15cemr76722667b3.58.1796183341268; Tue, 01 Dec 2026
 19:49:01 -0800 (PST)
Received: from 44278815321 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 1 Dec 2026 21:49:00 -0600
From: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
User-Agent: Mozilla Thunderbird
X-Original-From: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
In-Reply-To: <20261119120824.13969-13-zhangzhanpeng.jasper@bytedance.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261119120824.13969-13-zhangzhanpeng.jasper@bytedance.com>
Date: Tue, 1 Dec 2026 21:48:59 -0600
X-Gm-Features: Aa3M54o_WTgpanL-dLuISYpJN9bpyu8qbiQw_ZanTdHMLyGH7DTKrMHf2mkfilc
Message-ID: <CACnXVneq7iv-apbzhTsUotqqOFq9R7Paj4KCYpabJ2fUfvpJMA@mail.gmail.com>
Subject: Re: [PATCH v13 00/11] riscv: add SBI Supervisor Software Events support
To: pjw@kernel.org, himanshu.chauhan@oss.qualcomm.com, 
	Clement Leger <clement.leger@linux.dev>
Cc: cuiyunhui@bytedance.com, atish.patra@linux.dev, peterz@infradead.org, 
	mingo@redhat.com, acme@kernel.org, namhyung@kernel.org, mark.rutland@arm.com, 
	alexander.shishkin@linux.intel.com, jolsa@kernel.org, irogers@google.com, 
	adrian.hunter@intel.com, james.clark@linaro.org, will@kernel.org, 
	tglx@kernel.org, corbet@lwn.net, rdunlap@infradead.org, shuah@kernel.org, 
	yuanzhu@bytedance.com, yang.susheng@zte.com.cn, 
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, 
	alex@ghiti.fr, conor@kernel.org, anup.patel@oss.qualcomm.com
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_194902_791572_2DC3B3AE 
X-CRM114-Status: UNSURE (   4.14  )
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FORGED_MUA_MOZILLA,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi all,

I went through the Sashiko reports for v13. Most appear to be false
positives after checking the relevant code paths. I've addressed the
following findings in v14:

- v13 02/11: Keep a valid task pointer available during nested SSE
   entry [1].
- v13 07/11: Validate the starting kernel frame, fix function graph
   unwinding, and share the user address-space checks between FP
   callchains and DWARF stack copies [2].

Thanks,
Zhanpeng

[1]
https://sashiko.dev/#/patchset/20261119120824.13969-13-zhangzhanpeng.jasper%40bytedance.com?part=2
[2]
https://sashiko.dev/#/patchset/20261119120824.13969-13-zhangzhanpeng.jasper%40bytedance.com?part=7

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
