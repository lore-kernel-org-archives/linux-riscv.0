Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94BB7606A31F
	for <linux-riscv@archiver.kernel.org>; Wed, 30 Dec 2026 17:24:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fdPQItUp;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RIPiCAWX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:MIME-Version:Subject:
	Date:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=889j12effX8+aLs7vMgcrjFniUjJ7e5s/FvWfYMl/BI=; b=fdPQItUpTJDUHpGrXSSp8gXVqm
	bc3asTDiQlixVqpxVFeH+RXhsnNEeOeCRLWHh9TL8MAZusuRCGETFp5QtdTR0qOzhylRwLHRAlLCz
	LklBSbRKMkk1FhJZWMeqB20Bfqza465NMBTxbw+wK5voZOHQXA2tyUSCsaskNL0x5O6J07VUJYX4f
	4A1WCtJf0AsavSlsfA6JL5rRhpC9mFb+xma+QYD+T4c3sNjdB2W1go1ZHvTJvbQ+mS8TbGAy+Xog1
	25EyAqesCYdI8qNJjQqyJ6/KHW6rMHwOWkotMB9b+fLjjLDoMbrgry7ymGN4J7mq6aQVGRHSmXMwO
	GIUNSFSg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xixPK-000000067Tg-1tos;
	Wed, 30 Dec 2026 17:24:14 +0000
Received: from mail-wr1-x436.google.com ([2a00:1450:4864:20::436])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xixPH-000000067TE-14Bf
	for linux-riscv@lists.infradead.org;
	Wed, 30 Dec 2026 17:24:12 +0000
Received: by mail-wr1-x436.google.com with SMTP id ffacd0b85a97d-4f1416dd8a2so3422564f8f.3
        for <linux-riscv@lists.infradead.org>; Wed, 30 Dec 2026 09:24:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798651449; x=1799256249; darn=lists.infradead.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=vN0ZrH5Nyt9fk/K9NQDka9ldfNoe5f1HOWEjUQ5lfB4=;
        b=RIPiCAWXoQQxePslBcT0Jis8XqUGdG8paXERVTXmvYwNFH/SEz1gyebdCtoZc80YMk
         FmwxaEFe5Twc4Nk3WI7IjR5dH2Bo1R1qafvLt9La6afiWzCeDW4FOdq0FSKF9ZGOrkxi
         KZmwajrRcEmdiz4+Ahmo4n977a4hpJvp+GdoVILgs4YwqE8BnaoKcizI3MhLXSFlA6u6
         W3z9ZhsMGe184KSTIV9kRFvS9hCKV53DyAIHYqayI8z3Ne2pxwiUqn0jTm7mJqRP7Gw6
         UAY/Fr2eCNB6xELTfRVtjT0B09iWp4YkEKfsqrVBk+XGyocyWKDS+yosPN7HuO//PwxX
         GAhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798651449; x=1799256249;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=vN0ZrH5Nyt9fk/K9NQDka9ldfNoe5f1HOWEjUQ5lfB4=;
        b=Yn+LHMX8wH59jkk+U1JY1vYspIxmIRUMDGFMAwA4JKrqieXaGRluCEH2c/wAAxWCv9
         l9q9HRjk5fk6isKMOSFTcuJznVXQFuwBBvxWEleoTV28MtUQW52X3DTqmDJ9cIZjSzwX
         pyiayJFeeCTtGYlVA542RDernOYfXOzMzbliFi0OVd9letcyjHK06Z0XRevwyX8DTYbC
         PpTyiJioq3IsNmxVQSacm1VAvViIdfL2B43BQgdpEgSkc5xpa75e9OEz015sN+sWTCPc
         /j5h/CZ/jsd7t92ffepVL8QHcGSi3WTQm92IYEXLrwkK/3IG8eotYpXB0eFr2RBfwYdr
         oPgg==
X-Forwarded-Encrypted: i=1; AL+hErEJLJ2DjNI2ykabXP+aHmwQcciViMvwuiZbr2ugWrePelntWvU4RSz73KfcD8BLZx3XhFUQf9XXGxf29A==@lists.infradead.org
X-Gm-Message-State: AB4q+uEU+xEHP8Syzfe3A0Uh+YjbuOXodLmnIFp0gfrjcco/vKf4TCH2
	iypSRGQtE3Fcp1/KJ+bu9G4Ja4a+GyYA6dX2r2kwXqyd8+jhCdD/bibf
X-Gm-Gg: AZFdTZeEwppoDjBk2yDMpFszZb28YDuTQpvGB9I5iCF+9qN5Np1D540W6u2dVdanFAR
	e4CYP3CnK4IVxAMeGHZ/sViNQNTQHOz9MzkhGTpzeXQUz2DMeVorhNRey6jZs48LvKdpOw46YnA
	KIWgI8YgGQVGe7V3gGPCMMVXA/71vl4CZD1SAMrISLSbJhKq6oNMIrknywp4U0zj5TVzu0voqzS
	FfafNVxp3+x4xZmjpKlj4yheibfBu7arBH/l6Y2NFNFGGRn1h3d5zB7gSJGPOSiBX7IXaJNjnUe
	3jKtM7ryLf8goyu5oVRYhEjp3VIStu0+9+zdSCX0xsktySzsmPFbScxX9LrYxa0JIbnzI7/r0Oi
	xALv1WauElTYI6wquJjNUhgavWPxOyrdKiZmAb33ozsabPnjbpa8+aVYEtihCAI4bgSNPQfZ9f0
	DegHevlWLifvE0FNifV2IhZ9OPRGR5yg1IK6EoyIEZQzvzkuZTcWf3Vd4oG/KOGg/vWpnGcWkIB
	hV751/jFA0NJNRLjZHqk4b4ckAQpBk5rpdv6NeMiChb5Wy3uWu8hVBJ64O+xo9NB5mUNC2kX1dd
	80YDTg0g5083XIEZJ/PowQ2IWnaaVdosleC013+t07FT+0aOWaAMVoULsfNLeBbShtHQY7l+xSw
	tNkf81iv6tRWLHsa5Tm2Ex4EqQee4yZcY
X-Received: by 2002:a5d:5f83:0:b0:4eb:b329:ea72 with SMTP id ffacd0b85a97d-4f00ddf4d7fmr46448167f8f.21.1798651448838;
        Wed, 30 Dec 2026 09:24:08 -0800 (PST)
Received: from [127.0.1.1] (55.red-83-35-21.dynamicip.rima-tde.net. [83.35.21.55])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1426d1134sm47560000f8f.35.2026.12.30.09.24.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 09:24:08 -0800 (PST)
From: Antonio Arias <antonio.arias@gmail.com>
Date: Wed, 30 Dec 2026 18:22:41 +0100
Subject: [PATCH] riscv: selftests: Skip pointer masking test when
 unsupported
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261230-pointer-masking-test-skip-v1-1-aad4b1bcf993@gmail.com>
X-B4-Tracking: v=1; b=H4sIAOA9NWsC/x2MwQqDMBAFf0X23IUkDSr9ldKD6FMXMYZskELw3
 w3eZg4zhRRJoPRpCiWconKEKvbV0LgOYQHLVJ2cca11b8PxkJCReB90k7BwhmauGLlH5ydnjR9
 7UO1jwiz/5/39XdcNG/fV2msAAAA=
X-Change-ID: 20261230-pointer-masking-test-skip-8e74d2104c8e
To: Shuah Khan <shuah@kernel.org>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>, 
 Charlie Jenkins <thecharlesjenkins@gmail.com>, 
 Samuel Holland <samuel.holland@sifive.com>
Cc: Palmer Dabbelt <palmer@rivosinc.com>, linux-kselftest@vger.kernel.org, 
 linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Antonio Arias <antonio.arias@gmail.com>
X-Mailer: b4 0.14.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_092411_311375_C8A6ECBE 
X-CRM114-Status: GOOD (  10.72  )
X-Spam-Score: -1.1 (-)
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Pointer masking is an optional feature. When the kernel does not support
it, the test skips all the PMLEN checks, but then bails out with "Failed
to enable pointer masking" and is reported as a failure. This is also
seen on real hardware without Ssnpm, such as the SpacemiT K1 [1].

Query PR_GET_TAGGED_ADDR_CTRL before setting the test plan, and skip the
whole test if it fails with EINVAL. Failing to enable pointer masking
when it is supported is still reported as a failure.

Tested on QEMU: the test is skipped without Ssnpm, and all 61 checks
pass with it.

Link: https://lore.kernel.org/linux-riscv/20261201181104.1436476-1-frederic.mahe@cirad.fr/ [1]
Fixes: 7470b5afd150 ("riscv: selftests: Add a pointer masking test")

Signed-off-by: Antonio Arias <antonio.arias@gmail.com>
---
 tools/testing/selftests/riscv/abi/pointer_masking.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/tools/testing/selftests/riscv/abi/pointer_masking.c b/tools/testing/selftests/riscv/abi/pointer_masking.c
index 2d540af7b558f0d39aa5cf8399fb0b1ba9d98a85..06083c5f00699eb8b17739996aacce44bf2658b7 100644
--- a/tools/testing/selftests/riscv/abi/pointer_masking.c
+++ b/tools/testing/selftests/riscv/abi/pointer_masking.c
@@ -336,6 +336,10 @@ int main(int argc, char **argv)
 
 	ksft_print_header();
 
+	ret = prctl(PR_GET_TAGGED_ADDR_CTRL, 0, 0, 0, 0);
+	if (ret < 0 && errno == EINVAL)
+		ksft_exit_skip("Pointer masking not supported\n");
+
 	for (int i = 0; i < ARRAY_SIZE(tests); i++)
 		plan += tests[i].nr_tests;
 

---
base-commit: 5789f030ad976beaa78f5231fca6a6c0409853ea
change-id: 20261230-pointer-masking-test-skip-8e74d2104c8e

Best regards,
-- 
Antonio Arias <antonio.arias@gmail.com>


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
