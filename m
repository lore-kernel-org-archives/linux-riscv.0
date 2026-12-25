Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1C64606A31A
	for <linux-riscv@archiver.kernel.org>; Fri, 25 Dec 2026 12:40:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ccb3UMjq;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=Lfro0LDD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+wdFisqRKPpcgqiheBIOCNDDZ6XvTOzDCB7ixxeDo0M=; b=Ccb3UMjq3J319+hFsWGaXm56ef
	5AI29CyF58dGRmr+jQnYuKjdmZs6CQ5gQPCCR6U21HGz166TE6/pTQHsDoU3sMsxGK1ojW9Uxcy0m
	87+417DPik1ewJwMf7x8g3g8RgOX5zddWLWocq77xpZCGUGbm4GEZwuEeviLa7GfBrdFBPekAH4d5
	nybPQXx0TFN8TQVOB8JZI2TdISxZm+h0QVyg475+5vpJ8BnkbfRyKso9QoJn3HEMocyq+VTP1opV/
	9qZq8/x2JWpuHLsO9lEyd5Yhlsxk2IBthPhQwMXOpl+y/8DCGGYYVow3M8Rru+EdNEUYYxBJHp2oE
	0RzKtE8Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh4ar-0000000GNLB-3SyY;
	Fri, 25 Dec 2026 12:40:21 +0000
Received: from mail-pf1-x433.google.com ([2607:f8b0:4864:20::433])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh4ap-0000000GNKT-1lDf
	for linux-riscv@lists.infradead.org;
	Fri, 25 Dec 2026 12:40:20 +0000
Received: by mail-pf1-x433.google.com with SMTP id d2e1a72fcca58-8b2f59de176so2538305b3a.2
        for <linux-riscv@lists.infradead.org>; Fri, 25 Dec 2026 04:40:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1798202416; x=1798807216; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=unMk09uC8Utg8NT5LjZhzchFKz0aua/u9yUvT/JXWBU=;
        b=Lfro0LDD6G5THAljcYL42SrIYGsLKCXJWrKpEwtTAJtDHTKrkrwXFEG/zDUAsWaD57
         sF+pwKFCrsVIuUtSD0RtJxqqiehOd/5p/HMt7lERqj+NdzBHaIa04kO/72HamvQlLAZR
         pN6EmpcN1kztqXhr+3flZKY50msfzje/znyPrMfZ2JpAVMnyutg6NzYqyx5bp/d1tk2w
         VbZ9sidaX272i77IhoxNyVjHoCHqF8A2GV7TPbwpdD2w+hV4Y/CCFWP7LWHjufWYu3hd
         xswuo2jGfUDiJjiP3hWbJy80W/CwylLYVVZXDwJ3b1Ws6khv7XTfDFd0ISfo0GY3whT+
         4TuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798202416; x=1798807216;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=unMk09uC8Utg8NT5LjZhzchFKz0aua/u9yUvT/JXWBU=;
        b=Lhjj5qP+bODZnm8azHIwze77oZ/M4fwQLgXnIOdg/9VguSgG1Vbl+saZMwBgjvFmk3
         83SLA55b+rfHfS5+0zKzutr/NBnuWrlz/lUKfBCfG/5SWwyOawC/zYNy5xdW0050Fm7v
         ryePDISNp9V/n6AmJW4bAlIMHpnVKSPko3NJQKVrcg+ZPQZip/3R7C74nkz71pHCFPPb
         3i2ONasWNK9XaahF7v6nRqG8D30xRL8XF5NMO3lsRYNvJqjv5Q3ExqXkFXX1cBIvqP/e
         4w+pqMPJu4qg5atOlE73uxPJ4qBI1t4C5IXjs7wvVAGry381iVxbHgvjfT2O8jfPSkoy
         AMqA==
X-Gm-Message-State: AB4q+uGvvh79eqx9cedFF/9aC/UHE2/JNCQWYBdFSCbYbxLBdckPWDZF
	UlVIAKH3gETnkbn/VE2H+PCWiVKKLOxKM45j64W5VQD9J/NDLW+TOkDR3ETq2+2Ib0o=
X-Gm-Gg: AZFdTZfk2r5lQF/g4wX1d+y9eC+YDMuIJKXzl5WnD2rUor3mMGKuv8zKv+gGOTAcN3t
	UBQWo1hJ5AOoLRlwslaXMxkv8y6aNCR/231IWwLddoYtjtYVBLNDFfASu8RT7gzGrIXSh123OkS
	8ZrPqC2oNbbVyM6uEQ5kNjpVXvs7AJTFHTjOaPz/CfVF0fNkReirjVr7qGRlFJAFzWJ0ZdLEmfi
	6iCyFzHKCPn/lQNFcJt/dRYDLO8lMUhT0eGJciyroiE2zdqUSGQ9d1RnSHzvQajgxgD/RK8DKji
	fWfPSVVWSg87gHmHhHvkYz6u/A4LdBkSdPs89AKdIsuDiMJ+kUuTmdzcHzVHrTZ53xQQBUDj6PV
	qkysRkyLkHody5CGAKZPEEMnQKS4W3N1WAKU4eCi3KP1iLwFovTHDxjrv94DTOtVocMJlB0MZGw
	/lDX61bZ8ZFog621tStbFfclrpXp4fdya3c5vD+BDgal2xy7d7obp+6a4olf7Qk0GR/rbaQSK3d
	U+Q+tpXQszKG2f9vXOIdaoNHdTYT7rDzkvdm7THgbshOnOvv3bpD3R3opDAZWGy2rQt5BqS1iV2
	JW2ApRqUi+tP5dRNr9HlceeQnTzL8jKTOz+hr+2JruwCffSpnNnGcYtFEvwhyZQzA2pk/fl2qtP
	hGXW7Qxqs
X-Received: by 2002:a05:6a00:800b:b0:89e:9084:b02c with SMTP id d2e1a72fcca58-8f274e38ea8mr9134049b3a.48.1798202415530;
        Fri, 25 Dec 2026 04:40:15 -0800 (PST)
Received: from localhost.localdomain ([139.177.225.254])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462529bbsm14863399b3a.23.2026.12.25.04.40.12
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 25 Dec 2026 04:40:15 -0800 (PST)
From: Yunhui Cui <cuiyunhui@bytedance.com>
To: yang.yicong@picoheart.com
Cc: linux-riscv@lists.infradead.org,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	geshijian@picoheart.com
Subject: Re: [PATCH] riscv: mm: Add a cmdline option for tlb_flush_all_threshold
Date: Fri, 25 Dec 2026 20:39:38 +0800
Message-Id: <20261225123938.63497-1-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261202134110.33259-1-yang.yicong@picoheart.com>
References: <20261202134110.33259-1-yang.yicong@picoheart.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261225_044019_481025_BBFB0D43 
X-CRM114-Status: UNSURE (   7.16  )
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
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-8.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Yicong,

On Wed, Dec 2, 2026 at 9:41:10 PM +0800, Yicong Yang wrote:
> Add a cmdline option for setting the tlb_flush_all_threshold
> suitable for the platform.

The threshold should be tunable at runtime through a writable debugfs
entry under /sys/kernel/debug/. The best value depends on the workload,
and this would let users compare different values without rebooting.

I think this would be useful on other architectures as well. I suggest
factoring out a common interface in the next revision, with each
architecture choosing its own default.

Thanks,
Yunhui

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
