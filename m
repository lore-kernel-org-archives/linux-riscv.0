Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F295F606A338
	for <linux-riscv@archiver.kernel.org>; Mon, 21 Dec 2026 11:36:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QPa2/TK6;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S2s1O5IV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=HV5dEa+csWRgGseoxKdrxGYs6BRVVYAb/ginEVXEQ5k=; b=QPa2/TK6e5X8SMhoL8+7VU7zUt
	0umueqgFaPReSRjxgCuuN9fL+VMrhfcTtaCfrplSxEFL2XNus97UGcYMTsGuPJd/rqBN9w+maOLNs
	S5YdN9G+LJ4X2vx4bs8s0z4y1eq5gHkYrq0raZzs8/4uOuz9buj2A5Y2SrGWGUYXzMUCGsh2hZCTl
	CRjv8LUEIet4y1OAwHVlng+mCU+L6W72r+rdGKzPT3LCChZ56jAXvqtgWp9M3zcaPd/7AWDnSjCAn
	R9QNiQN1yqRuF6/WM6+xvTUkaxCi4F1s0Tnjip/bGBhkPtCkmEiph1eNJwMGGH22+SwhcA7X/UQxx
	MQxJcR0A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfbgw-00000007qUb-2EZY;
	Mon, 21 Dec 2026 11:36:34 +0000
Received: from mail-wr1-x436.google.com ([2a00:1450:4864:20::436])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfbgs-00000007qTW-4BwN
	for linux-riscv@lists.infradead.org;
	Mon, 21 Dec 2026 11:36:33 +0000
Received: by mail-wr1-x436.google.com with SMTP id ffacd0b85a97d-4ed5ab3b0bfso2452081f8f.2
        for <linux-riscv@lists.infradead.org>; Mon, 21 Dec 2026 03:36:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797852987; x=1798457787; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ptJTshiu29sqnbRCOub4S3kN0H/5XuqBsPYbMPM33Ic=;
        b=S2s1O5IV7NVfxVFpm62JIejqaAItM9epbG4lyulTeeOm3OgIU5wlCu1Zk2BO+mZryU
         Cu1JrZLmrEaOtJBHdEHQtsTwBN7ApuMHUDAilyDqBstgTaSJax3s/BPEe1lqGjQ0UkOw
         gMea43Tm1XZnCuLPto2aKcZjIOmMwvbOeTyio+XlgzokOnZP97jvGtSq4FoAkZ7Yc7u1
         F/LlDoEFTDfkVdFzrJL4LabRUBbK5J/d+e2Bwlf1NcOH3HjH0DdI+DaFRuJcprrx/Wfu
         zyLNgKbis5N7nqsvq9TnWiZLyXlHNpQRAF9eZ07XXT4obxoWWkWX4RdnKsPPPZtKMw1V
         hNRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797852987; x=1798457787;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ptJTshiu29sqnbRCOub4S3kN0H/5XuqBsPYbMPM33Ic=;
        b=DfXqC854diyI9g2SufXQ7hg2H/NqbMbAPYM1PhoXtsO4tDrgJskUuqclUuQC2flJey
         xLKexDqPV8UPneUzq06whjJpplLRJerG2EpKe/ntZ+uJZF5gGO7rckUiB1mqBrJ3U3eT
         9JEyIEpBNtVCV6xg4Evmt8PJV9a6gpbIJFoJt/4Al5uxtlI4MBPr90qHzVeqIeQRTOc/
         xfUNnd5S1voEPvmLEMtE331PSGEdA0RzQilzDfJ9U6KO2Fje7B71m37dXygWh4pF1T4B
         Lk+NxT+TbU5oX+kqUdZzC/TO9sZbJZsRiWHCmntj8cUbJZAP+0Lu3xHfIfjc2sPJ9Vpz
         xboQ==
X-Forwarded-Encrypted: i=1; AL+hErEmLGXkG9eYPX7uKyxf5P+qTG/ECMOA18pK/yEsFNHhN7A8mTufndu44oQqpgTkUi5K+GxofBnI097jxg==@lists.infradead.org
X-Gm-Message-State: AB4q+uE5cy13naBGJziIc+0VOj6SAj6go6jrzn5dFoa6RnPiZO4n3im8
	eDehBQkqmZTjEYirPGYuLuU9K/eiWGZwn9+qGVJ9oD14wK27Q2vlnQml
X-Gm-Gg: AZFdTZeevjf4JPXBWZPCsXczAVW1yGD9+2O9RFXKm9lWHXTqnQTKYb7267Tnt53czpl
	7OQdIE3CrIl/RNOluLWUGxwvke/jSxMF1ZlglIs07mOAIxqV8PDsK7y0lw+kUlCnxgb47y86aFo
	hdo6lEsmNu2Mki97siROEVV5Grb495WzsvG1cCNjz0/zXbo1XttK5IYgAseSrpEJ3UHkoFDjW4X
	eFCTxZHO8TvmhxKhQbyMz52tvZ/khQvWZGSrZ8Wpi3L/qw+UHiFHvcQLTBjzENhFDB7PuypjJCt
	Ps7elWb+NCxl4gJL1Iaw0LoI2wJdpB6dgRyAZCtEcCn/9lum4wRdojGdyy9V/7iymBsz5iBkeL7
	8rZ7cV2MldGacN8+Cpf9KHeAfIu/1YYPWgAgYo/dSppp3q0X3jWWiY7xmaZWnpzXK5BQ3z469XA
	QXnELb2abSxqK4Bq+UJdY/OdJvSmKfode3OFdcbf7zZck63A1xKnZoVeWfEVT3jRZuEtbpTcHTK
	9C/BBrwe/w8Z184oBJQEDqmnbCEqQcrZgPV5tNZv0sWFOlReUDPKT/R81CE1RXxND86u/O99xuh
	47/SYS0Wm5nyUcHwW9KrxolzyIKBINxTzwyVt5KVbI+C8q19OeeoJLyxoKECpLEaU4Q+5i6lsyA
	KNcBllvUth4v+D9uC
X-Received: by 2002:a05:6000:220c:b0:4ef:d9c8:f7b5 with SMTP id ffacd0b85a97d-4efd9c8f8c5mr4447771f8f.44.1797852986549;
        Mon, 21 Dec 2026 03:36:26 -0800 (PST)
Received: from sagge.tailf1e5a2.ts.net ([2a01:4f8:1c19:6102::1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efa786d8b7sm10839888f8f.12.2026.12.21.03.36.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 03:36:26 -0800 (PST)
From: Christian Sagstetter <christian.sagstetter@gmail.com>
To: Nathan Chancellor <nathan@kernel.org>,
	Nicolas Schier <nsc@kernel.org>
Cc: linux-kbuild@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	llvm@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	Wadim Mueller <wafgo01@gmail.com>,
	Masahiro Yamada <masahiroy@kernel.org>
Subject: [PATCH] checkstack: Parse RISC-V stack adjustments from llvm-objdump
Date: Mon, 21 Dec 2026 11:35:49 +0000
Message-ID: <20261221113605.3092575-1-christian.sagstetter@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_033631_678578_D25D6058 
X-CRM114-Status: UNSURE (   9.96  )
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With ARCH=riscv LLVM=1, make checkstack can silently miss every stack
frame. For the same instruction, GNU objdump prints "addi sp,sp,-992"
and llvm-objdump 23 prints "addi sp, sp, -0x3e0". The RISC-V pattern
only accepts decimal sizes with no spaces after the commas.

Allow whitespace after each comma and capture the full immediate,
including the 0x prefix, so the existing hex conversion handles it.

For init/main.o and kernel/{exit,panic,reboot,sys}.o built for
RV64, checkstack with llvm-objdump reported zero frames over 100
bytes before the change and 19 afterwards. The output matched GNU
objdump byte for byte and all 19 sizes matched GCC's -fstack-usage
output.

Codex identified the mismatch, drafted the fix and commit message,
and tested the change.

Fixes: 1fd49a0b5c43 ("checkstack: add riscv support for scripts/checkstack.pl")
Signed-off-by: Christian Sagstetter <christian.sagstetter@gmail.com>
---
On the same RV64 vmlinux built with GCC 14.3 (tinyconfig with KALLSYMS
and compressed instructions enabled), make ARCH=riscv LLVM=1 checkstack
reported 0 entries before this change and 524 afterwards. With
MINSTACKSIZE=512 the count went from 0 to 16. At both thresholds the
patched output matched GNU objdump 2.43.1 byte for byte with both the
default llvm-objdump 23.1.7 output and --no-print-imm-hex.

 scripts/checkstack.pl | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/scripts/checkstack.pl b/scripts/checkstack.pl
index f8011e789..8373bfa14 100755
--- a/scripts/checkstack.pl
+++ b/scripts/checkstack.pl
@@ -102,7 +102,9 @@ my (@stack, $re, $dre, $sub, $x, $xs, $funcre, $min_stack);
 		$re = qr/.*save.*%sp, -([0-9]{1,8}), %sp/o;
 	} elsif ($arch =~ /^riscv(64)?$/) {
 		#ffffffff8036e868:	c2010113          	addi	sp,sp,-992
-		$re = qr/.*addi.*sp,sp,-([0-9]{1,8})/o;
+		# or
+		#       0: c2010113	addi	sp, sp, -0x3e0
+		$re = qr/\baddi\s+sp,\s*sp,\s*-(0x$x+|[0-9]+)/o;
 	} elsif ($arch =~ /^loongarch(32|64)?$/) {
 		#9000000000224708:	02ff4063		addi.d  $sp, $sp, -48(0xfd0)
 		$re = qr/.*addi\..*sp, .*sp, -([0-9]{1,8}).*/o;

base-commit: 64d0b2eb8742862beb59c400a33fafcf924f1165
-- 
2.53.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
