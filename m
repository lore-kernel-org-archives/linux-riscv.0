Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4826606A31D
	for <linux-riscv@archiver.kernel.org>; Tue,  8 Dec 2026 16:23:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Vxhu3pol;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=rbAm6Wv0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=VMMQZkT9LVtWf9inwXF/s6yatjFoJltucFgZ0tB3nk4=; b=Vxhu3polTQkS439CQlayQsp7jS
	niIQIzTjrFePt6ctw2OOK6EeRVMPJlppsB6U6f3LP/x7nWLtJ0PYdwl1oxzeGflgmvWVYqf5eRdSy
	tHnxjHQzuAYLI8AGjioLczZT6ClKNmey3FQ5lP3pwGikHnb5WXgwmhHemJI9ouhisSVWjPpkZq6mW
	yG/8x4/Lbrls4j2UfzCdoaLXgUF+i9H3bGeJsiJvJG30FLcjuJGj4wpLene3k2BDpUsqlBmQyL58y
	8M8q2oAI4p0zX6cxifCsflzJf5+HG2whF4M2FsVfYWn4THAApOeZ1btQFERifjh7o8bW+blpLtVOk
	/lsX4ZaA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaxxz-00000009a5d-1L9j;
	Tue, 08 Dec 2026 16:22:59 +0000
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaxxq-00000009a4M-1Pnm;
	Tue, 08 Dec 2026 16:22:52 +0000
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8F0HXA1144305;
	Tue, 8 Dec 2026 16:22:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=ms+mD5
	dLgQTwPGNqFkOGOjDc8LT76vQPOo54DnAT9BI=; b=rbAm6Wv02ml2spqm6lLRsX
	ts1RGg8csQY5M0BeF7t9rDs6fsVzPBp+SgJ9z5Y36RAL+xxd1jKCtHfK4g5FK03o
	dr30BGwO+bESLa/RtP+BtFRyNCqqqAGQXNxGglBxa7F7a4Zb5fSaFFjl88Yr4RtO
	Cpfon56GtPHfk7LqKz3ZBz0kyJoJlf91JsA460H/bjr5PYGBzkvOUhhwrNY4s4zk
	jGMWBdH90sAUfV7mJHpmr8YeiEijTuAwkkb7hmWUgTVZK8z1uWHr+vRTbtttSbFZ
	TfPfh276pBNN2woC4SgWhaUGuyuFBiPJ/yxhUPPTRB4g50gNLivdAQtAx9enJCIw
	==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je71qbmnw-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 16:22:23 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8EnLmE113429;
	Tue, 8 Dec 2026 16:22:22 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jegf6h0k9-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 16:22:22 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B8GMLmQ22872618
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 8 Dec 2026 16:22:22 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id BF5D758058;
	Tue,  8 Dec 2026 16:22:21 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 9B57758062;
	Tue,  8 Dec 2026 16:22:17 +0000 (GMT)
Received: from [9.68.10.25] (unknown [9.68.10.25])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Tue,  8 Dec 2026 16:22:17 +0000 (GMT)
Message-ID: <35aeb125-3a01-4422-b0e0-52b2d3769a05@linux.ibm.com>
Date: Tue, 8 Dec 2026 17:22:17 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH v3 0/8] unwind_user: Minimal DWARF CFI user-space
 unwinding
To: Ian Rogers <irogers@google.com>, linux-kernel@vger.kernel.org,
        linux-trace-kernel@vger.kernel.org
Cc: jpoimboe@kernel.org, rostedt@goodmis.org, peterz@infradead.org,
        mingo@redhat.com, tglx@kernel.org, bp@alien8.de,
        dave.hansen@linux.intel.com, x86@kernel.org, hpa@zytor.com,
        catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com,
        linux-arm-kernel@lists.infradead.org, pjw@kernel.org,
        palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr,
        linux-riscv@lists.infradead.org, shuah@kernel.org,
        linux-kselftest@vger.kernel.org, acme@kernel.org, namhyung@kernel.org,
        linux-perf-users@vger.kernel.org, indu.bhagat@oracle.com,
        wnliu@google.com, dylanbhatch@google.com, Fangrui Song <i@maskray.me>
References: <20261207212625.1532012-1-irogers@google.com>
Content-Language: en-US
From: Jens Remus <jremus@linux.ibm.com>
Organization: IBM Deutschland Research & Development GmbH
In-Reply-To: <20261207212625.1532012-1-irogers@google.com>
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: kK_hBBhGgvD0TK0wRxV1MHhUK3OkPK1j
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA1NiBTYWx0ZWRfX4Z1t3sZBPuY8
 I2g6HQlC1Cxu0DAIN1uu6lxFuI1M6sznMCa5LP2GLrdAQREa2hcMnvgjYBh4RuGyIc2Nvvc0kr7
 uux/2mfoq73epc5Ghm262PdE45VaX4MzYI+o+1Dm3qfjfUde9K6fb6immBwZSNreNg/OyN4BzNu
 mi5UECiFli8Mi/GbrWtd22asFyyAeHgqYxL2cwpm2J4XwlzYaq/ZpqXFdHG73wC48unHOvIpiOr
 CGoGb3ucVW+R120GN/JkJo/P3I1HKPI8gZeipcbFEvM2ZIXaq+7FbvwSLvoPM8Sddmyntl4G+/m
 mRGEXs5xQKNSLGBwv2nO0dYxLhzFkkVMtrkw0g9SiNO8cxMaB+XzdzxA2So2S2AIfAKxOSlG7xj
 cuO1Q95yDYWkch3WJr/EwhWspPl+70eksbZDPS8a5UzuSeg4rgJ1/RoLnU8wfUwiFdHVnSxiKfv
 j3Oj+xDR5/bGqsZtV9A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA1NiBTYWx0ZWRfXz39ktCnphrnC
 db9HrlaDZRmMaNTzoETfApBTd5vLCrM+4JU2vw/RMVKzOE6fHpTh0S/AFNuk2fwhvys7wIxOO+y
 Z3EM8mCTdAfsptl2K0v287DMs2sEEME=
X-Proofpoint-GUID: VqJ4jTGga0yP4yDz7DKx1wqNwFTEoodM
X-Authority-Analysis: v=2.4 cv=EotHPicA c=1 sm=1 tr=0 ts=6b182ec0 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=TOY_8snQAAAA:8
 a=QegZ8fZzAAAA:8 a=VnNF1IyMAAAA:8 a=6ELsBCV_t0xjkEj8AcAA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=1-V9h6BHp-r8_tbamw7_:22 a=_Z14B2EILkUCX44yj2ln:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 clxscore=1011 suspectscore=0 spamscore=0
 impostorscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080056
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_082250_496643_E5B09A35 
X-CRM114-Status: GOOD (  18.88  )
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gMTIvNy8yMDI2IDEwOjI2IFBNLCBJYW4gUm9nZXJzIHdyb3RlOgo+IE92ZXJ2aWV3Cj4gPT09
PT09PT0KPiAKPiBUaGlzIFJGQyB2MyBzZXJpZXMgaW50cm9kdWNlcyBNaW5pbWFsIERXQVJGIENh
bGwgRnJhbWUgSW5mb3JtYXRpb24gKENGSSkKPiB1c2VyLXNwYWNlIHN0YWNrIHVud2luZGluZyAo
VU5XSU5EX1VTRVJfVFlQRV9DRkkpIGluIHRoZSBMaW51eCBrZXJuZWwKPiBmb3IgZGVmZXJyZWQg
dXNlciBjYWxsY2hhaW5zICh1bndpbmRfdXNlciAvCj4gUEVSRl9SRUNPUkRfQ0FMTENIQUlOX0RF
RkVSUkVEKSBhY3Jvc3MgeDg2ICg2NC1iaXQgYW5kIDMyLWJpdCBjb21wYXQpLAo+IEFSTTY0IChB
QXJjaDY0IGFuZCBBQXJjaDMyIGNvbXBhdCksIGFuZCBSSVNDLVYgKFJWNjQgYW5kIFJWMzIgY29t
cGF0KS4KPiAKPiBJdCBlbmFibGVzIHJlbGlhYmxlIHVzZXItc3BhY2Ugc3RhY2sgdW53aW5kaW5n
IGFjcm9zcyB1bm1vZGlmaWVkCj4gYmluYXJpZXMgYW5kIHNoYXJlZCBsaWJyYXJpZXMgY29tcGls
ZWQgd2l0aCBvciB3aXRob3V0IGZyYW1lIHBvaW50ZXJzCj4gKC1mb21pdC1mcmFtZS1wb2ludGVy
KSwgdXNpbmcgZXhpc3RpbmcgUFRfR05VX0VIX0ZSQU1FICguZWhfZnJhbWVfaGRyIC8KPiAuZWhf
ZnJhbWUpIHRhYmxlcyB3aXRob3V0IGludHJvZHVjaW5nIGR1cGxpY2F0ZSAuc2ZyYW1lIHNlY3Rp
b25zIG9yCj4gcmVxdWlyaW5nIG5ldyBjb21waWxlciwgYXNzZW1ibGVyLCBvciBkeW5hbWljLWxv
YWRlciBzdXBwb3J0Lgo+IAo+IEZvbGxvd2luZyBmZWVkYmFjayBvbiBSRkMgdjIsIHRoaXMgc2Vy
aWVzIGhhcyBiZWVuIG5hcnJvd2VkIHN0cmljdGx5IHRvCj4gdGhlIGNvcmUgTWluaW1hbCBEV0FS
RiBDRkkgaW50ZXJwcmV0ZXIsIEtVbml0IHRlc3RzLCB1c2VyLXNwYWNlCj4gdW53aW5kX3VzZXIg
c3VwcG9ydCwgZGVmZXJyZWQgcGVyZl9ldmVudHMga3NlbGZ0ZXN0LCBhbmQgTUFJTlRBSU5FUlMu
Cj4gQWxsIGtlcm5lbC1zcGFjZSB1bndpbmRlcnMsIHg4Ni9hcmNoIC5jZmlfKiBhc3NlbWJseSBh
bm5vdGF0aW9ucywgYnVpbGQKPiBzeXN0ZW0gY2hhbmdlcywgYW5kIGJ1aWxkLXRpbWUgbWluaWZp
Y2F0aW9uIGhhdmUgYmVlbiBkZWZlcnJlZCBmcm9tIHRoaXMKPiBzZXJpZXMuIFRoZSBvcHRpb25h
bCBzdGFuZGFsb25lIGhvc3QgdmVyaWZpZXIgKHJlbmFtZWQgdG8gdmVyaWZ5X3Vud2luZAo+IGFu
ZCBleHRlbmRlZCB3aXRoIHN0YW5kYWxvbmUgeDg2LTY0IE9SQyB2ZXJpZmljYXRpb24pIGlzIHNw
bGl0IGludG8gYQo+IHNlcGFyYXRlIGNvbXBhbmlvbiBSRkMgc2VyaWVzLgo+IE1vdGl2YXRpb24K
PiA9PT09PT09PT09Cj4gCj4gMS4gTGltaXRhdGlvbnMgb2YgRnJhbWUtUG9pbnRlci1Pbmx5IFVu
d2luZGluZwo+IH5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn4K
PiBNYW55IExpbnV4IGRpc3RyaWJ1dGlvbnMsIGxhbmd1YWdlIHRvb2xjaGFpbnMsIGFuZCBwcmVi
dWlsdCBzaGFyZWQKPiBsaWJyYXJpZXMgY29tcGlsZSB3aXRoIC1mb21pdC1mcmFtZS1wb2ludGVy
IGJ5IGRlZmF1bHQsIGFuZCBldmVuIHdpdGgKPiAtZm5vLW9taXQtZnJhbWUtcG9pbnRlciwgZnJh
bWUtcG9pbnRlciB3YWxrcyBtaXNzIGNhbGxlcnMgaW5zaWRlIGxlYWYKPiBmdW5jdGlvbnMsIHBy
b2xvZ3Vlcy9lcGlsb2d1ZXMsIGFuZCBoYW5kLXdyaXR0ZW4gYXNzZW1ibHkgcm91dGluZXMuCgpU
aGlzIHdvdWxkIGJlIGEgcmVhbCBiZW5lZml0IGZvciBzMzkwLCB3aGljaCBkb2VzIG5vdCBzdXBw
b3J0IGZyYW1lLQpwb2ludGVyLWJhc2VkIHVud2luZGluZyBhdCBhbGwgYW5kIHMzOTAtYmFjay1j
aGFpbi1iYXNlZCB1bndpbmRpbmcKaXMgdW5yZWxpYWJsZSBhbmQgbm90IGF2YWlsYWJsZSBpbiBt
b3N0IG1ham9yIGRpc3RyaWJ1dGlvbnM6CgpodHRwczovL2NvbmYuZ251LXRvb2xzLWNhdWxkcm9u
Lm9yZy9vcG8yNS90YWxrL1kzQ1ZIWS8KCkknbGwgc2VuZCBteSBzMzkwIHN1cHBvcnQgb24gdG9w
IG9mIHlvdXIgc2VyaWVzIHNvb24uCgo+IDMuIENvcmUgSW5zaWdodCBvZiBNaW5pbWFsIERXQVJG
IENGSQo+IH5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fgo+IFdpdGggdXBzdHJl
YW0gZGVmZXJyZWQgdXNlci1zcGFjZSB1bndpbmRpbmcKPiAoUEVSRl9SRUNPUkRfQ0FMTENIQUlO
X0RFRkVSUkVEIC8gdGFza193b3JrKSBzb2x2aW5nIHRoZSBmYXVsdGFiaWxpdHkKPiBiYXJyaWVy
LCBhbiBpbi1rZXJuZWwgLmVoX2ZyYW1lX2hkciAvIC5laF9mcmFtZSBpbnRlcnByZXRlciBjYW4g
bWF0Y2gKPiBTRnJhbWUncyBzYWZldHkgbW9kZWwgYnkgcmVzdHJpY3RpbmcgaXRzIHN0YXRlIG1h
Y2hpbmUgdG8gQ0ZBLCBTUCwgRlAsCj4gYW5kIFJBIHJ1bGVzIChwbHVzIEFBcmNoNjQgUEFDLVJF
VCBzaWduaW5nLCBhIDQtZW50cnkgcmVtZW1iZXJfc3RhdGUKPiBzdGFjaywgYW5kIGZpeGVkIDMt
Ynl0ZSBwYXR0ZXJuIG1hdGNoaW5nIGZvciBEUkFQL3NpZ3JldHVybiBmcmFtZXMpCj4gd2hpbGUg
ZGVjb2RpbmcgYW5kIGlnbm9yaW5nIGNhbGxlZS1zYXZlZCBHUFIgc3BpbGwgb3Bjb2RlczoKPiAK
PiAgLSBPKDEpIHN0YWNrIG1lbW9yeSwgemVybyBkeW5hbWljIGFsbG9jYXRpb25zLCB6ZXJvIGxv
Y2tzIGluIHRoZSBjb3JlCj4gICAgaW50ZXJwcmV0ZXIsIGFuZCBib3VuZGVkIHNpbmdsZS1wYXNz
IGZvcndhcmQgZXhlY3V0aW9uIChDSUUgPD0gMTI4IEIsCj4gICAgRkRFIDw9IDQwOTYgQiwgTEVC
MTI4IDw9IDUgQiwgc3RhdGUgc3RhY2sgPD0gNCkgd2l0aCBTcGVjdHJlIHYxL3YxLjEKPiAgICBu
b3NwZWMgaGFyZGVuaW5nIGFuZCBLTVNBTiBvdXRwdXQgdW5wb2lzb25pbmcuCj4gIC0gWmVybyBu
ZXcgVUFQSSBhbmQgemVybyBsaWJjL2xkLnNvIGNoYW5nZXM6IGtlcm5lbC91bndpbmQvdXNlcl9j
ZmkuYwo+ICAgIHJlc29sdmVzIFBUX0dOVV9FSF9GUkFNRSBvbiBkZW1hbmQgZnJvbSBtYXBwZWQg
RUxGIFZNQXMgKHZtX3Bnb2ZmID09Cj4gICAgMCkgd2l0aCBhIDQtc2xvdCBwZXItd2FsayBWTUEg
Y2FjaGUgYW5kIGRyb3BzIG1tYXBfcmVhZF9sb2NrKCkgYmVmb3JlCj4gICAgaXNzdWluZyBmYXVs
dGFibGUgY29weV9mcm9tX3VzZXIoKSByZWFkcy4KPiAgLSBGdWxsIHNpZ25hbC1mcmFtZSB1bndp
bmRpbmcgKGluY2x1ZGluZyBTQV9PTlNUQUNLIGFuZCBpbnRlcnJ1cHRlZAo+ICAgIGxlYWYgZnVu
Y3Rpb25zKSwgMzItYml0IGNvbXBhdCBzdXBwb3J0IChJQS0zMiwgQUFyY2gzMiwgUlYzMiksIGFu
ZAo+ICAgIHBlci1mcmFtZSBmYWxsYmFjayAoQ0ZJIC0+IEZQIC0+IENGSSkgYWNyb3NzIGFub255
bW91cy9KSVQgVk1Bcy4KCkkgbm90aWNlZCB0aGF0LCB1bmxpa2UgR05VIGxpbmtlciAobGQpLCB0
aGUgTExWTSBsaW5rZXIgKGxkLmxsZCkgZG9lcwpub3QgZ2VuZXJhdGUgRFdBUkYgQ0ZJIGZvciB0
aGUgUExULiAgU2VlIEZhbmdydWkgU29uZydzIChNYXNrUmF5KSBibG9nCmVudHJpZXMgZm9yIHRo
ZSByZWFzb25zIChzZWFyY2ggZm9yIC0tbm8tbGQtZ2VuZXJhdGVkLXVud2luZC1pbmZvKToKCmh0
dHBzOi8vbWFza3JheS5tZS9ibG9nL2FsbC1hYm91dC1wcm9jZWR1cmUtbGlua2FnZS10YWJsZQpo
dHRwczovL21hc2tyYXkubWUvYmxvZy9zdGFjay11bndpbmRpbmcKaHR0cHM6Ly9tYXNrcmF5Lm1l
L2Jsb2cvZXhwbGFpbi1nbnUtbGlua2VyLW9wdGlvbnMKCkNhbiB3ZSBjb21lIHVwIHdpdGggYW4g
YXJjaGl0ZWN0dXJlIGhvb2ssIHRoYXQgdGVzdHMgd2hldGhlciB0aGUgSVAgaXMKaW4gdGhlIC5w
bHQgb3IgLnBsdC5nb3Qgc2VjdGlvbiBpZiB0aGVyZSBpcyBubyBEV0FSRiBGREUgYW5kIGhhbmRs
ZSB0aGF0CmFyY2hpdGVjdHVyZSBzcGVjaWZpYz8gIEFsdGhvdWdoIG9ubHkgdmVyeSBmZXcgY2Fs
bGNoYWlucyBpbiBteSB0ZXN0aW5nCmFyZSBpbmNvbXBsZXRlLCBiZWNhdXNlIHRoZXkgdGVybWlu
YXRlIGluIHRoZSAucGx0IG9mIGEgbGQubGxkLWxpbmtlZApleGVjdXRhYmxlIG9yIHNoYXJlZCBs
aWJyYXJ5LgoKVGhhbmtzIGFuZCByZWdhcmRzLApKZW5zCi0tIApKZW5zIFJlbXVzCkxpbnV4IG9u
IFogRGV2ZWxvcG1lbnQgKEQzMzAzKQpqcmVtdXNAZGUuaWJtLmNvbSAvIGpyZW11c0BsaW51eC5p
Ym0uY29tCgpJQk0gRGV1dHNjaGxhbmQgUmVzZWFyY2ggJiBEZXZlbG9wbWVudCBHbWJIOyBWb3Jz
aXR6ZW5kZXIgZGVzIEF1ZnNpY2h0c3JhdHM6IFdvbGZnYW5nIFdlbmR0OyBHZXNjaMOkZnRzZsO8
aHJ1bmc6IERhdmlkIEZhbGxlcjsgU2l0eiBkZXIgR2VzZWxsc2NoYWZ0OiBFaG5pbmdlbjsgUmVn
aXN0ZXJnZXJpY2h0OiBBbXRzZ2VyaWNodCBTdHV0dGdhcnQsIEhSQiAyNDMyOTQKSUJNIERhdGEg
UHJpdmFjeSBTdGF0ZW1lbnQ6IGh0dHBzOi8vd3d3LmlibS5jb20vcHJpdmFjeS8KCgpfX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpsaW51eC1yaXNjdiBtYWls
aW5nIGxpc3QKbGludXgtcmlzY3ZAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5m
cmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXJpc2N2Cg==
