Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0D22606A325
	for <linux-riscv@archiver.kernel.org>; Thu, 10 Dec 2026 16:58:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sHrfWJh7;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=l2dj9Xc5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:Cc:To:From:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=GM5ZyzUXRxQ36zD/0lekVW+KQKFI93iyKxzmfq43Ggo=; b=sHrfWJh7YrYSuIyPvA9cCofGn1
	kPX0ORtBwSHrycXBTg4XrMq24XTX4DnSuq92wHmO6TF1w3sz3daYNP9Tem8FSRrSQM0A9La4uMZRN
	0zUUXQvRWyUk/nlzhjYG0XUbQd6wpWmoZpJNbFXkyqZKmeswzoxJ3ad/vTdzQGGXNnRmB+DfhtKKW
	pa8G98uXjxNZjO7TljBy31fEq49EO6Y2KWATnv+4I3xIcLZcHO2TUctkt46YTTJtRQUoGhx60+UUZ
	oeUeAX1rj3Ar5DmaCKUqvtI6+uP5RT6MUhdIlAMqjyhVGyg4zPoHJbmqtR0dajqN68wE+ohdWDu5B
	meWWIl/g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbhTJ-0000000G4Jw-3vOG;
	Thu, 10 Dec 2026 16:58:21 +0000
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbhTG-0000000G4IM-2j9f;
	Thu, 10 Dec 2026 16:58:20 +0000
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAEBCpO2219609;
	Thu, 10 Dec 2026 16:57:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=w1x2Tx
	T4zrOLvQLYxx/5PPj264fy8JAgKUPnXlfI/lo=; b=l2dj9Xc5Ecdv/p3jN56Cfa
	rCnWaT5b8E7P6vEZOec9T9FTLsJYwDNag/W5bTFFM0l4UbJ+xiTe3JW1NfvcFpsQ
	fTh7gzhGn6bgJiB1HU3Y/kHKqIwmqT3d9nJqGrYZ1ebuz872TmprJhQb86+MfRd2
	zOXOMhIzCuyZg3wZoFSWpXpKB7kGW2JI+1Rbok4ulpM36AO391mxXzmtB4akGMyn
	yujNDSF1QEuflAwLFoMHm8ZePweGNxlwxI3K0Gk1vGSy70amdTTDseWVi66Tkb3U
	N/6aTjZ4ukoxDeR8vd3zF11TyY5FVCyg65s558AdCsBo4iCZYtN0o/IFI62C/gJQ
	==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcuy7y7dq-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 16:57:44 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAG496p656065;
	Thu, 10 Dec 2026 16:57:43 GMT
Received: from smtprelay05.dal12v.mail.ibm.com ([172.16.1.7])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jes84r2sq-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 16:57:43 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay05.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BAGvgg431064336
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 10 Dec 2026 16:57:42 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id CA5F55805E;
	Thu, 10 Dec 2026 16:57:42 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 1010F58063;
	Thu, 10 Dec 2026 16:57:38 +0000 (GMT)
Received: from [9.68.10.25] (unknown [9.68.10.25])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Thu, 10 Dec 2026 16:57:37 +0000 (GMT)
Message-ID: <14d18694-26ff-459b-b30d-e74d9e0de423@linux.ibm.com>
Date: Thu, 10 Dec 2026 17:57:37 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH v3 0/8] unwind_user: Minimal DWARF CFI user-space
 unwinding
From: Jens Remus <jremus@linux.ibm.com>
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
 <35aeb125-3a01-4422-b0e0-52b2d3769a05@linux.ibm.com>
Content-Language: en-US
Organization: IBM Deutschland Research & Development GmbH
In-Reply-To: <35aeb125-3a01-4422-b0e0-52b2d3769a05@linux.ibm.com>
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2NSBTYWx0ZWRfX/gHyIJj/uS7P
 4JTwwNVio+6uFb4iGyu5sgJf4e1g/0doojRd39J31RIxkGrZkX9oDD68prju6SXJyIG0jwGYBz1
 Ya45S5SEwYkymMWZngbn3wim2GzmyIKEkY+i0bLmg58yb8IprEgYDRP8mtZZQ+E6k5D1QS6sGRM
 vTf9EntiaJWhpacVbXKHW10N9qvEwfRPij4TtIU0rTUAed0VQTom6Kp+5GT+gUc+Mxo+5Sry2wI
 OaMM1nrOGa3xkISu9Acyq1b/R/XMbyjg951/74+2DS7vhUJtm55+wxIVsUJaXK243W5QWY9GlzT
 KJMJt5gVw0OrfPXyd/KgXZ0Ifd91Exwwrs3gLXM+6jINiqjuQY//OIaad7gya2/npzXHUpRw4NL
 0v2Vk9OPZ/hq6ylE3hlA7BYtccUntlLupsnXWKxniUNqILpFWjtVVc7orf1Zp5thMIciQbZMPzu
 B3POM7dasFF+4xq30jg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2NSBTYWx0ZWRfX2YYwynM9+nCL
 BrIKrtJ9SysxjrIbBSXFflEFhxihEMmW6nvzqXRBIgEl+ZmiVsgOOUvTYjbjlp71eCrqSvgxtyx
 ntNB8gUljaKC2Jd49vcA9vvCuu/2Rp8=
X-Proofpoint-GUID: ptrwmbfakX3ZAwxopFbDK4HYRtM8jpi7
X-Proofpoint-ORIG-GUID: 85SnlqauLGafi7BD3LYo4LvRp9Zub2ks
X-Authority-Analysis: v=2.4 cv=ELSTQFZC c=1 sm=1 tr=0 ts=6b1ada08 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=TOY_8snQAAAA:8
 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8 a=XdEzxUddt96c9FVtuLEA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=1-V9h6BHp-r8_tbamw7_:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 lowpriorityscore=0
 priorityscore=1501 bulkscore=0 spamscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100065
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_085818_803951_2160B061 
X-CRM114-Status: GOOD (  15.30  )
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
X-Spam-Status: No, score=-6.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gMTIvOC8yMDI2IDU6MjIgUE0sIEplbnMgUmVtdXMgd3JvdGU6Cj4gT24gMTIvNy8yMDI2IDEw
OjI2IFBNLCBJYW4gUm9nZXJzIHdyb3RlOgo+PiBPdmVydmlldwo+PiA9PT09PT09PQo+Pgo+PiBU
aGlzIFJGQyB2MyBzZXJpZXMgaW50cm9kdWNlcyBNaW5pbWFsIERXQVJGIENhbGwgRnJhbWUgSW5m
b3JtYXRpb24gKENGSSkKPj4gdXNlci1zcGFjZSBzdGFjayB1bndpbmRpbmcgKFVOV0lORF9VU0VS
X1RZUEVfQ0ZJKSBpbiB0aGUgTGludXgga2VybmVsCj4+IGZvciBkZWZlcnJlZCB1c2VyIGNhbGxj
aGFpbnMgKHVud2luZF91c2VyIC8KPj4gUEVSRl9SRUNPUkRfQ0FMTENIQUlOX0RFRkVSUkVEKSBh
Y3Jvc3MgeDg2ICg2NC1iaXQgYW5kIDMyLWJpdCBjb21wYXQpLAo+PiBBUk02NCAoQUFyY2g2NCBh
bmQgQUFyY2gzMiBjb21wYXQpLCBhbmQgUklTQy1WIChSVjY0IGFuZCBSVjMyIGNvbXBhdCkuCj4+
Cj4+IEl0IGVuYWJsZXMgcmVsaWFibGUgdXNlci1zcGFjZSBzdGFjayB1bndpbmRpbmcgYWNyb3Nz
IHVubW9kaWZpZWQKPj4gYmluYXJpZXMgYW5kIHNoYXJlZCBsaWJyYXJpZXMgY29tcGlsZWQgd2l0
aCBvciB3aXRob3V0IGZyYW1lIHBvaW50ZXJzCj4+ICgtZm9taXQtZnJhbWUtcG9pbnRlciksIHVz
aW5nIGV4aXN0aW5nIFBUX0dOVV9FSF9GUkFNRSAoLmVoX2ZyYW1lX2hkciAvCj4+IC5laF9mcmFt
ZSkgdGFibGVzIHdpdGhvdXQgaW50cm9kdWNpbmcgZHVwbGljYXRlIC5zZnJhbWUgc2VjdGlvbnMg
b3IKPj4gcmVxdWlyaW5nIG5ldyBjb21waWxlciwgYXNzZW1ibGVyLCBvciBkeW5hbWljLWxvYWRl
ciBzdXBwb3J0Lgo+Pgo+PiBGb2xsb3dpbmcgZmVlZGJhY2sgb24gUkZDIHYyLCB0aGlzIHNlcmll
cyBoYXMgYmVlbiBuYXJyb3dlZCBzdHJpY3RseSB0bwo+PiB0aGUgY29yZSBNaW5pbWFsIERXQVJG
IENGSSBpbnRlcnByZXRlciwgS1VuaXQgdGVzdHMsIHVzZXItc3BhY2UKPj4gdW53aW5kX3VzZXIg
c3VwcG9ydCwgZGVmZXJyZWQgcGVyZl9ldmVudHMga3NlbGZ0ZXN0LCBhbmQgTUFJTlRBSU5FUlMu
Cj4+IEFsbCBrZXJuZWwtc3BhY2UgdW53aW5kZXJzLCB4ODYvYXJjaCAuY2ZpXyogYXNzZW1ibHkg
YW5ub3RhdGlvbnMsIGJ1aWxkCj4+IHN5c3RlbSBjaGFuZ2VzLCBhbmQgYnVpbGQtdGltZSBtaW5p
ZmljYXRpb24gaGF2ZSBiZWVuIGRlZmVycmVkIGZyb20gdGhpcwo+PiBzZXJpZXMuIFRoZSBvcHRp
b25hbCBzdGFuZGFsb25lIGhvc3QgdmVyaWZpZXIgKHJlbmFtZWQgdG8gdmVyaWZ5X3Vud2luZAo+
PiBhbmQgZXh0ZW5kZWQgd2l0aCBzdGFuZGFsb25lIHg4Ni02NCBPUkMgdmVyaWZpY2F0aW9uKSBp
cyBzcGxpdCBpbnRvIGEKPj4gc2VwYXJhdGUgY29tcGFuaW9uIFJGQyBzZXJpZXMuCj4+IE1vdGl2
YXRpb24KPj4gPT09PT09PT09PQo+Pgo+PiAxLiBMaW1pdGF0aW9ucyBvZiBGcmFtZS1Qb2ludGVy
LU9ubHkgVW53aW5kaW5nCj4+IH5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+
fn5+fn5+fn4KPj4gTWFueSBMaW51eCBkaXN0cmlidXRpb25zLCBsYW5ndWFnZSB0b29sY2hhaW5z
LCBhbmQgcHJlYnVpbHQgc2hhcmVkCj4+IGxpYnJhcmllcyBjb21waWxlIHdpdGggLWZvbWl0LWZy
YW1lLXBvaW50ZXIgYnkgZGVmYXVsdCwgYW5kIGV2ZW4gd2l0aAo+PiAtZm5vLW9taXQtZnJhbWUt
cG9pbnRlciwgZnJhbWUtcG9pbnRlciB3YWxrcyBtaXNzIGNhbGxlcnMgaW5zaWRlIGxlYWYKPj4g
ZnVuY3Rpb25zLCBwcm9sb2d1ZXMvZXBpbG9ndWVzLCBhbmQgaGFuZC13cml0dGVuIGFzc2VtYmx5
IHJvdXRpbmVzLgo+IAo+IFRoaXMgd291bGQgYmUgYSByZWFsIGJlbmVmaXQgZm9yIHMzOTAsIHdo
aWNoIGRvZXMgbm90IHN1cHBvcnQgZnJhbWUtCj4gcG9pbnRlci1iYXNlZCB1bndpbmRpbmcgYXQg
YWxsIGFuZCBzMzkwLWJhY2stY2hhaW4tYmFzZWQgdW53aW5kaW5nCj4gaXMgdW5yZWxpYWJsZSBh
bmQgbm90IGF2YWlsYWJsZSBpbiBtb3N0IG1ham9yIGRpc3RyaWJ1dGlvbnM6Cj4gCj4gaHR0cHM6
Ly9jb25mLmdudS10b29scy1jYXVsZHJvbi5vcmcvb3BvMjUvdGFsay9ZM0NWSFkvCj4gCj4gSSds
bCBzZW5kIG15IHMzOTAgc3VwcG9ydCBvbiB0b3Agb2YgeW91ciBzZXJpZXMgc29vbi4KCltSRkMg
UEFUQ0ggdjEgMDAvMTBdIHMzOTA6IHVud2luZF91c2VyOiBNaW5pbWFsIERXQVJGIENGSSB1c2Vy
LXNwYWNlIHVud2luZGluZwpodHRwczovL2xvcmUua2VybmVsLm9yZy9hbGwvMjAyNjEyMTAxNjU0
MjAuNDA1MjU2Ni0xMi1qcmVtdXNAbGludXguaWJtLmNvbS8KClJlZ2FyZHMsCkplbnMKLS0gCkpl
bnMgUmVtdXMKTGludXggb24gWiBEZXZlbG9wbWVudCAoRDMzMDMpCmpyZW11c0BkZS5pYm0uY29t
IC8ganJlbXVzQGxpbnV4LmlibS5jb20KCklCTSBEZXV0c2NobGFuZCBSZXNlYXJjaCAmIERldmVs
b3BtZW50IEdtYkg7IFZvcnNpdHplbmRlciBkZXMgQXVmc2ljaHRzcmF0czogV29sZmdhbmcgV2Vu
ZHQ7IEdlc2Now6RmdHNmw7xocnVuZzogRGF2aWQgRmFsbGVyOyBTaXR6IGRlciBHZXNlbGxzY2hh
ZnQ6IEVobmluZ2VuOyBSZWdpc3RlcmdlcmljaHQ6IEFtdHNnZXJpY2h0IFN0dXR0Z2FydCwgSFJC
IDI0MzI5NApJQk0gRGF0YSBQcml2YWN5IFN0YXRlbWVudDogaHR0cHM6Ly93d3cuaWJtLmNvbS9w
cml2YWN5LwoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
CmxpbnV4LXJpc2N2IG1haWxpbmcgbGlzdApsaW51eC1yaXNjdkBsaXN0cy5pbmZyYWRlYWQub3Jn
Cmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcmlzY3YK
