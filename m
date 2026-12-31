Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C960606A689
	for <linux-riscv@archiver.kernel.org>; Thu, 31 Dec 2026 14:44:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vY5QbN0n;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tShFHWjV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=MFM8EeqXbmUXYkrLkLgOgTm0QtOYTqgonR0hBFPNEJo=; b=vY5QbN0nA710rZd5GIjMNgFpOC
	NSlu/M4smNRn654rivIOgAbu5DMlqZ7sDzqd1b7oqsb7uNmR6z/MKyljd1YkpdwMqNX0NdKDentfs
	wnaDzfv0kvwpDt2f4B9dAtnR3pev4G7JefvUgP9I8EHRkP/hutemRQqGNuZJOErfi5rHLK0nHIkBj
	Dd1U3MKbC3h139YwDCGVdL10mKXGxZYblwTwE/XePeQCrP3khPNwEzuXb2OENAHq0JjiFfj3704Y6
	UhCtcMWQKJXTBVPveFoST7RReVOhOOugvAfXBGjef4kO30DLvixd435BOrDiZ5ZDKVwHcRn35H7N7
	5sXihcJQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjHOC-00000000Clm-2VsI;
	Thu, 31 Dec 2026 14:44:24 +0000
Received: from mail-wm1-x32a.google.com ([2a00:1450:4864:20::32a])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjHO9-00000000ClS-3jRz
	for linux-riscv@lists.infradead.org;
	Thu, 31 Dec 2026 14:44:23 +0000
Received: by mail-wm1-x32a.google.com with SMTP id 5b1f17b1804b1-4bdd71a0288so53471695e9.1
        for <linux-riscv@lists.infradead.org>; Thu, 31 Dec 2026 06:44:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798728260; x=1799333060; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Qy/eAm9jT+IINy9Db+UCVAs4G+Td1cN+WUWNrOE/Ejg=;
        b=tShFHWjV5wBRIVZxeUnq0ec/5dtNN48DVr0it3cd4NdnsI3CG9nq+z50Sq1mpNmO2u
         vBBAQ/+VCaBkSDoBtfXrWPMJy2yxm7/rhRUInqlR/v4PTJ6X5FqaSF8+QatPkPJHipAU
         Qa8tIhPQeRKZjrdczYwass99k/SmMfR64i9IDiBJ3NWU/UklhXXHW50CUWn4SLvMPSJK
         Yd5OpRhdhAKlF8rR7I5c+h51hCC0dlkrq949u0eLTX2fu517LzmRxLpk+EJAnZ6t4cWG
         T2lKZuRXQL87RBzA1HutrTrfIbquPI84lWJaH3m4fjJY5E5FWO6znP+VRk6yXfdUPiZB
         smuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798728260; x=1799333060;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qy/eAm9jT+IINy9Db+UCVAs4G+Td1cN+WUWNrOE/Ejg=;
        b=i/tx0rT/pHzSrPDdQymYU6ISoAYVHyDqg0mjLYGQGVyhuyBOETYLMVwMAuPgdAT2Js
         M1QLlKuCzEqfswWCUvQtW+IvB+zieTR7x+GU5052m9lOebBijlcVqnS0ZlzWV3DraWO2
         nN6hD01mRKVspBRbe8qrIf7KV5JlWrfuL0jo8h9pKB/E6ANuS4W5SBnt3zekwbQNNJN6
         1JiedCwuoIxYZ4dpL3DcuWqhluRdnRBNWiQuiMLKLfbt+fplu4xTeYc8yIHCxk3ctptC
         O5RWGiH+w4oWpFXxvywyrC3VtyppT/1oQtrQOmWfwWBhmhjEDfx1thnC2mqVVC+yh/gz
         E6ZA==
X-Forwarded-Encrypted: i=1; AL+hErELA8Gz1vNMbzv6P4WuOV+Y3Cy06O7076kpykFSpw7pb88Nm6KCnt1IgAiGxBVhf6j4KNvo42ztw698ww==@lists.infradead.org
X-Gm-Message-State: AB4q+uEACnTmAvlvKcAEhB78Kz7fubuOYZE5vxVEsV2RQQL2GtEPGl6y
	we23bJ+9VCD+2g0vp0nFrSXQWUa1YOC0owlx6AT9alwj95pISmfIpkhm
X-Gm-Gg: AZFdTZfBuDKvM1QpLCcaizMRDBLAYbsotZyW0GCA+xo/xuDSbBkVk6OD2IkQEbGKbPc
	TnRpfcmQdEWEtZm3gqmS2fAzG8rPJzfRX+dHmMdwMy8GGoiRS009f+2XNNbNetg14g/aabKPANa
	aW2u2XR7g6iuu/NG/S0MDnMbOcY+nqpgSF+H2mQnjTvOLv1jSBxt63r13J8HWHHC8zpgPZGbRKW
	TxQMmrS2532fffGfI7+2lcRi+hJ2VfW4AoZc4T2GBM9n815VsH5PfJFHwNcwmbTD+wGdwcOFgOg
	EJ2sI1kPyVboAroxVAH/S0X8V7zXlhdre2ZdiusbU3Za2bXTq1h+4DsGpg7A6ojAXEX0ZvsxVKe
	yKb+61FlFy1UoN1hxhb1lkR7Lgfv1/wDcxuh/exfvFvsc+Jgzv3EF6FGx+xiaqSFhK3Q+hUEovJ
	ogLMohhyDdKh5sagEF9Jed2I7k8xtCWpjsXUYVuy1HfhztaAbtYSMHqTOh8s4vXVufjbp/m1O34
	/diUfVt16T0ahLUfJC1Cf8+60nOtcZeKmobuiQLUJpAgNnCeTLQyoTSeh0oLo8mkr0rjybn2Gse
	UNugaJ8yuEF8Ze6a0NAnv87u+kPXqAfpeknlGl0Wx6/C7wV+GnS6kldP6qv9NrTl3dRaR/KOySj
	TwevNBZ4NR9fljQE0jidKIlJNMOcBSB+60Pqu9NH1JJ7nvBgYUJyBqA==
X-Received: by 2002:a05:600c:34c3:b0:4bd:bf05:dc7e with SMTP id 5b1f17b1804b1-4bdcf85b852mr462694885e9.2.1798728259676;
        Thu, 31 Dec 2026 06:44:19 -0800 (PST)
Received: from jp-linux.Home ([2001:8a0:f59c:a900:3d08:6abd:3676:d81c])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5d788e9sm688759985e9.5.2026.12.31.06.44.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 06:44:19 -0800 (PST)
From: =?UTF-8?q?Jo=C3=A3o=20Peixoto?= <joaopeixotooficial@gmail.com>
To: amirreza.zarrabi@oss.qualcomm.com
Cc: jenswi@kernel.org,
	sumit.garg@kernel.org,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	rahul@summations.net,
	anup@brainfault.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	marouene.boubakri@oss.nxp.com,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	op-tee@lists.trustedfirmware.org,
	linux-riscv@lists.infradead.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH RFC v3 8/9] tee: optee: bind RPMI services and negotiate backend capabilities
Date: Thu, 31 Dec 2026 14:44:10 +0000
Message-ID: <T8-RPMI-review-p8-3c0f0da2458f@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261012-rpmi-tee-service-grp-dev-v3-8-975b574667e2@oss.qualcomm.com>
References: <20261012-rpmi-tee-service-grp-dev-v3-8-975b574667e2@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_064421_930348_FF61EB81 
X-CRM114-Status: UNSURE (   7.30  )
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgQW1pcnJlemEsCgo+ICsJcnBtaV90ZWVfZGV2X3NldF9kcnZkYXRhKHJkZXYsIG9wdGVlKTsK
CkkgY2FuJ3QgZmluZCBycG1pX3RlZV9kZXZfc2V0X2RydmRhdGEoKSBvciBycG1pX3RlZV9kZXZf
Z2V0X2RydmRhdGEoKSBpbgp0aGlzIHNlcmllcywgaW4gdHJhbnNwb3J0IHYyICh0aGUgb25lIHRo
ZSBjb3ZlciBsZXR0ZXIgbGlua3MpIG9yIGluCm1haW5saW5lIGY2OTAzNWM4MWQ3NC4gRG8gdGhl
eSBjb21lIHdpdGggYSBuZXdlciB0cmFuc3BvcnQgdmVyc2lvbj8KCj4gK3N0YXRpYyBzdHJ1Y3Qg
cnBtaV90ZWVfZHJpdmVyIG9wdGVlX3JwbWlfZHJpdmVyID0gewo+ICsJLm5hbWUgPSBEUklWRVJf
TkFNRSAiLXJwbWkiLAo+ICsJLnByb2JlID0gb3B0ZWVfcnBtaV9wcm9iZSwKPiArCS5yZW1vdmUg
PSBvcHRlZV9ycG1pX3JlbW92ZSwKClRoZXJlIGlzIG5vIC5zaHV0ZG93biBoZXJlLCBpbiBzdHJ1
Y3QgcnBtaV90ZWVfZHJpdmVyLCBpbgpycG1pX3RlZV9idXNfdHlwZSBvciBpbiB0aGUgdHJhbnNw
b3J0J3MgcGxhdGZvcm0gZHJpdmVyLCBhbmQgOS85IGRvZXNuJ3QKYWRkIG9uZS4gV2hhdCBzaG91
bGQgc3RvcCB0aGUgYXN5bmMgbm90aWZpY2F0aW9ucyBhbmQgdGhlIHNpZ25hbCBidXMKYmVmb3Jl
IGEga2V4ZWM/CgpJIG9ubHkgcmVhZCB0aGUgY29kZSBhbmQgaGF2ZW4ndCBidWlsdCBpdC4KClRo
YW5rcywKSm/Do28KCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fCmxpbnV4LXJpc2N2IG1haWxpbmcgbGlzdApsaW51eC1yaXNjdkBsaXN0cy5pbmZyYWRlYWQu
b3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcmlz
Y3YK
