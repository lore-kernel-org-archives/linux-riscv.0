Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4FFF606A31D
	for <linux-riscv@archiver.kernel.org>; Mon, 14 Dec 2026 23:38:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=h72vyNYS;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=TlbvETs+;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=diY+DQcf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:From:Subject:Message-ID:
	References:Mime-Version:In-Reply-To:Date:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=S9FRHjvY7VbpzQcxBb+06g3xIUXfpn7xc+GPjtpQ7qw=; b=h72vyNYSnZnoJU7CvYHLhihscr
	vjLkwoA9UNIzbYqc974LXwcGjKgDFruO36V9pYLnnyp3VhdGJ8Rn7CV+oWpYYeSZLcXZcCbBzQVpz
	X1R/9dJqinFBcz90f0ojXbvecSc7VGPxNlOITwCrPUCI/il3spynG/mhcwmF+UQlNXOiXHJqFLWB2
	yUHs8QcQGt04VTEbiIvRja7HhvolAR9sgm20TbFbSbxdMEWsud/G5SA+R2zbMfx9Pmw6sPsUGIWZD
	4N0gxHKucQNJbwlRAKi4mTTulpciEg3GNyDabGZvPAyPCfZj/7uhBujoXWBtWUc7MJHQl6kaSrZhi
	gH3ReGKA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdFci-00000009CW6-2atb;
	Mon, 14 Dec 2026 23:38:28 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdFbi-00000009Axh-0zGa
	for linux-riscv@bombadil.infradead.org;
	Mon, 14 Dec 2026 23:37:26 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Type:Cc:To:From:Subject:
	Message-ID:References:Mime-Version:In-Reply-To:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=132JN1FYOoJoxK0jQ0M2xLJBO66OLX50aDEw9OReIh4=; b=TlbvETs+8q3gQRSaicRg+sBkmj
	d7qoTbkerTtryVrfmb3uSY3+itZi1DCovCrxgSPTpfoCDh7sQ1CcMAiATxeF3lk5zHUZMhNzjUpzY
	CX5PnBIlTx7VjfNGe6KxrVGkAYn+hvyI0+rHNmS+YqOavdzhjV1olOxoVJNfCxPWM8lvMJj4w5Hqt
	8Do9EJ5sQVeONdGcgGtEwUlpfmjfW2jyzP6PD5FxK1f8vPGOYZWQuMckgTYwlBabxCcCAA3nJafho
	zcE3BB8uw/2/GrMjBieweqW3sEx7SHnWyr0ul77axsAnwqfqDn4Bh3GOS2NArNYLxNrXz6q0vLJ9A
	4UStitCQ==;
Received: from mail-dl1-x1247.google.com ([2607:f8b0:4864:20::1247])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdFbe-000000058Na-3rXf
	for linux-riscv@lists.infradead.org;
	Mon, 14 Dec 2026 23:37:25 +0000
Received: by mail-dl1-x1247.google.com with SMTP id a92af1059eb24-1b56c696405so415095c88.1
        for <linux-riscv@lists.infradead.org>; Mon, 14 Dec 2026 15:37:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797291440; x=1797896240; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=132JN1FYOoJoxK0jQ0M2xLJBO66OLX50aDEw9OReIh4=;
        b=diY+DQcfttM4Yb3IiyJaZ5bITRg/qgVHdoh6lfX6M0ZxeDHp2HNN9Y9Wx9JUO/n9xC
         rmCTeqYSbuUmQTPvTf2YJnkfkuWtM8boew0X/uKC6ua7SbLtl77IT+1hddAj63Ehdvs/
         MVRNkF62pKzRkN1J3hfXkbAnO8hwz48x0s2S3cu3ODYAX1KWELeExwGQ7Qv50KEVfjf1
         CReC3pFJ5eFcFUIKWXsP93u6f48zRCrace7DCnyaXgOKAVY2DPv2ndg2dCehzu6xo5Zv
         bboNqVAp6m1mNxIKSiOOjwAjLUp2Da8Owgc5xZz4Qc4LyCO3Tl5sAGW1jEeCkR1o0wI2
         hgpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797291440; x=1797896240;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=132JN1FYOoJoxK0jQ0M2xLJBO66OLX50aDEw9OReIh4=;
        b=jJgObvBZOqlUZ5vz8pFVRvHLwnILpS8eKaIVy4SwwJoJ6jc8gc+5Xn4Nbo9SoniC8S
         zgTjSo+lBjxAUGbAMaLO7JdQ7JLdQicWfGj0L5A71og6FDUKCTT3TNSiEmtN2Hzpt3uj
         EjRPuXgJx1+82ZGwAo/pbeffvUGa7WNjHpjJVDDJTU+OEhSbdiPcNLLeieuLw1JWhHJF
         W7y3jGG6LeKQQL80NIEW4R761wwUAt7zRs9doVXM0p/oDCoZDlsETpwnv92w+x2RGATs
         xHDnxR8Z9sg/csWonJ0UWI0/o3s5jX+NcSDxm1a0A8dcCI8mJRAvwYqp6VakchYv545t
         205Q==
X-Forwarded-Encrypted: i=1; AL+hErFKFhPa+V8vz1otYFRWkRUehaW05vDaoloj549lnoRFl8F3ERlM+xUWZ6KY9aHBp39OHfeVbtI8Eb2dog==@lists.infradead.org
X-Gm-Message-State: APuU4Z+cn15JUjEdwJnHdpQmYMV5fKql02JMGY6gr7WQZhiDY6ZOEBZN
	iQLXM/Q8ypVtvaPE43m27a0XHKqqZ3qJB7x5R1WoUKP2G2lcQS5OaShVb9UQC4qLyiOuXpDJpZK
	a12cFy7Zwiw==
X-Received: from dlbbo35.prod.google.com ([2002:a05:7022:43a3:b0:1b5:b49b:ce13])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701a:8148:20b0:1b2:559b:67ed
 with SMTP id a92af1059eb24-1b783c1f6a3mr151441c88.26.1797291439444; Mon, 14
 Dec 2026 15:37:19 -0800 (PST)
Date: Mon, 14 Dec 2026 15:36:28 -0800
In-Reply-To: <20261214233628.2800829-1-irogers@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261214233628.2800829-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214233628.2800829-16-irogers@google.com>
Subject: [RFC PATCH v4 15/15] MAINTAINERS: Add Minimal DWARF CFI stack
 unwinding entry
From: Ian Rogers <irogers@google.com>
To: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	jremus@linux.ibm.com, acme@kernel.org, namhyung@kernel.org, 
	dylanbhatch@google.com
Cc: jpoimboe@kernel.org, rostedt@goodmis.org, peterz@infradead.org, 
	mingo@redhat.com, tglx@kernel.org, bp@alien8.de, dave.hansen@linux.intel.com, 
	x86@kernel.org, hpa@zytor.com, catalin.marinas@arm.com, will@kernel.org, 
	mark.rutland@arm.com, linux-arm-kernel@lists.infradead.org, pjw@kernel.org, 
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	linux-riscv@lists.infradead.org, hca@linux.ibm.com, gor@linux.ibm.com, 
	agordeev@linux.ibm.com, borntraeger@linux.ibm.com, svens@linux.ibm.com, 
	linux-s390@vger.kernel.org, arnd@arndb.de, linux-arch@vger.kernel.org, 
	shuah@kernel.org, linux-kselftest@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, wnliu@google.com, 
	Ian Rogers <irogers@google.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_233723_204319_50D6CB5B 
X-CRM114-Status: UNSURE (   8.95  )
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
2.56.1.987.g2ec0ab4260-goog


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
