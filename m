Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D83C606A31D
	for <linux-riscv@archiver.kernel.org>; Thu, 17 Dec 2026 05:47:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RBALFazq;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=IpKky8j6;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FaScHGrS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:From:Subject:Message-ID:
	References:Mime-Version:In-Reply-To:Date:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=kjD8qy4Hnz1fLzVxDexMB0PwQSrniy6DiDm0mW9hIh0=; b=RBALFazqErLteJrfTLWizLnFa0
	78qGiFvKDZ6Os4vcsonQ7Auj15VOwWtuG86ZAyNJhqoy57JCd+YRaOLYRzbTDl/en3l6jLi8Z+HQe
	EQQyBlEje1NTCADV714dYJ5m9VDNR+/U1ZtMuYwsRDwUgR/K3dIpKzUOsKDjJ4JNvW+a/fCV7eye5
	JEdlRHJnm536k50+1VewGRMbjHptuVbmE64Cyip45mUoYOxlSKMlBwJH/3OtOSxA5gQbXFebBBS4p
	2qnFp1lfBZL04MrBCHxo0sz/UHEFe6MqBdkOl6NRJq4VmQknxFtc949rOqIR55tpi0cG6/j9EugpW
	0Scz5aOg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe4L4-0000000FmjP-12Uy;
	Thu, 17 Dec 2026 05:47:38 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe4L0-0000000Fmb2-2Wkf
	for linux-riscv@bombadil.infradead.org;
	Thu, 17 Dec 2026 05:47:34 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Type:Cc:To:From:Subject:
	Message-ID:References:Mime-Version:In-Reply-To:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=CWcKMBkYy5jQ+tQO9/tmSwQuASZJW7HrL0gndVdcH8I=; b=IpKky8j6KGwMq6ZSJfSCgGlJ1w
	pVQkPESF4unGqjYp4kO5ZIaesJwhE9J48rgGLzbWspIHman7DyzcJC5lQEq9ojSj6zTbP3kTfQrGa
	/kFQ/yHt1VwZPjmerlnTl8QwJuPsv4a/luhZKcetz/qLy9pNxD71FbJ1HtlRrnR+8CgIbrkVD1fSY
	nypTUEGbq+uvDEhsv7iEQL+dBffhZ43oYearw2/Zxhs/bXvu9u6JFjQ3upuDOq9jkDoxABQa/pp2I
	5n1FTAHphsXpJJw5hR/zwk3n90+Vu0h43jbHSiMKivhqrH6l1TihtC3sdYXTU9NJH4RfBvNZUZc9t
	u+EMqP0Q==;
Received: from mail-dl1-f69.google.com ([74.125.82.69])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe4Kw-00000007I7G-3aO5
	for linux-riscv@lists.infradead.org;
	Thu, 17 Dec 2026 05:47:33 +0000
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b6202bd000so463568c88.0
        for <linux-riscv@lists.infradead.org>; Wed, 16 Dec 2026 21:47:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797486447; x=1798091247; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CWcKMBkYy5jQ+tQO9/tmSwQuASZJW7HrL0gndVdcH8I=;
        b=FaScHGrSov/A1BXFb7zvxmbIJzV7Ssq76rtk46sQ22u9/wVnC6VhrTm0WAsN2OXKZD
         reLzv+P2b2S1DPQRtjZ/l361Gc4vehjDSVui8ashJ8hOOSxRMe74pJsMCLkvjyFucNPR
         4Yg4qcjyW8tDUZOAfUXV+mmEZJCUeacMQtAM/0dvFV72tls8oEXp2Q2mpv/5RklRpIvw
         aniHt0bcWpg2E3eKP1M1qUI2hPYA3gY4hvwzm8HcV9uyGkTFKYrNO3a8enw/hLymqpYm
         wuYp6CAxWDPOU0Js0oSKSomQ/9wkptrrfX0WGqFx1O2CAoKdv7Ah97Rr5UOFtmsM4gNn
         Ec7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797486447; x=1798091247;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CWcKMBkYy5jQ+tQO9/tmSwQuASZJW7HrL0gndVdcH8I=;
        b=A3VnSl5RcV7ebzIvpl3Td9L2YTqmOu7qkCRv5XFXYjxnlGIWQF+Uk5g7FIgAHcmaPO
         zhK5aeZ1JTEFNpb72YBMQoHcoTMAQE9TMtZGHKL31OSBGj7jLuhJOSSG7jQvM8xGZSY1
         YnKnRUlADh+XCW6BEAaCeA7zaXdcPA9FSggCgKieM/s7EtQ4WjeEMDauiNRTv9QwHN/t
         PbhC0WEXK++kE07ldYF974R0VIh2ufdqPvyvGfc5X+Ux5bo+O5unU/Z7n5RTLS2FgjZ5
         Abt7c3pdodotGwIZXS52exHWPCO5d/wtMi8QOJM7eq6R3x4lBeYbMz//Z7f2JUS6sC6S
         AwAg==
X-Forwarded-Encrypted: i=1; AL+hErEekvN06qyck4BEdNLckwLo0PQqPxm/gbPeijhzldYRHhfOZkBr1ulcLo5ek+gZ0CRemGolsyfs4OY3Yw==@lists.infradead.org
X-Gm-Message-State: AB4q+uFpCOkNVUJI/hShgksP/Ush5Le2c9IZ9IH6tJhVnbE+Hsm84prR
	IKqDcffkzxk2dKpxzfbP2aPCIFp2pRiXjREg5/LhvlCUgrRI39J/rIt90erKYdWi59eTtx5dWCc
	RFnkrinHbXg==
X-Received: from dlgx7-n2.prod.google.com ([2002:a05:701a:ccc7:20b0:1b6:2474:edbf])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701a:695f:20b0:1b7:8522:1de9
 with SMTP id a92af1059eb24-1bc0a40d5efmr702912c88.7.1797486447189; Wed, 16
 Dec 2026 21:47:27 -0800 (PST)
Date: Wed, 16 Dec 2026 21:46:25 -0800
In-Reply-To: <20261217054630.1711222-1-irogers@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261217054630.1711222-1-irogers@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261217054630.1711222-11-irogers@google.com>
Subject: [RFC PATCH v6 10/15] s390/vdso: Keep function symbols in vDSO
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
X-CRM114-CacheID: sfid-20261217_054731_166776_75BD4536 
X-CRM114-Status: GOOD (  10.00  )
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

From: Jens Remus <jremus@linux.ibm.com>

Keep all function symbols in the vDSO .symtab for stack trace purposes.
This enables a stack tracer, such as perf, to lookup these function
symbols in addition to those already exported in vDSO .dynsym.

Signed-off-by: Jens Remus <jremus@linux.ibm.com>
Signed-off-by: Ian Rogers <irogers@google.com>
---
 arch/s390/kernel/vdso/Makefile | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/s390/kernel/vdso/Makefile b/arch/s390/kernel/vdso/Makefile
index 54bcf2984ca1..c8a1760d662a 100644
--- a/arch/s390/kernel/vdso/Makefile
+++ b/arch/s390/kernel/vdso/Makefile
@@ -52,7 +52,7 @@ $(obj)/vdso.so.dbg: $(obj)/vdso.lds $(obj-vdso) $(obj-cvdso) FORCE
 	$(call if_changed,vdso_and_check)
 
 # strip rule for the .so file
-$(obj)/%.so: OBJCOPYFLAGS := -S
+$(obj)/%.so: OBJCOPYFLAGS := -g
 $(obj)/%.so: $(obj)/%.so.dbg FORCE
 	$(call if_changed,objcopy)
 
-- 
2.98.0.rc1.299.g237ac43ce3-goog


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
