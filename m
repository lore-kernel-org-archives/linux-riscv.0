Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69258606A31D
	for <linux-riscv@archiver.kernel.org>; Thu, 17 Dec 2026 05:48:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BQ9wu7Rb;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=b9MOYDMS;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aHOPHmWv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:From:Subject:Message-ID:
	References:Mime-Version:In-Reply-To:Date:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=yofEDJJMFLBCL/SHWCOXF7+IGl/oA/EBB77XQiCr690=; b=BQ9wu7RbKyvFL40QUmZVUqrxIg
	NUdGVw69otAh/lwDa0VO4RR/T1k40L3BGszGs4t8FYIB6NWRua4KBwFalOQWxb8IzWAoaT8b0maLG
	XPCibeGa+PUT1dV9M2z32VxklEUbi74Ny04eBE/bRX/pcc6MW8zMsNJgy2Fpb/H8ALcnrPE61FnHZ
	SB9yjAppVkN8BcU6FQv7ISqlCcATBMiQXGbcDwsPlS2CD2tYKI/7YunEOA0CMlYi5lOk7xFD8eTrG
	11ff683X3Z2s1l2hwAHx1NfcGfS88S9bDEYqIA60UDHDBWeDmaPiqmEaSK/DK28nVjrJM9WlGzxTQ
	R6zDnYdA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe4Lb-0000000Fnhp-2zT0;
	Thu, 17 Dec 2026 05:48:11 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe4LH-0000000Fn8T-0CWU
	for linux-riscv@bombadil.infradead.org;
	Thu, 17 Dec 2026 05:47:51 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Type:Cc:To:From:Subject:
	Message-ID:References:Mime-Version:In-Reply-To:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=gBttM/fW1SC/E1UM6WGadSQPq9rh6JBQHXUvJL80hUA=; b=b9MOYDMS/oYviW8GaeGo2MoRAl
	FscZD7JC/Q1QnkZTlWz8sBPZ/27X9FdQYA7pxmQVOLQHWPcX+sy8fllVYq90Rwt1N2guDU9Ar9t0S
	9cbp1VrNHSQmENC500W/LuH6Oi61ZRJKtR0UtZaPFiwMvRTkMaT0B9xZcvOsK/xwb5YsdaXo/+mCx
	I+0Hdm99+SdoAumZfjyI0MTezfFOmkLvBOKV2qDAK3prIptDGCOP8IxVxVVlVfOY6xl6wEfFUb3p1
	GEZGb18490eg/M4O1s0ukm65XW/lgOZVlLu9sGA5i964bkB2jVNgaUVws20AUWubdlat+P28PYWga
	hU1jKvuw==;
Received: from mail-dy1-x1348.google.com ([2607:f8b0:4864:20::1348])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe4LB-00000007ICw-3qGq
	for linux-riscv@lists.infradead.org;
	Thu, 17 Dec 2026 05:47:49 +0000
Received: by mail-dy1-x1348.google.com with SMTP id 5a478bee46e88-375bac6bd21so340341eec.0
        for <linux-riscv@lists.infradead.org>; Wed, 16 Dec 2026 21:47:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797486460; x=1798091260; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gBttM/fW1SC/E1UM6WGadSQPq9rh6JBQHXUvJL80hUA=;
        b=aHOPHmWvwk19CdHMls0abmSw/R3KwO3a+8qAZQA2CMMmkbCFHkkUg//y31K3Ml1lIT
         ppgsaloVJv8t/OF/tv/RiwezRUFhXraRTRWss+O5ZtnwRuUr4LfL4jpsI0np0IImLbd3
         PzMozEdsWtVNjdS/vUcINyywUflPnN8bglYBwILBFFvxN6zKt/jmgbtfdP+IfUl4l0wL
         Gp9+dl4ytFCFObuwmal0h5NTysPm4hGznKqDFI0xNEfRDwPqyk/OFUrohhu4ZkXb1hIw
         78dYS3K/KWsmHAoVpJ/RpbWVj7oh65h+jIqTpXC9hQEXGRXTggGepr3/TlOZpopDvyEo
         pYiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797486460; x=1798091260;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gBttM/fW1SC/E1UM6WGadSQPq9rh6JBQHXUvJL80hUA=;
        b=jiHez3MexON269KDZMSZ6TNVJg8Je1o6qipjVLpTfpOh6+GL7NDURKr6Rv6fUts0ZJ
         04hVNob7oPUi5VH/MhuAmhW85NkL6YrUnwJSrUXT5hnb3DuCDrPSJnRS15uodtl+9wLE
         FA4DfNXiffdJWAFU5Qn21iXPnETkE+4XcHbyWIxihrO3tDIIsl2v63Vge/9NuODz8t8U
         xRcvr44Q0tm0eG7a/KlOH7ESewxSfb1UbGUutwAeJiq6VFQH/M+9xDXUGgSCZfgTSFlM
         HynbvBOpVtjWT/yrTqq2KBhX2CYSNaUC0WUZHpU5bzn7/l/IMPbvfBxrrFGHYllgJ0Wm
         yyCw==
X-Forwarded-Encrypted: i=1; AL+hErEB2V8fd9TE4nvwdhOqlQS1+qoQhJ9Y00k6UH6naij5oysK/3obDjWjefa+nvZ4q/VkvueVz1v+FABdSg==@lists.infradead.org
X-Gm-Message-State: AB4q+uGP7gBAOK2DkYOiVqlsRpN9yqDgdeJbl3unUURJDEchf4HNhwTL
	t2+uxEvl7x6fp0GI+ITujbQdB+YSItw3Cu9oBbTMdCQcfOx2qBLnLpbSlew0ILQiqSKOv60qieV
	e9Z9TtBAVIg==
X-Received: from dyckg3.prod.google.com ([2002:a05:7301:d183:b0:386:c6ca:4211])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:188b:b0:385:5ea7:73f
 with SMTP id 5a478bee46e88-38a725d1fffmr991223eec.7.1797486459989; Wed, 16
 Dec 2026 21:47:39 -0800 (PST)
Date: Wed, 16 Dec 2026 21:46:30 -0800
In-Reply-To: <20261217054630.1711222-1-irogers@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261217054630.1711222-1-irogers@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261217054630.1711222-16-irogers@google.com>
Subject: [RFC PATCH v6 15/15] MAINTAINERS: Add Minimal DWARF CFI stack
 unwinding entry
From: Ian Rogers <irogers@google.com>
To: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	jremus@linux.ibm.com, rostedt@goodmis.org
Cc: jpoimboe@kernel.org, peterz@infradead.org, mingo@redhat.com, 
	tglx@kernel.org, bp@alien8.de, dave.hansen@linux.intel.com, x86@kernel.org, 
	hpa@zytor.com, catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com, 
	linux-arm-kernel@lists.infradead.org, pjw@kernel.org, palmer@dabbelt.com, 
	aou@eecs.berkeley.edu, alex@ghiti.fr, linux-riscv@lists.infradead.org, 
	hca@linux.ibm.com, gor@linux.ibm.com, agordeev@linux.ibm.com, 
	borntraeger@linux.ibm.com, svens@linux.ibm.com, linux-s390@vger.kernel.org, 
	luis.augenstein@tngtech.com, maximilian.huber@tngtech.com, 
	gregkh@linuxfoundation.org, arnd@arndb.de, linux-arch@vger.kernel.org, 
	shuah@kernel.org, linux-kselftest@vger.kernel.org, acme@kernel.org, 
	namhyung@kernel.org, linux-perf-users@vger.kernel.org, wnliu@google.com, 
	dylanbhatch@google.com, Ian Rogers <irogers@google.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_054746_137848_6833B0AF 
X-CRM114-Status: UNSURE (   8.98  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -7.6 (-------)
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a MAINTAINERS entry for Minimal DWARF CFI stack unwinding covering
the core .eh_frame / .eh_frame_hdr bytecode interpreter and KUnit tests,
the user-space PT_GNU_EH_FRAME VMA unwinder, and the deferred user-space
CFI kselftest.

Also add arch/*/include/asm/unwind_user*.h to USERSPACE STACK UNWINDING
so architectural unwind_user headers on x86, arm64, riscv, s390, and
future ports are routed to the user-space unwinding maintainers.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 MAINTAINERS | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index aa5ea0090cb6..efab106fe510 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -9487,6 +9487,16 @@ Q:	http://patchwork.linuxtv.org/project/linux-media/list/
 F:	drivers/media/usb/dvb-usb-v2/dvb_usb*
 F:	drivers/media/usb/dvb-usb-v2/usb_urb.c
 
+DWARF CFI STACK UNWINDING
+M:	Ian Rogers <irogers@google.com>
+L:	linux-trace-kernel@vger.kernel.org
+L:	linux-kernel@vger.kernel.org
+S:	Maintained
+F:	include/linux/unwind_dwarf_cfi.h
+F:	kernel/unwind/dwarf_cfi*.c
+F:	kernel/unwind/user_cfi.c
+F:	tools/testing/selftests/perf_events/unwind_user_cfi.c
+
 DYNAMIC DEBUG
 M:	Jason Baron <jbaron@akamai.com>
 M:	Jim Cromie <jim.cromie@gmail.com>
@@ -29280,6 +29290,7 @@ USERSPACE STACK UNWINDING
 M:	Josh Poimboeuf <jpoimboe@kernel.org>
 M:	Steven Rostedt <rostedt@goodmis.org>
 S:	Maintained
+F:	arch/*/include/asm/unwind_user*.h
 F:	include/asm-generic/unwind_user*.h
 F:	include/linux/unwind*.h
 F:	kernel/unwind/
-- 
2.98.0.rc1.299.g237ac43ce3-goog


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
