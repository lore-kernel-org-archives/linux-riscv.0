Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DD11606A31D
	for <linux-riscv@archiver.kernel.org>; Fri, 18 Dec 2026 06:00:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FnGj3Vr7;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=B3oXBGAO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=vr1G+STBUGr0gJ0yASfGZ23xaQOgzoQWxXHo9+JJfBY=; b=FnGj3Vr7gu8V/M+QTY4FtAEas9
	tfZrtDCkqqooq2GlDxfgu19jEI0LF4NBVKlJV3o3uxQlpv0T3JOYm6VUplES8agh7YNfynHRFaOuB
	mRx4ifiSZs2+L5Dn7Z5XR93oSM2JoYdnh7xqa5qtoxQ9pi58YRvzfbG5HPeAk211n3MgLC9eqUMBQ
	hKI7GFwBm3c/pROgZluoBfI+gdxsqjSr5pzV3qlBLA+EGAjQz0X+kC1XusKDpIn3FD1XkOvTB3ZH3
	IfPAXLKEs3UXpvDhN0Qs0Tk+EOOwtxMf2NPLWnVVi7B7qiOA+3JZoUJSz0Eb0aiPS3Tvk0xOV7ilM
	Q83nH7/g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeR19-00000001Gmi-2T9m;
	Fri, 18 Dec 2026 06:00:35 +0000
Received: from mail-pl1-x636.google.com ([2607:f8b0:4864:20::636])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeR15-00000001GmH-0XHj
	for linux-riscv@lists.infradead.org;
	Fri, 18 Dec 2026 06:00:33 +0000
Received: by mail-pl1-x636.google.com with SMTP id d9443c01a7336-2f048bc09d7so45375ad.0
        for <linux-riscv@lists.infradead.org>; Thu, 17 Dec 2026 22:00:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797573630; x=1798178430; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=J4zSVJxnc6lX3PPCxziKynUG6lK7pRBLv8JuAHz8lxo=;
        b=B3oXBGAO0o4QoL24EX4//0zRmSDAX89+KrtOrJXD5OiX45vUqaluqQUNjBqJR9b7mx
         HtAXLi95pwX4RE1R6JrXjlgjEXBhMMCZ7EwPCVm6IYQpo19N/wPckAokT/72gHKIbYDM
         S4wX2HZ+S+HsOfldQXQErJ5uWq5mBlK8w7nPr3Y39BfW2evDEnQ5TjvM9/Hng5h5YV+7
         2n57VryPkBDWdRRjSTUSDWA5xCO3SMS63VCx7g1RN3dDh79ACqkeTfei+7miANuIDdPC
         /qHqB7CZ0t6FhKM9EZDRLsaq+3fpfnjvo4s15TX6mz814HRRqiCaDWuM3JF1dKlmnHEP
         mGuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797573630; x=1798178430;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J4zSVJxnc6lX3PPCxziKynUG6lK7pRBLv8JuAHz8lxo=;
        b=KEvhBcbDI9vck/ZAhXeMhGjqo4vu3cjreJDr3KSmsokU9ELQhwVE+IwQOVv2whsVAG
         P1zLT/1aY1EpV7n4OBgUjte9XYASwddiY8/gka9p3Qw1aChIrvk7O2vhVBtMgTwrnL9J
         WPZWJnttG+/7YQnMAzmwJ5uKeVr+41bLAg2bw8YguZxOZqFop59TIy7WM2nsRrSJCsZb
         sBjj6TKvQUs24YvGBzBznIVrmayQt8Tt0nY20KqLqboBb0J4mayjNots7eNuezMelNyL
         JEVaWvoVm1xYFcWmaSJrCrkcaRQIRyJboE3rd3rlsZ3xq3NPswUhQK+yJSMWqWiHBsJC
         5gxw==
X-Forwarded-Encrypted: i=1; AL+hErGlQJted35UqzNQ31fQs94w1V+zKQOhVOMiCG1Wha2YouD1aHQDXPoBKymP1Cs7owVHg1WQQx4jibtPVA==@lists.infradead.org
X-Gm-Message-State: AB4q+uGtxtp9s/TG3mu+L229hHIGFJeSSh/xcWbuQ2qHUWMVD3FoTg4+
	j8W1bW5Vwix2BNP6E3a5FnqBk3MmA54ZzeXo1yikBpjlvpZOvPCALoihEG+fzESy1A==
X-Gm-Gg: AZFdTZeuGJY6KUvPjXTfoyYqOwwn3TRuQaORzgUMKEf3F9GYPeE3nH7HbZNoOPI/B3W
	erSusX1hIqeILQPOEg/tT4vqa7rAh5/CxRdblTr5fEyGa/FfkwQ8SVXwrZbwem5rZf5yEImGWM7
	uQnKgc1fJmlC9zHUI2lyXg8e8MOpnr/3VA+khMLXYIenawYV00CDL/1WY9zlL0BP4KFVrD+4kO9
	9JW335Fv4FyZ4VKlFP7oX9tySCoizzpHPgMgfcGnIv5zEL9xRGbaj7Cuj3lUbYHeOqLi0L25/qG
	4PyRotYxrMmIywPkX9kpCpMOfWT/SO9YQV8HfE5Q+JpJo+bDLG1wSsA85Rhd5ZiUjhOUI7/EEzC
	61ncp3q+Sh4enqB4wcwmj2x8+g5X4LCbg6XD66VH2gFdVhghM+e3/XXVK6S0cZZh6Ku2III2hEU
	zhEWMZZy4hD1pOdvuTOL7Yf9qGpGhcMdN+8cNy58725+blgJrDhC3KX2/roVpo4RPgry/aP3/Dy
	L6uXhZ7Nn4EOanEmB+vKdJ0A4XmXwwynALklhwvpuQkNUjU8F8qaue5VxltsqpnpVi5d5ThG2uu
	VQ8VKcLeCDjt0ooWQTaUZcBhPeQ3cPe5tnh7zNlmxfXEQEVn2mq0DES4aSKaizI6yw1XOkhivt5
	WzmWGHhzFzm2m
X-Received: by 2002:a17:903:120b:b0:2f1:b846:7bf with SMTP id d9443c01a7336-2f568a45fb5mr1679455ad.25.1797573629638;
        Thu, 17 Dec 2026 22:00:29 -0800 (PST)
Received: from google.com (105.211.142.34.bc.googleusercontent.com. [34.142.211.105])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a293cbsm86569635ad.16.2026.12.17.22.00.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:00:29 -0800 (PST)
Date: Fri, 18 Dec 2026 06:00:21 +0000
From: Pranjal Shrivastava <praan@google.com>
To: David Matlack <dmatlack@google.com>
Cc: linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-pci@vger.kernel.org, linux-riscv@lists.infradead.org,
	liveupdate@lists.linux.dev, Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>, Alex Williamson <alex@shazbot.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Jacob Pan <jacob.pan@linux.microsoft.com>,
	Jason Gunthorpe <jgg@nvidia.com>,
	Jordan Richards <jordanrichards@google.com>,
	Josh Hilke <jrhilke@google.com>, Lukas Wunner <lukas@wunner.de>,
	Mike Rapoport <rppt@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Parav Pandit <parav@nvidia.com>,
	Pasha Tatashin <tatashin@kernel.org>,
	Paul Walmsley <pjw@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>,
	Samiullah Khawaja <skhawaja@google.com>,
	Shuah Khan <shuah@kernel.org>, Vipin Sharma <vipinsh@google.com>
Subject: Re: [PATCH v2 07/18] selftests/liveupdate: Support kernel modules in
 vmtest.sh
Message-ID: <ayTL9dJHjI2yjp4f@google.com>
References: <20261214182938.3188494-1-dmatlack@google.com>
 <20261214182938.3188494-8-dmatlack@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261214182938.3188494-8-dmatlack@google.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_220032_854898_AAFC0309 
X-CRM114-Status: GOOD (  10.45  )
X-Spam-Score: -14.3 (--------------)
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
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FSL_HELO_FAKE,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 06:29:26PM +0000, David Matlack wrote:
> Add TEST_MODULES to vmtest.sh test definitions. vmtest.sh builds the
> modules in the Makefile's TEST_GEN_MODS_DIR against the test kernel,
> and places the listed modules at the root of both kernels' initrds,
> where the test binary can load them.
> 
> The modules are built with MO= so that their build output goes into the
> workspace rather than the source tree. The kernel's own modules are
> built too, since external modules need Module.symvers.
> 
> Signed-off-by: David Matlack <dmatlack@google.com>

Reviewed-by: Pranjal Shrivastava <praan@google.com>

Thanks,
Praan

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
