Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CFD4606A33D
	for <linux-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 09:55:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ytheFKfA;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=N8XMauFB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=J11CjGa4cuEim4WQXkk45xkC/huW0F4dJZQ5Lty3cBs=; b=ytheFKfAI11rPw6PzCD8Bosk1T
	YsjrjgSIowf2bBk8dpky1sHmSzhxr4VtGVVNXDQn01PbVD8DFrtLy15L/H7xvDpveWJppcyU3MhmG
	MRes5V8rCHBk8N8LsLHRAPvBPLbaGeSQlIuI/hQGJAeiOwEuFsrE+o9EkwVtGjVSIJ67aBK4TVsND
	7zfrRYAMNDRkA0opsA4mxUpFzwSZWdnkCKkfRtUYbhBg25IZnQIIg3a0Tax2TwGhM8izA0ymWcOLz
	lK/7IUSkYlAcr2c3ItHrgGFaDVpCgpTSMAXGsu2P7t/qr2DEYMKjvXn0nldhBEx3C/TzBnwrlpJ0y
	Y+7GYD6g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYKZQ-00000007H7T-26P1;
	Tue, 01 Dec 2026 09:54:46 +0000
Received: from mail-dy1-x1336.google.com ([2607:f8b0:4864:20::1336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYKZO-00000007H79-1hLp
	for linux-riscv@lists.infradead.org;
	Tue, 01 Dec 2026 09:54:43 +0000
Received: by mail-dy1-x1336.google.com with SMTP id 5a478bee46e88-386bd881d39so5251938eec.1
        for <linux-riscv@lists.infradead.org>; Tue, 01 Dec 2026 01:54:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1796118881; x=1796723681; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3iyoEpZRCOqrDZp02QwHPxrbeyYqiEBIRUknRoANSxA=;
        b=N8XMauFByvg2OZ6qEZMqGo3t9QTIhIjrisfO/WG51hsn+8R6PnjQaUtDM47hTT3phE
         ZMl8JTcdefp2/3cIhL/EQrFoDiLF8syyaqeEwvAfsqqZr4jbOfJW+5rx/0zgvTgYwYUs
         VgfCRrAczjtr9NLoSR/TvbNKyVcomJq8jXwPBZoAWlNHYNQlkn7PwcsD1lG5BbtHrIob
         +hrab+XJCGt+WsZyDdABQGHD5t8urAyonAk5RCWrJ0rBXeFRUcW4fax3FgRiA2XFsljB
         P3fI8KE2WeMbYf3QX4I/fBx5eUK1l0R2js0NA4hpjmZk3X/ux0DLdE+DA49JsCBYUvng
         i3NA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796118881; x=1796723681;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3iyoEpZRCOqrDZp02QwHPxrbeyYqiEBIRUknRoANSxA=;
        b=J71sjxFnoW7lE10vOGEquVXhp0IehHqf1EEQH/1FQd+D4PWvZwkYX0a1Wpuenrvmtt
         /GXO84qsAFI6e3vAf0xtTwtimp7HrFT9NdV4N5w9Yg5K2svB7aGWJgthIdYFe23Qh7Bv
         ymEUENbdrB2BOEvvjCP8ZSocNnu0lc05kgvFC2CdChg6HDEdoNC93x0sOFCBvT5E4R2b
         dXFqSTrADUa73yI/A7arDh6Qt8YWuRtx8GyNBYfJpVi43KDcwl/A+C/0cFIuTaHuubVp
         nhHSAW8GkSggSKTa6QJUeF4j4aTNxPELKIPyljL8heYgmKGa5MkaACPjKFWsncRFwNgi
         7Tew==
X-Forwarded-Encrypted: i=1; AL+hErEH7n+fKr+DLjIA+7xBwEkUjMQ9o48MIU3MRye1BlolkHlMWp9UDkpmC3abaXQv3ewiqaNwoxY+sMrK9Q==@lists.infradead.org
X-Gm-Message-State: APuU4Z+7C4mOAoopA2zR5+QEnyqeESKap8mpBrcBfjS19abovbF3GRWW
	HF+OLdXU47SEM3KBSmEc1ftgSvjtBFRfG/US4FgrcTWYPDVgbEyGfCa7TGpy5b99CyM=
X-Gm-Gg: AZFdTZdFDs1W2GEU6HR2NHwKKFrDqZ6tVtHNuLmp/qCe8L2VdQ4XtJQV0EgqCGC2xM6
	udPplMvI39XWaU7CxdwIyCPo4xkM41rUbhUbZvFG2DKCj5juIUDizpkXt2oEytGpeVrtqauq210
	vi3u14GfzudSPUAzt35k+BGzHx6WpphiQ5Vni2rothIHZAqAlU4oSN7jhnMfWaK37no/KUUqsph
	CzyU46+/zWkZIWoYqJAwl6Noiqmml53iPz1StR+q6ZAF0O7pN2+HQixIVPX+U03wsjefkgIz0Z0
	5hTLKQQDfZvs6x8V7NtmrRufYb/xuWhJ7mT/TnN6Y5N/dUI3Yidvr3FFISP2VTBwieIndmQ25Hd
	GNgFCyT6ndHaBauT1iwSeTxLdSO9weZ6SRIGd5yz+QtAg5DGlT3PJGUFJ+SJyMBAMOSNCB3ErAZ
	ErU6LxHq4LKEj59vX2zk3mhgFlmJ+AY2u2EIVmFoFp/OYde8HW1L6hUPYeSFpJ4R8OPm9EJ43Pp
	IwuX1qgls7BGO38INBgPZfGeg3qMuBZ0fa/cAatMxV4XaUX/5z4tC0V/zlQpYkywDu/voKBc3MD
	iOa0hRlq22JW0jV/X2WDOA/j9FiS+VLJ0kMP6a6j8Riy
X-Received: by 2002:a05:693c:8083:b0:376:6530:248f with SMTP id 5a478bee46e88-38570a3717dmr42037701eec.24.1796118881150;
        Tue, 01 Dec 2026 01:54:41 -0800 (PST)
Received: from sw08.internal.sifive.com ([4.53.31.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386f6651e2asm33746862eec.27.2026.12.01.01.54.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:54:40 -0800 (PST)
From: Leo Liang <leo.liang@sifive.com>
To: Mayuresh Chitale <mayuresh.chitale@oss.qualcomm.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Paul Walmsley <pjw@kernel.org>,
	Greg KH <gregkh@linuxfoundation.org>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Ian Rogers <irogers@google.com>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Adrian Hunter <adrian.hunter@intel.com>,
	Mayuresh Chitale <mchitale@gmail.com>,
	Anup Patel <anup@brainfault.org>,
	Atish Patra <atish.patra@linux.dev>,
	Andrew Jones <andrew.jones@oss.qualcomm.com>,
	Sunil V L <sunilvl@oss.qualcomm.com>,
	Anup Patel <anup.patel@oss.qualcomm.com>,
	Zane Leung <liangzhen@linux.spacemit.com>,
	linux-riscv@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v7 09/14] gtrace: Add RISC-V Trace ramsink driver
Date: Tue,  1 Dec 2026 01:54:36 -0800
Message-ID: <20261201095436.1913501-1-leo.liang@sifive.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <4ea1823645f6841ddb551eb9a7bb81bd0879e57f.1795512532.git.mayuresh.chitale@oss.qualcomm.com>
References: <4ea1823645f6841ddb551eb9a7bb81bd0879e57f.1795512532.git.mayuresh.chitale@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_015442_468990_51122867 
X-CRM114-Status: GOOD (  18.52  )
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mayuresh,

> +	if (wp < priv->start || wp >= priv->end ||
> +	    (!wrap && wp < priv->prev_wp))
> +		return 0;
> +
> +	if (wrap) {
> +		gtrace_write_pair(comp->pdata, priv->start, RVTRACE_RAMSINK_WPLOW_OFF,
> +				  RVTRACE_RAMSINK_WPHIGH_OFF);
> +		src.cur = wp - priv->start;
> +		priv->prev_wp = priv->start;
> +		/*
> +		 * There is no way to tell if trRamWp wrapped around more than once. As a
> +		 * result priv->prev_wp can't be used and the entire buffer must be copied
> +		 * even though some data might be duplicated.
> +		 */
> +		bytes = priv->size;
> +	} else {
> +		src.cur =  priv->prev_wp - priv->start;
> +		bytes = wp - priv->prev_wp;
> +		priv->prev_wp = wp;
> +	}

Consider the following trace sessions:

  session 1 writes 60 bytes, no wrap, WP = 60        buffer: [0,60) = S1
  session 2 writes 70 bytes: [60,100), wraps, [0,30) WP = 30, wrap set
                                                     buffer: [0,30)  = S2 (end of it)
                                                             [30,60) = S1 (stale)
                                                             [60,100)= S2 (start of it)

The wrap path copies the whole buffer starting at WP, so the AUX buffer gets
30 stale bytes of S1 followed by all 70 bytes of S2. Nothing from S2 is lost,
but the output contains data that does not belong to the session.

Could we reset WP to the start of the buffer after every copy ?
The non-wrap case then always copies [start, wp), and a wrap can only
happen when one session produces more data than the buffer holds.
prev_wp then becomes unnecessary, as does the "wp < priv->prev_wp" check.

Does something like below make sense?

--- a/drivers/hwtracing/gtrace/rvtrace-ramsink.c
+++ b/drivers/hwtracing/gtrace/rvtrace-ramsink.c
@@ rvtrace_ramsink_copyto_auxbuf()
-	if (wp < priv->start || wp >= priv->end ||
-	    (!wrap && wp < priv->prev_wp))
+	if (wp < priv->start || wp >= priv->end)
 		return 0;
 
 	if (wrap) {
-		gtrace_write_pair(comp->pdata, priv->start, RVTRACE_RAMSINK_WPLOW_OFF,
-				  RVTRACE_RAMSINK_WPHIGH_OFF);
 		src.cur = wp - priv->start;
-		priv->prev_wp = priv->start;
 		/*
 		 * There is no way to tell if trRamWp wrapped around more than once.
 		 * The entire buffer must be copied even though some data might be duplicated.
 		 */
 		bytes = priv->size;
 	} else {
-		src.cur =  priv->prev_wp - priv->start;
-		bytes = wp - priv->prev_wp;
-		priv->prev_wp = wp;
+		src.cur = 0;
+		bytes = wp - priv->start;
 	}
 
 	/* Keep the latest trace when the destination aux buffer cant hold all the data */
@@
 	tbuf_to_pbuf_copy(&src, &dst, bytes);
+
+	/* Next session starts at the beginning of the buffer */
+	gtrace_write_pair(comp->pdata, priv->start, RVTRACE_RAMSINK_WPLOW_OFF,
+			  RVTRACE_RAMSINK_WPHIGH_OFF);
+
 	dev_dbg(&comp->dev, "Copied %zu bytes\n", bytes);
 	return bytes;
 }

Best regards,
Leo

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
