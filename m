Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2257606A695
	for <linux-riscv@archiver.kernel.org>; Mon,  7 Dec 2026 15:26:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HLvUDVuV;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R8N+nxKm;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z/V8BaUZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:To:From:Subject:
	Cc:Message-Id:Date:Mime-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=eJ4NzmG4fjyiiTdlKs++vMjXH2+0nHMKwdxkyhoxGH8=; b=HLvUDVuV8FG3U41riSJ1hiojkN
	/CvokeIwVdqianWwGFLvCC+kZ7so2vrRkLDcI5wWC4b4pLrU+aJ9mRhmCG+1gPimaFauw+Tk/Er+8
	EgmQsrHpeCvlU0e4SEh8x1/Fv8ACIJXEC/ena4LuP7PQCtAPQ9yU1yol8NDTYT/LD6Et6rx/DYVky
	DZCwvymm+T4tJhacPEQYf/Tcj3PGSiQPZSowSPzGpV4bBI0diZVaUgt0w1j488XMz1cxN4BAYcHG0
	9QU6UPNkH4trjw7Kg1JXiIHJWN87glRvgPZaTHW1ZM3+ZR9IPLyqp/griTqXKnTJdhQNk56gFiqby
	7x7lhfMw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaabT-000000069w2-47yQ;
	Mon, 07 Dec 2026 15:26:11 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaabS-000000069vC-0Wxf
	for linux-riscv@lists.infradead.org;
	Mon, 07 Dec 2026 15:26:11 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7CxdFj1751395
	for <linux-riscv@lists.infradead.org>; Mon, 7 Dec 2026 15:26:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	iLRFLMxreMAVYyQODDrKOdf492WO/VNv4nZTAyhIW48=; b=R8N+nxKm3SafXO4K
	8029WYlxVL+Pae5791LKUqrIVxpXYS4rbI92HLxVsun5yW6F0Oh01N/XJ0E1oH+w
	Kz5wY1m/3p4+HZtktfM+ShGaWuQdFQgMR3sktksru31ipwnKIaMDRVZ44yCy/Sdi
	g7Z9AlaXhEbgeiB85P/5Z8jewZ3wqCEPKLqDfbWimxk8EpS26dn2lEM8I1XTHt/O
	76p4LQpf0G4e/pDjy1ICjfm9YyoIyI/tLTtkIyVW7H+lHDQGTPDvDHoWSIE1ZEu/
	VzXqQQ0HeyDZYQqo8gGIysDRjQWsSabKg0hB4U61lWM/vAiJmClTa+fpRMJbq8Yy
	uFlnew==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdw9vrjv1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-riscv@lists.infradead.org>; Mon, 07 Dec 2026 15:26:08 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8dfc23cde93so1396980b3a.0
        for <linux-riscv@lists.infradead.org>; Mon, 07 Dec 2026 07:26:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796657167; x=1797261967; darn=lists.infradead.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=iLRFLMxreMAVYyQODDrKOdf492WO/VNv4nZTAyhIW48=;
        b=Z/V8BaUZIzNhp7ACXvTJF2RyIHTIZQlnehYc4y9aS7XdMWWY3nNPZcSc6koCblgfMm
         RWPyJ1XmBYiw+p+HQJimzUa/OwIgR8Gb0yiV9byd1O+gpweHnXqp3NLyv74dJUbZQRlB
         Un9+RXm5eKrFLyVfLNS4MPPoz2313LeMYPz7LaVZvV/PY94zCJsSR5UMrtdHYzaG6nc+
         RHJrSU1ZS80grZwTL3w5cZp7GL3Zubxw71nKRdlE9lghk0XmbVVQWiEOdzleczEyJ1lR
         OzfzSqY0/QlFWJMSSWMztKXmmHornnRjH9IKcmYikWF158aRokvUrKsp2L2Dez7qm3DU
         msOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796657167; x=1797261967;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iLRFLMxreMAVYyQODDrKOdf492WO/VNv4nZTAyhIW48=;
        b=NAN2VSr5OxJ3DtrK5hAybS5Aw+qlZD4Umr5pF9YVJdGupykXwvhbVPP65kaNWoIYbr
         kK8YE/nYLA0a5UT4R5ZaZ2LDw086vUmp1ZNpZSVU2CKk9PBDI0Ja8s4DZ+eSO1hiJRKj
         lUtu2oGt133rRwtvHUnT13gtJXtGD1oxdYgucoUSMQoQ3lXS0dXuMyvZbJtyyCyyzDeX
         58ZMA86mzhg1YDdLub2frh0WiMtoJsGc4VzGK9NEUC+XpwHbJSb0l2EC4O3srVmer6VO
         5ZfxhfIKyXWovYVJ22o5EvZ2mJyANoxZ6j5BrS2LD0yCpLxoxwlvGVCCNmb8WrMdGT6t
         5urg==
X-Forwarded-Encrypted: i=1; AL+hErFd+f06QrAqszrnJzowgWjIo/mJ7Sr8j1cOqtagtCUg2WWlNpOBtvKQ2lrZpknwwcz42XNU9Srntvkt+Q==@lists.infradead.org
X-Gm-Message-State: APuU4Z/Up4mmEP+qC5gmMp86BQ7tIMs54KZjbogdWrCe+1MeUH6Df+iP
	P6U6rLvZamqR/M1KERvDZmM9UPFXcZpBBsi4EUWlqRf9P79jte6/llZPpFf5Wdt2YEvnP/dmhN+
	wJi7gdmV02ugjiVMVK8ujxPvbY5BbIA7f2Txl5aJUG4svova1AxHV1GwSj22kiOR/Qjc6NMw=
X-Gm-Gg: AZFdTZeU3fkFcFeingOx0XwQ3001Cs6pIKJLuwfhaDU2CJybEGvt10wXJammElPGKe0
	3aK6IA89Nya+qejjqmfoHgwXcgLM3quLbK/TSk+ilnoDKcrlDijKkRKFAgwahX0eKigJxQao+j3
	w9wM5J68cVBD3/lYyZtcmvL3acnMv2cEyg4yipSXNzhWisT1RgL8e33eXxp8SU4hZjhDj5HY9ct
	5ownI62jCBsShxPHE3nQbXspNKNjBSoc8m/XAWv4HzxbbYIBhSaH0Z7HUHyxSOAVQeBGZ0qDbG1
	1Z/VCUfqAHtzzz3fL77zSUoP4rtDuqDd6Anp6tGhDT2E/I9b4T+T3Mpy59u2RgGxGWwYINLnDHF
	JJUmznGHuNV9H91oGxTaaIrDEphwLtFXKZGG4g2LJNoht2GQS1yFK6A==
X-Received: by 2002:a05:6a00:4386:b0:8e0:9410:438d with SMTP id d2e1a72fcca58-8e0941046dcmr4778971b3a.0.1796657166886;
        Mon, 07 Dec 2026 07:26:06 -0800 (PST)
X-Received: by 2002:a05:6a00:4386:b0:8e0:9410:438d with SMTP id d2e1a72fcca58-8e0941046dcmr4778937b3a.0.1796657166302;
        Mon, 07 Dec 2026 07:26:06 -0800 (PST)
Received: from localhost ([104.234.142.172])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de120fdd0csm6162432b3a.20.2026.12.07.07.26.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 07:26:05 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Date: Mon, 07 Dec 2026 23:25:51 +0800
Message-Id: <DNELT146JJU6.3U5AAYZVQK4QM@oss.qualcomm.com>
Cc: "Shuah Khan" <shuah@kernel.org>, "Paul Walmsley" <pjw@kernel.org>,
        "Palmer Dabbelt" <palmer@dabbelt.com>,
        "Albert Ou" <aou@eecs.berkeley.edu>, "Alexandre Ghiti" <alex@ghiti.fr>,
        "Sergey Matyukevich"
 <geomatsi@gmail.com>,
        <linux-kselftest@vger.kernel.org>, <linux-riscv@lists.infradead.org>,
        <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH 0/3] selftests: riscv: expand vector ptrace coverage
From: "Ze Huang" <ze.huang@oss.qualcomm.com>
To: =?utf-8?q?Fr=C3=A9d=C3=A9ric_Mah=C3=A9?= <frederic.mahe@cirad.fr>,
        "Ze
 Huang" <ze.huang@oss.qualcomm.com>
X-Mailer: aerc 0.22.1.r2.gd81c772c
References: <20261206-wip-riscv-v-ptrace-expansion-v1-0-51d0c099d4ac@oss.qualcomm.com> <20261207141706.415962-1-frederic.mahe@cirad.fr>
In-Reply-To: <20261207141706.415962-1-frederic.mahe@cirad.fr>
X-Authority-Analysis: v=2.4 cv=bd7+w+PB c=1 sm=1 tr=0 ts=6b16d010 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=ZcjywweaKgzlhx7i7WRuEQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=youbC0imLoITvE30XYIA:9 a=QEXdDO2ut3YA:10 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA1MSBTYWx0ZWRfX4wHym5ur4ASx
 WxUQwiG06wk3TxFNg/Kol2ufXeWN4oeQi+gLt4CFnzZ0YIyoTvg+8bjOFhhuZzBS45O133ecPrt
 bY1x0cXg0F6gGdIrCXF+XiZPXdAueifjuXu8Bxd6ad6/kgg25lPCnswW4YW1jg1BlaZiwmhhfEs
 MR7JcnVSzlmvcI69Aj3/kOVVxHRj8w+T/9+wmc5r870uUji5ywVl5MiD7rjHMxMHMftCPrMa0TV
 GAHeAWIyeIZ4Q7oqglIBfutJQOCl1TrhLaSNEoW6SoxiOdMREweNElWFczLhfQ2nEtdgUaJNPL0
 7ynvI9Kjuuoozq63rAewUygW/2bmFkF2OQ70dWKCCSlYZ3oQxCEnFXrLXk6Hp4kIGD+NrRozuoC
 AfuM7aL5yQJdo9pnl7E1lRT6101SbTiqmHYOzXkg412q6+p/V2tdmYxCrCmYaGSx8dPcYRhm9Kt
 //zlV3qSSinbnD+SiFA==
X-Proofpoint-GUID: QZrZFhG6XEdjVo85bVt8qz6d6VIjTAjH
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA1MSBTYWx0ZWRfX4qKbP6wYqRU2
 LGUJDceyRpMQQbvVQ8+Hm0Z7ZO00BhW5PA73womyac3xWa1BESCpGcl5dCGZ/3ozzCAG1d32yYy
 0wmKl6c+gQ2iwH94bruJrUKx8uddRK8=
X-Proofpoint-ORIG-GUID: QZrZFhG6XEdjVo85bVt8qz6d6VIjTAjH
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 phishscore=0 lowpriorityscore=0
 impostorscore=0 bulkscore=0 spamscore=0 clxscore=1015 malwarescore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070051
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_072610_281148_394318DF 
X-CRM114-Status: UNSURE (   8.98  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gTW9uIERlYyA3LCAyMDI2IGF0IDEwOjE3IFBNIENTVCwgRnLDqWTDqXJpYyBNYWjDqSB3cm90
ZToKPiBIaSBaZSwKClRoYW5rcyBmb3IgdGVzdGluZywgRnLDqWTDqXJpYy4KCj4KPiBUZXN0ZWQg
b24gYSBCYW5hbmEgUGkgQlBJLUYzIChTcGFjZW1pVCBLMSwgVkxFTiAyNTYpLCB2Ny40LXJjNjoK
PiB2YWxpZGF0ZV92X3B0cmFjZSBwYXNzIDE0LCBza2lwIDYsIGZhaWwgMC4KClRoZSBzaXggc2tp
cHMgYXJlIGV4cGVjdGVkLiBGb3VyIGNhc2VzIGFyZSBzcGVjaWZpYyB0byBYVGhlYWRWZWN0b3Is
CmFuZCB0aGUgb3RoZXIgdHdvIGFyZSBza2lwcGVkIGJlY2F1c2UgVkxFTiBpcyAyNTYgYml0czoK
Cgl2X2Nzcl9pbnZhbGlkLmludF9sbXVsMSByZXF1aXJlcyBWTEVOIDw9IDE2IGJpdHMsIGFuZAoJ
dl9jc3JfaW52YWxpZC52bDEgICAgICAgcmVxdWlyZXMgVkxFTiA8PSAxMjggYml0cy4KCj4gVGVz
dGluZyBkb25lIHdpdGggdGhlIGhlbHAgb2YgQ2xhdWRlIChBSSBhc3Npc3RhbnQpLgo+Cj4gVGVz
dGVkLWJ5OiBGcsOpZMOpcmljIE1haMOpIDxmcmVkZXJpYy5tYWhlQGNpcmFkLmZyPiAjIEJQSS1G
Mwo+Cj4gRnLDqWTDqXJpYwoKVGhhbmtzLApaZQoKX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX18KbGludXgtcmlzY3YgbWFpbGluZyBsaXN0CmxpbnV4LXJpc2N2
QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9s
aXN0aW5mby9saW51eC1yaXNjdgo=
