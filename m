Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68E27606A31D
	for <linux-riscv@archiver.kernel.org>; Tue, 15 Dec 2026 08:55:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RNGi1mul;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=OCyaqjhW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=WU4XnuP0/3/Dc7JoKrb4Lxvo60+3lcJsfGVVfm546O4=; b=RNGi1mulGESJ9IXIIL74fon6HP
	sD0TLRMi8LAV7NeLJAEz41kMmSt1amXVle81TUuq3sbE0X4SaclAhF7zjgS0qwiJbXbeG+oLhGe0C
	9toeDLj2m8LELIii/eH/UBVOQR7+b6Y2GppwnRqLLgxcdw2MIBaJusz/eZ/0sVAqFgnhXerEvW+8E
	nHKeNbYMGtloFLHGTUOFGJPEUWD0D0OYO2c8eBHoTOyoi+dmnTxyVvCpKo+ShQ6GFWcNwdjV04Fx5
	JcnFkvW62e17Ul0vXpzESWXPEbvJljwcx2AlCRt4EMWfKzOGEk1iCa9AmTHWx5BGAejP6/iOSdOPG
	szYfCbMA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdOJI-00000009xYV-0crR;
	Tue, 15 Dec 2026 08:55:00 +0000
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdOJF-00000009xXl-2BlY;
	Tue, 15 Dec 2026 08:54:59 +0000
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3UBdn1815579;
	Tue, 15 Dec 2026 08:54:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=Y35j3t
	eAxnmfSyA+25UEXyYCOb6l/I+JgQgjTJv6+J0=; b=OCyaqjhW05p5WznHc59tbh
	FJVcb0pB7uwlQQafJFY4AZEuis5k8FcAGodReUgx4oKXUpsoXYW9DQMZlQZGje+a
	SFAtaAwlJ+J01/ymwvkH3bgsXHb5590HMhmFzFZ5+xIfChuW1GP2d80RLcmZj6kQ
	DAynhMtxSJ5IoMXBz9B8KqSzj2In94QgOYDo1MgaL110vnFxUtxBj9+8daLZMkUw
	gREpabugN50S7knpu3fLtdDKhaquDahuVSw58Nv0gnQY33BPVZfSxCnVMdLTlhtF
	4yexjyYVoP4qWVQnj+MxQBSk4E8aIMw7dsNLDnsQi6zWd+ksu0hAFEjLkysZ9lSg
	==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyemecmp-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 08:54:20 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF86O3R1867331;
	Tue, 15 Dec 2026 08:54:19 GMT
Received: from smtprelay06.dal12v.mail.ibm.com ([172.16.1.8])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jhk9ygd53-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 08:54:19 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay06.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BF8sI5T8061364
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 15 Dec 2026 08:54:18 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id F064F5805D;
	Tue, 15 Dec 2026 08:54:17 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 8F9215805A;
	Tue, 15 Dec 2026 08:54:11 +0000 (GMT)
Received: from [9.68.10.25] (unknown [9.68.10.25])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Tue, 15 Dec 2026 08:54:11 +0000 (GMT)
Message-ID: <cf578bf2-672f-4e60-93dd-a4b59343d1f4@linux.ibm.com>
Date: Tue, 15 Dec 2026 09:54:10 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH v4 06/15] x86: unwind_user: Support Minimal DWARF CFI
 user unwinding
To: Ian Rogers <irogers@google.com>, linux-kernel@vger.kernel.org,
        linux-trace-kernel@vger.kernel.org, acme@kernel.org,
        namhyung@kernel.org, dylanbhatch@google.com
Cc: jpoimboe@kernel.org, rostedt@goodmis.org, peterz@infradead.org,
        mingo@redhat.com, tglx@kernel.org, bp@alien8.de,
        dave.hansen@linux.intel.com, x86@kernel.org, hpa@zytor.com,
        catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com,
        linux-arm-kernel@lists.infradead.org, pjw@kernel.org,
        palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr,
        linux-riscv@lists.infradead.org, hca@linux.ibm.com, gor@linux.ibm.com,
        agordeev@linux.ibm.com, borntraeger@linux.ibm.com, svens@linux.ibm.com,
        linux-s390@vger.kernel.org, arnd@arndb.de, linux-arch@vger.kernel.org,
        shuah@kernel.org, linux-kselftest@vger.kernel.org,
        linux-perf-users@vger.kernel.org, wnliu@google.com
References: <20261214233628.2800829-1-irogers@google.com>
 <20261214233628.2800829-7-irogers@google.com>
Content-Language: en-US
From: Jens Remus <jremus@linux.ibm.com>
Organization: IBM Deutschland Research & Development GmbH
In-Reply-To: <20261214233628.2800829-7-irogers@google.com>
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzMyBTYWx0ZWRfX176h9VeMTq6p
 6SaX1nj2+BK6vKukqJxDLBuhedDtkRiDzmzH6LFVscn0+91rQCdQReaCWmxDW6MTvSImssFG8b/
 cTUyykJmiN/+6M5zX6OLtF/vqJ6MBJo=
X-Proofpoint-GUID: anEmqS2gLnxjViRmX1wsqG1bCnS0zeth
X-Authority-Analysis: v=2.4 cv=Z4N5j3RA c=1 sm=1 tr=0 ts=6b21003c cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=VnNF1IyMAAAA:8
 a=1XWaLZrsAAAA:8 a=MqONNTMzmT78Hj8QwZMA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: ho2K4tVbQemR2IcWsKBSbUPTNFEeHSDI
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzMyBTYWx0ZWRfX9KuJ2xog/++l
 1DehBwiktgnPsJk8zhjY7767A9EldOnvaTaEEA849wLFSmmR3WBV8Ve6fkD436obKxySYqTqJTt
 i+lZlV+rDRXeGiX8wSKVkZN8xLsxifnzOQcaTbfasErgEQvERiCWhRlRIgPP3opaISPa76l4ADf
 u/0/ADWsa9J2ZPrf2x0SueQ6BstRQFE9+OE4zgfaMZqhSvoiI+kvd6tJXKCI2bwZBHx16zTSp/d
 AikBBmTwDqVbtX4eOQOlwncjaiptgDR6+YTiEkdw/Bjxeai7UwBmODRVQz7hr7jdU9rdQk5GW8x
 1ewGvrVyOOXMChJmscqFQbl7H2ULUjg2C3uqbKErG7QVwD1jRRFuna2ubkl53amEnPF/C8X9DZT
 iNAD9f3WkxO2/2ySSHjay1fB59inNvDq7K6+HOn4GF5GSPCwKKhOSy4csboOKQPE/V2FN5lvUAh
 5lpV69z/wnXuK7ZFucg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 clxscore=1015 malwarescore=0 phishscore=0 adultscore=0
 suspectscore=0 impostorscore=0 priorityscore=1501 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150033
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_005457_574905_4435005B 
X-CRM114-Status: GOOD (  13.28  )
X-Spam-Score: -2.6 (--)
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
X-Spam-Status: No, score=-17.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgSWFuLAoKanVzdCBhcyBzbWFsbCBuaXQgZm91bmQgcnVubmluZyBiNCBzaGF6YW0gdG8gYXBw
bHkgeW91ciBzZXJpZXMuCgpPbiAxMi8xNS8yMDI2IDEyOjM2IEFNLCBJYW4gUm9nZXJzIHdyb3Rl
Ogo+IFByb3ZpZGUgdW53aW5kX3VzZXJfY2ZpX2FyY2goKSBpbiBhcmNoL3g4Ni9pbmNsdWRlL2Fz
bS91bndpbmRfdXNlci5oIGZvcgo+IGJvdGggNjQtYml0IHg4Ni02NCAoJXJzcD03LCAlcmJwPTYs
ICVyaXA9MTYpIGFuZCAzMi1iaXQgSUEtMzIgY29tcGF0Cj4gKCVlc3A9NCwgJWVicD01LCAlZWlw
PTgpIHVzZXIgdGFza3MsIHNlbGVjdCBIQVZFX1VOV0lORF9VU0VSX0NGSSBvbgo+IFg4Nl82NCwg
YW5kIGltcGxlbWVudCB1bndpbmRfdXNlcl9jZmlfcGx0X2ZyYW1lKCkgaW4KPiBhcmNoL3g4Ni9r
ZXJuZWwvc3RhY2t0cmFjZS5jIHRvIHJlY29nbml6ZSBjYW5vbmljYWwgNjQtYml0IGFuZCAzMi1i
aXQKPiAucGx0MCwgbGF6eSAucGx0LCBDRVQvSUJUIC5wbHQgYW5kIC5wbHQuc2VjLCBhbmQgLnBs
dC5nb3Qgc3R1YnMgbGFja2luZwo+IGxpbmtlci1zeW50aGVzaXplZCAuZWhfZnJhbWUgRkRFcyAo
ZS5nLiBsZC5sbGQpLgo+IAo+IFNpZ25lZC1vZmYtYnk6IElhbiBSb2dlcnMgPGlyb2dlcnNAZ29v
Z2xlLmNvbT4KCj4gZGlmZiAtLWdpdCBhL2FyY2gveDg2L2tlcm5lbC9zdGFja3RyYWNlLmMgYi9h
cmNoL3g4Ni9rZXJuZWwvc3RhY2t0cmFjZS5jCgo+ICtpbnQgdW53aW5kX3VzZXJfY2ZpX3BsdF9m
cmFtZShzdHJ1Y3QgdW53aW5kX3VzZXJfc3RhdGUgKnN0YXRlLAo+ICsJCQkgICAgICB1bnNpZ25l
ZCBsb25nIHZtYV9zdGFydCwgdW5zaWduZWQgbG9uZyB2bWFfZW5kLAo+ICsJCQkgICAgICBzdHJ1
Y3QgdW53aW5kX3VzZXJfZnJhbWUgKm91dF9mcmFtZSkKPiArewouLi4KCj4gKwlyZXR1cm4gMDsK
PiArfQo+ICsjZW5kaWYgLyogQ09ORklHX1VOV0lORF9VU0VSICYmIENPTkZJR19IQVZFX1VOV0lO
RF9VU0VSX0NGSSAqLwo+ICsKCk5pdDogTW92ZSB0aGUgdGFpbGluZyBlbXB0eSBsaW5lIGJlZm9y
ZSB0aGUgI2VuZGlmLgoKUmVnYXJkcywKSmVucwotLSAKSmVucyBSZW11cwpMaW51eCBvbiBaIERl
dmVsb3BtZW50IChEMzMwMykKanJlbXVzQGRlLmlibS5jb20gLyBqcmVtdXNAbGludXguaWJtLmNv
bQoKSUJNIERldXRzY2hsYW5kIFJlc2VhcmNoICYgRGV2ZWxvcG1lbnQgR21iSDsgVm9yc2l0emVu
ZGVyIGRlcyBBdWZzaWNodHNyYXRzOiBXb2xmZ2FuZyBXZW5kdDsgR2VzY2jDpGZ0c2bDvGhydW5n
OiBEYXZpZCBGYWxsZXI7IFNpdHogZGVyIEdlc2VsbHNjaGFmdDogRWhuaW5nZW47IFJlZ2lzdGVy
Z2VyaWNodDogQW10c2dlcmljaHQgU3R1dHRnYXJ0LCBIUkIgMjQzMjk0CklCTSBEYXRhIFByaXZh
Y3kgU3RhdGVtZW50OiBodHRwczovL3d3dy5pYm0uY29tL3ByaXZhY3kvCgoKX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KbGludXgtcmlzY3YgbWFpbGluZyBs
aXN0CmxpbnV4LXJpc2N2QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVh
ZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1yaXNjdgo=
