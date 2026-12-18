Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89738606A32D
	for <linux-riscv@archiver.kernel.org>; Fri, 18 Dec 2026 06:52:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=b+aeKGyw;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=D6tmYtK7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=6yyFx0mTeBCs6UVqvNLg7SCHMYAGD5VYy6b4Mx7dYnk=; b=b+aeKGyw97sp9Irg1avqzyQAY9
	HX9Nff4HAJpS0f8Z9YtgDotfqySZ9KQlc0Y+tO9alPYlgdzk3XwFpZYf8HjJubNCP+cCdlI6ONwWH
	z/NosRZ8isuB02yLAkZa4c8JJeZNVtQVKyTDkcAdDUWww5CkRCO7qgJYYF8l3pyd0S9ID57/cMDkC
	AGaby19/l77ZDgFydBsAPZKL2M9RA8pZQU9LvRPXN8LCnyh9uFuu8p/wJgZWqHh9LWyBsdDjBNggM
	Q1J1/9c3+f7LlHnag5lYCkTn7x6CMGbOaUUvtMPVh5OTXd7TnulWZbhpuiJnWqZ0psZQlkpqzM/XP
	fhiUAP4w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeRpR-00000001Nzq-2vPx;
	Fri, 18 Dec 2026 06:52:33 +0000
Received: from mail-pl1-x631.google.com ([2607:f8b0:4864:20::631])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeRoL-00000001NlT-4AzM
	for linux-riscv@lists.infradead.org;
	Fri, 18 Dec 2026 06:51:36 +0000
Received: by mail-pl1-x631.google.com with SMTP id d9443c01a7336-2f146d5607aso49155ad.0
        for <linux-riscv@lists.infradead.org>; Thu, 17 Dec 2026 22:51:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797576685; x=1798181485; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=G16XhcUGUmDy2fooXTz92zG97gkTB6qAvR6n9WU8iGo=;
        b=D6tmYtK7VCzBWnCIpsxzzBggRBbCHxxV1vnf3HHsQ4yAlgTmDJQaBsg2FKOJRmKS7w
         ipNTMjk9mUMd+GCF4J8zfNHYcVREQphF3Q361FQ59ShAZG62os7yZml0E8sY9XtFwTfC
         T9Id4GpX6wLTmbSqpG/ogU+LvHv7iBsfCkaq1cJbaGTQFFqr4qDf3+A3qQB0VH2WQ+j0
         Jq+w0NHN1hCvybqmcYRL8Et1vWLpl0qV8wfRlttv9E24ioWlVCYm0uE9Q+13+7WJpLFW
         bMwYTJwM9HHBuoaBJvshw4raPHFPCyWdkAZtqDtXuMbHq26GHlIY+6QhhhyN8C+7atki
         nFmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797576685; x=1798181485;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=G16XhcUGUmDy2fooXTz92zG97gkTB6qAvR6n9WU8iGo=;
        b=ZnrIw1Ti6L+baYpyLnyqU35/Qqq7oJHiXJOOzAaxPHdoZKwH+BL639I0nnLzHeywQ/
         +bUvg/aOEXhhgzFVGPIzmyMbQGjUtlRZdR4+LCS/nY5SDblkF6+G0y0Ebw43FDoLfkq/
         QSjWwKrQgknOvpPJ4e0I5/b/xY3eVmlPj+PRJS44r8E3fxZt0SNyFNck6Y6pagIBRBJI
         LfuZzbJOyIjPk+lUbhMRjmWRqhY6UTsvvvy9+QRV7rHaa7FDwGggeGE2GdoYv3G4G5tz
         h5LC7jFV74JpiK2PaEjjeDNCaNK9u6fCxxoE+oAq/qv3zr0YRgRbHTzihgfR6a3OeS+m
         b0JA==
X-Forwarded-Encrypted: i=1; AL+hErH291a5cUMesRE+A3fz9XaMWUp21wOvCwEE/vbTptRfGGuHYYk/UygNv1zoPvvSGh0cUQeVt0AZ+4Qhcg==@lists.infradead.org
X-Gm-Message-State: AB4q+uFaEXW9MRH1hd4pGW3EiSwf69Nism3tr2bQ0k40Zar7P+H1ZVeZ
	Iz3AiEJzhEDsDRsNGy//Vt0mQ19AvGMT02Y83gr9PiM80psWRiqicrDaXZJHevw13A==
X-Gm-Gg: AZFdTZeVaELxg1BsU6Rjkw3jS8ZJo9RpUSjl9eO7+fvRJQx5tq6c6xqg+zM+DUbfPfh
	sJ9QMLLHhr+6OK9b8DEjSe6Qcbmi/LprTM2qjYjMRuutbW514v0Q60aGD8ynzjCiyr33zlXjID8
	h0P/GHaaCU1ISHBi+iVQx+2j9jtsfJGX1qqxmnrMoYj+TCiMY1aNB7hVfkyGGrgsxb61LNADwDK
	/kdvQ/A+yCfFEvhju6p7MLh2DvUKRzElM8vQFl28a3S9kA9SPIZaEUzOjI/83ifRO0avBE9A7LL
	NV76pshMV0iZcGaZE+wajcOnNCvgMLxMI7JAENnwD5qu/Hbs/dK6Q7C28bbg8OIxGHOi4zteDX3
	QqLcH47Y+uH7ix0Jt8xy5ZQ1m4gW+z9nE3JpUj+J8uaqc5OFs6gKlOh0AvAJExYIouKpsFqKFFb
	xFD1oBPdzsKID9ZHyBMQADpooOp3Q+xWX9GPDaHsI2n9vnsut7Q740GgKhQ6HT0VT9bj490xL8V
	zqqnAmpJYL0KUdkmDfDcV2CCt7OhALDecYaWNlbDCCXBmB/KGPFUAwc3BbUMUr410UgMyqBoeqC
	zQyBjN5laM5GjIWTRuGLOjm4LK2JZ1Je08SQk64gkGDdvIFwY8e9Nh9gFiN0a/U6gb1JboWK9rE
	ovdD8v110iB45
X-Received: by 2002:a17:903:1a4d:b0:2f5:4ba0:7faa with SMTP id d9443c01a7336-2f56d05263emr899325ad.31.1797576684308;
        Thu, 17 Dec 2026 22:51:24 -0800 (PST)
Received: from google.com (105.211.142.34.bc.googleusercontent.com. [34.142.211.105])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a2928esm88948045ad.12.2026.12.17.22.51.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:51:23 -0800 (PST)
Date: Fri, 18 Dec 2026 06:51:15 +0000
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
Subject: Re: [PATCH v2 08/18] selftests/liveupdate: Support a different
 command line for each kernel
Message-ID: <ayTX4x36NN84tyFw@google.com>
References: <20261214182938.3188494-1-dmatlack@google.com>
 <20261214182938.3188494-9-dmatlack@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261214182938.3188494-9-dmatlack@google.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_225134_833799_C3B415F6 
X-CRM114-Status: GOOD (  24.45  )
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FSL_HELO_FAKE,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 06:29:27PM +0000, David Matlack wrote:
> Add TEST_CMDLINE_STAGE1 and TEST_CMDLINE_STAGE2 to vmtest.sh test
> definitions, which are only passed to the first and the kexec'd kernel
> respectively.
> 
> When either is set, vmtest.sh writes the kexec'd kernel's full command
> line to /cmdline_stage2 in the first kernel's initrd, and init uses it
> instead of the current command line. This lets tests check how the next
> kernel handles preserved state that was set up under a different
> configuration.
> 
> Signed-off-by: David Matlack <dmatlack@google.com>
> Reviewed-by: Pasha Tatashin <tatashin@kernel.org>
> ---
>  tools/testing/selftests/liveupdate/init.c    | 33 ++++++++++++++------
>  tools/testing/selftests/liveupdate/vmtest.sh | 26 ++++++++++++---
>  2 files changed, 46 insertions(+), 13 deletions(-)
> 
> diff --git a/tools/testing/selftests/liveupdate/init.c b/tools/testing/selftests/liveupdate/init.c
> index bcb401295801..45abf45c206c 100644
> --- a/tools/testing/selftests/liveupdate/init.c
> +++ b/tools/testing/selftests/liveupdate/init.c
> @@ -21,6 +21,7 @@
>  #define TEST_BINARY "/test_binary"
>  #define TEST_ARGS "/test_args"
>  #define MAX_TEST_ARGS 32
> +#define CMDLINE_STAGE2 "/cmdline_stage2"
>  
>  static int mount_filesystems(void)
>  {
> @@ -50,21 +51,22 @@ static long kexec_file_load(int kernel_fd, int initrd_fd,
>  		       cmdline, flags);
>  }
>  
> -static int kexec_load(void)
> +/*
> + * Read the kexec'd kernel's command line from CMDLINE_STAGE2 if it exists, or
> + * reuse the current command line otherwise.
> + */
> +static int read_cmdline_stage2(char *cmdline, size_t size)
>  {
> -	char cmdline[COMMAND_LINE_SIZE];
> -	int kernel_fd, initrd_fd, err;
>  	ssize_t len;
>  	int fd;
>  
> -	fd = open("/proc/cmdline", O_RDONLY);
> -	if (fd < 0) {
> -		fprintf(stderr, "INIT: Failed to read /proc/cmdline\n");
> -
> +	fd = open(CMDLINE_STAGE2, O_RDONLY);
> +	if (fd < 0)
> +		fd = open("/proc/cmdline", O_RDONLY);
> +	if (fd < 0)
>  		return -1;
> -	}
>  
> -	len = read(fd, cmdline, sizeof(cmdline) - 1);
> +	len = read(fd, cmdline, size - 1);

Should we only fall back to /proc/cmdline when errno == ENOENT?
Otherwise a real open() failure on CMDLINE_STAGE2 silently boots 
stage 2 with stage 1's command line instead of failing?

Also, to match the truncation fix planned for read_test_args(), let's 
fail if the command line (plus " luo_stage=2") doesn't fit in the buffer
instead of silently truncating it via read()/strncat().

With those addressed:

Reviewed-by: Pranjal Shrivastava <praan@google.com>

Thanks,
Praan

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
