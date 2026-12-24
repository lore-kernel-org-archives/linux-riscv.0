Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA94B606A31A
	for <linux-riscv@archiver.kernel.org>; Thu, 24 Dec 2026 08:59:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eu6X7Cnm;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=AAK4KBzY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=BqqaPQ3t/XJqSoHiqbTmZRPrKu0SYjSsEvkwkr/jVvs=; b=eu6X7Cnmao/Dq1knNvIn3ZR/7j
	O4pBgcZhmALSOMPAWuD5KzmnLnoXf8TKcg/vMKsSbr1B/5fqA0ZgfAyCZRdCpzKweHEx9F+P0bWee
	xh6JpQz91pP07soc5kAweqcEzVbW3dP2siYb0SbkdZ0V03vAGZK3T6HIVqrzxFHiUeyL3YsovAt1D
	jkGWpDZuWG6QSUgIeGC/A01oIi73WgG5NdN8pgHKXXpA/Vqi+lRTVn3Wsj67/pYaWnBicqsrHaoWb
	DqF2u0wApuexGV8j7JxQEozHR0tGtkJWHEzw95zf52Kf9m06NLUEQKGbMxgeTDjhDlBkQga+gcikx
	F/jYbB4w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgef4-0000000EinF-0mOR;
	Thu, 24 Dec 2026 08:58:58 +0000
Received: from mail-dy1-x132b.google.com ([2607:f8b0:4864:20::132b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgeey-0000000EilY-0srj
	for linux-riscv@lists.infradead.org;
	Thu, 24 Dec 2026 08:58:53 +0000
Received: by mail-dy1-x132b.google.com with SMTP id 5a478bee46e88-38d03109f4cso170925eec.0
        for <linux-riscv@lists.infradead.org>; Thu, 24 Dec 2026 00:58:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1798102731; x=1798707531; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hd33WFq6ReLQ0FpgNln0zPuJPwCv6ccTiok35jBbfbg=;
        b=AAK4KBzYpNDPRLzMdNqbzQinShaGLRAYGNV65MNgJze/zoIkomR9UhIJrkQxV2crD5
         yGWiaH+UIKTCECspO1Ks8uqx2ewSlZTcwOjBmViPicep5yJ8DWWMQEW9++AfwFZweVoj
         wEf7NfNf9HBsQIlp9b5j24/UqnjGKyg3q50ShyfR+rmaQlLqb4QI/AanTFgt439jlrBK
         xuIHZTDQt25JdKrOKpEjNwOnAL0mArY4bVARpkjtvozy7XtLADFaW5fpcvuvfu0kgNjV
         buGRnCiv01iyfnuYpE13Ub48VfAol4TrsjvTfGMjUWWM9xfDnP7tpnHHtqqLG7/eQ58g
         8ZCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798102731; x=1798707531;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hd33WFq6ReLQ0FpgNln0zPuJPwCv6ccTiok35jBbfbg=;
        b=mSn1fQKIPTJRC5ATj5PkR7rGi3Vmk7jJO0AEXFKeELKOzzyuZxJY4brA/wZT5fc1Yf
         LAMtyIiV9OD9cT0jjZ1JPA0hDprM4jnMPHln7aVB447JL6rxkh6/C3y14k5szEhDX3Jp
         LE6kT1OEd5XgB8fW9Cykh42V9clB6iO3F+Atvr8JVnLMfWsXJQ1Hw0PyjDTjn55GxUaO
         OnqZcriK9NoYW+Sf4XC3BIjQQtTH859skHhdfINEgBW72k+slIgUkSf13s5rD1uGG4Vx
         VVd5wUzs48WDbTHSp55F0pKK5sOG4pdUwdKApLTFr9sIfTroKqacAzSBH13RU4e6BgFT
         NOzA==
X-Gm-Message-State: AB4q+uGfvHA6j5HM+xfrRtTbYnw829dHFaXwCKQv8Z1YWe7rQvQdfe9F
	2bRnUOSRr/AweTCV01dpvjREdybNPhSJ2npfRDYXz9m6fmYFfrxsW9MnrE9x+Id7Udo=
X-Gm-Gg: AZFdTZedamaZyyIrHXpu1xOVaavhajkoZYMp+AZJq/qoRAns7vSUiSedSJ0FPnr5Ita
	EbAs6waSH9N0p/5Joy43y1oLPkUYZ3edQVLw5cnunZRYpdL6ISKZppRODC5nez8ivEfnXhGrevC
	6k8KJasBJDrhwDtSEtyTTz2kf57WE2abZ6WtV7P+t/3hXgR1ZcuhhEk+O3t7Jlvs265gfhmByBT
	2HqIRy1kzYHwDP53+8TQz68WRITz5XPXeoL+EluMKL/VreH2kkcEMr2wNWXOD2hG8f50DsCZ9cG
	TAadJ66rHH8lvGhzhBKCqnm4RX+Rjp0PcTnZI5O5UPLML8ZItUBaUGEVEPixZpYEGKX2vd+vcEF
	kGjMSjO2U9KQ8CFzImoRMHDkZx1nolR98V0XUEkSQLXhvLh0pSRrzt+GNprRZjw7b/c3k+ozR0i
	HIIXNpkPUDV8STRtkcy7Qi3VB0uHy+41QNXc3HSUa5BePFlPu+2U2mEuR2JeaQQ4ryCv7u7hn9z
	OW5pkflCnqCvKXAz2M5dNUDKxAiJwtjA5Ng/5lrN89+aYqP17AhghN6wHVuWKudcyBK+hSs/jyd
	nE9vU4HqabqlZuJFhZAtou34eisTz6EV3Wo2xW4li5cvcCbai1jU6WWbMRzrAVA3ntSiXxIQrQK
	lkwYUTr0HDivw
X-Received: by 2002:a05:7301:6589:b0:38a:cc6b:bba4 with SMTP id 5a478bee46e88-38b277e5eeemr12209458eec.26.1798102731328;
        Thu, 24 Dec 2026 00:58:51 -0800 (PST)
Received: from sw07.internal.sifive.com ([4.53.31.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a366873sm49602768eec.18.2026.12.24.00.58.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 00:58:51 -0800 (PST)
From: Nylon Chen <nylon.chen@sifive.com>
Date: Thu, 24 Dec 2026 00:58:46 -0800
Subject: [PATCH v3 2/3] riscv: hwprobe: Report emulated misaligned vector
 accesses
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261224-riscv-vector-misaligned-v3-2-ccfa4e10bff0@sifive.com>
References: <20261224-riscv-vector-misaligned-v3-0-ccfa4e10bff0@sifive.com>
In-Reply-To: <20261224-riscv-vector-misaligned-v3-0-ccfa4e10bff0@sifive.com>
To: Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
 Shuah Khan <shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org, 
 David Laight <david.laight.linux@gmail.com>, 
 Nylon Chen <nylon.chen@sifive.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798102729; l=3616;
 i=nylon.chen@sifive.com; s=20260310; h=from:subject:message-id;
 bh=POaXYXQVc0DAuxi/Y2rNsmKqKnlsTPXrSlXZN69huq0=;
 b=pR5ze4FMaRQ2gbxG5p4kJVq4sD6bo8R4F7KS+tScyIIh0EZnT3loaLx/9+gR0Z050iJ6EyA01
 3v86rllPVaIDceg3IKhtu+jj9lXftJ945/WZKvUCu/h6KwGKjd7cepv
X-Developer-Key: i=nylon.chen@sifive.com; a=ed25519;
 pk=+xtFLLbXfGd50d5UhR9oBzLTh+JLft7T60t3u7YMZPI=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_005852_256605_677BB715 
X-CRM114-Status: GOOD (  17.88  )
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
X-Spam-Status: No, score=-18.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

RISCV_HWPROBE_MISALIGNED_VECTOR_UNSUPPORTED is documented as generating a
misaligned address fault. This is not the case if the kernel emulates the
accesses, but userspace should still be able to tell that they are
extremely slow and avoid them.

Add RISCV_HWPROBE_MISALIGNED_VECTOR_EMULATED, with the same value and
meaning as its scalar counterpart, and report it if the accesses trap and
RISCV_EMULATED_VECTOR_UNALIGNED_ACCESS is enabled.

Signed-off-by: Nylon Chen <nylon.chen@sifive.com>
---
 Documentation/arch/riscv/hwprobe.rst  | 4 ++++
 arch/riscv/Kconfig                    | 4 +++-
 arch/riscv/include/uapi/asm/hwprobe.h | 1 +
 arch/riscv/kernel/sys_hwprobe.c       | 5 +++++
 4 files changed, 13 insertions(+), 1 deletion(-)

diff --git a/Documentation/arch/riscv/hwprobe.rst b/Documentation/arch/riscv/hwprobe.rst
index 8454a6ae6fd1..3e63286c1cc8 100644
--- a/Documentation/arch/riscv/hwprobe.rst
+++ b/Documentation/arch/riscv/hwprobe.rst
@@ -338,6 +338,10 @@ The following keys are defined:
   * :c:macro:`RISCV_HWPROBE_MISALIGNED_VECTOR_UNKNOWN`: The performance of misaligned
     vector accesses is unknown.
 
+  * :c:macro:`RISCV_HWPROBE_MISALIGNED_VECTOR_EMULATED`: Misaligned vector
+    accesses from userspace trap and are emulated by the kernel. These accesses
+    are always extremely slow.
+
   * :c:macro:`RISCV_HWPROBE_MISALIGNED_VECTOR_SLOW`: 32-bit misaligned accesses using vector
     registers are slower than the equivalent quantity of byte accesses via vector registers.
     Misaligned accesses may be supported directly in hardware, or trapped and emulated by software.
diff --git a/arch/riscv/Kconfig b/arch/riscv/Kconfig
index bf3711f575df..3327c301dd9d 100644
--- a/arch/riscv/Kconfig
+++ b/arch/riscv/Kconfig
@@ -1083,7 +1083,9 @@ config RISCV_EMULATED_VECTOR_UNALIGNED_ACCESS
 	  task. Only accesses from userspace are emulated; misaligned vector
 	  accesses made by the kernel itself are never fixed up.
 
-	  Emulation is extremely slow, userspace should not rely on it.
+	  Emulation is extremely slow. Userspace should not rely on it and
+	  can use the hwprobe vector misaligned performance key to detect it
+	  and avoid misaligned vector accesses.
 
 	  If you don't know what to do here, say N.
 
diff --git a/arch/riscv/include/uapi/asm/hwprobe.h b/arch/riscv/include/uapi/asm/hwprobe.h
index 9a121ee3b436..dddb9b28a1ba 100644
--- a/arch/riscv/include/uapi/asm/hwprobe.h
+++ b/arch/riscv/include/uapi/asm/hwprobe.h
@@ -107,6 +107,7 @@ struct riscv_hwprobe {
 #define		RISCV_HWPROBE_MISALIGNED_SCALAR_UNSUPPORTED	4
 #define RISCV_HWPROBE_KEY_MISALIGNED_VECTOR_PERF	10
 #define		RISCV_HWPROBE_MISALIGNED_VECTOR_UNKNOWN		0
+#define		RISCV_HWPROBE_MISALIGNED_VECTOR_EMULATED	1
 #define		RISCV_HWPROBE_MISALIGNED_VECTOR_SLOW		2
 #define		RISCV_HWPROBE_MISALIGNED_VECTOR_FAST		3
 #define		RISCV_HWPROBE_MISALIGNED_VECTOR_UNSUPPORTED	4
diff --git a/arch/riscv/kernel/sys_hwprobe.c b/arch/riscv/kernel/sys_hwprobe.c
index b95daf7af362..e1df074c0e49 100644
--- a/arch/riscv/kernel/sys_hwprobe.c
+++ b/arch/riscv/kernel/sys_hwprobe.c
@@ -296,6 +296,11 @@ static u64 hwprobe_vec_misaligned(const struct cpumask *cpus)
 	if (perf == -1ULL)
 		return RISCV_HWPROBE_MISALIGNED_VECTOR_UNKNOWN;
 
+	/* The accesses trap, but the kernel emulates them for userspace. */
+	if (IS_ENABLED(CONFIG_RISCV_EMULATED_VECTOR_UNALIGNED_ACCESS) &&
+	    has_vector() && perf == RISCV_HWPROBE_MISALIGNED_VECTOR_UNSUPPORTED)
+		return RISCV_HWPROBE_MISALIGNED_VECTOR_EMULATED;
+
 	return perf;
 }
 #else

-- 
2.43.7


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
