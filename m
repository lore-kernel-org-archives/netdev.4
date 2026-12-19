Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797713447;
	b=VZqCWnGOGE/RH0kkKgOKShAw3KEBMCVvcHpia3nvNXteIUOSWZWLY7abdUR0BHLRFzst
	 0lDiNuhKDrhf0e5vswBB/jj8iDIK5odQ7h5pK75Z/1pCsKboYblnixpGehG3dNq3sLfjg
	 Gz3xDsW7CeQjJ/mi441vdP3d4aBE4MFCBakntKqHk8nacU06eiInj2+1nFQgfB7KLj6CC
	 KJRCe2fbeETCFqlUuCVsmeBojG2IbgimmBTUYIsWaB9oP2Tq85G4oxjIoqctvQnZgwATd
	 Xcjqf+HZyzGFMYXnrCSfDPJElAL41nQ8fq8DKE6Sax+4JjmHQS/g9zPr2VvjbdUBpWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797713447;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 References:In-Reply-To:Subject:Date:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:Thread-Index:
	 Content-Language:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Kmi6uEkypoKLh97vXYLB+eN3oa/a5CH7IiFS9CksdWg=;
	b=IkHds8ml65OgTjFA7PQnaq3CdA9v7J0EQJRsJTgl1P6cG9mZFDPEojm00AE4sb3imniB
	 5eJcddb6xESumulJv94NoFekufm9tteO+pt2m914WcKaMacCcHKyJnc5uXB27kjFHmzLP
	 WO+FWs+CczXxHh8hzKNk9QCrsDqb/Ej6lO3PQUXL5xM29s6+B7dCgDqdMLYpV6kvI7IEu
	 zg3SIFpR8ylE/zDY4g8tCfFbmtyHyvvkDOEyqaFPfm9vhdXZ5AIL9WprYGS5pkfDu6npg
	 mUjC8gHAfXsks84wrobN/lREH6b38FYNBwOq4AbMxyxI/B3BxS6oTrqijSYvmah/OZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lE5hc8+o;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Xlv7BxUt;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A841606A32F
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 20:50:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A841606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lE5hc8+o;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Xlv7BxUt
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJJaJA41014895
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 20:50:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Kmi6uEkypoKLh97vXYLB+eN3oa/a5CH7IiFS9CksdWg=; b=lE5hc8+ouyAYFGl3
	tNNCleK7xXUjwhl+m9wWgMYO9OmO7kWaYGs2Oml3YYfP5OqGX8hw4Af+wEcoNiK7
	RKJB5+h7ohVuK+GztB8LvANakzWLC+4sCERbO4ocq82w7KFVQzi+8bLrY0hSuwn/
	5KriXp7kVKn7LnfmC4PJPzvgSz4NxhtWhafNlQ/lMAjy0O9VkLLdPVmuE3NpwFEY
	s8FnKWRyCoreuW8/3APt4o1QOlVKJUfD4LpDF4maeBPtKj0LcNk9x4Ujv05TH3Cp
	cSJ0vNnJJw3Qt8si8+ayd4OhTwezFDBHHD0mJsuGQdPFrFZCW70De/3QHXFqmQlm
	fm66Xw==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnja8hqq5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 20:50:39 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38aa9241cf0so127189eec.1
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 12:50:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797713438; x=1798318238; darn=vger.kernel.org;
        h=content-language:thread-index:content-transfer-encoding
         :content-type:mime-version:message-id:date:subject:in-reply-to
         :references:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Kmi6uEkypoKLh97vXYLB+eN3oa/a5CH7IiFS9CksdWg=;
        b=Xlv7BxUtfF6Ojm+lhfdU4kTh+N8FXPG7QePy23QVTJaLvHUavk7rdPlZPeSTo6URey
         QYKZH5vf1vkQMFlBVcm7uqpJSZKsafV50D1qO1Ngv2yMeu/nzRLVi8dvZQ4BS0BKAKZj
         PHEtAuo6DzSTlPwTVB8PnsvVahqyjSdg7HU0cpKNaqJJZdtSrxD0RQzVgCOfcP7ujRSg
         xQ1oIfRDsPoqZNnzt9br+5YV/sPW9Bq/HpNZisWbSEsOOOZle/l3xNSzQPCTOIStnjlT
         8F925w2Yp1e3nGCu1sfNWURIVwyDw91tpV6lLnG8UYHTYkqsarrfuPZEy1NF1Hx4esax
         I3lA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797713438; x=1798318238;
        h=content-language:thread-index:content-transfer-encoding
         :content-type:mime-version:message-id:date:subject:in-reply-to
         :references:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Kmi6uEkypoKLh97vXYLB+eN3oa/a5CH7IiFS9CksdWg=;
        b=hN24DtqG6woBuNNif/er6JAz7mQl/BhPO6bmhDA6N3K66MSXfL8BBlBNChCDfDzGNT
         oxLVH7WzCoKOElWjYNVdNPOvcRdz4DSklOAA46vCKsM33CIqP+IKvv+M2cLqKBhutMrw
         RzTyz+bM3V/0WFzQV/urgXLIGZy3vewsyTgkLRciH/qBwl+3K9zBqkbzgDsD08HH7KiC
         nJ4Wa7FgA9gimWlRS2Trdzk4oyrSTTJg1te4YHE8JM2KFVxEE8zX4uc5nWapZ6k/cGl0
         YpZWd0YjgV/XpMOPEmHDvJGvjGZevLZATgGCLF6kRIn7pBsI4vqROqIc/fad7XcEf24H
         /RrQ==
X-Forwarded-Encrypted: i=1; AL+hErE29vJn/0k6lGr7jMP+kluRE7OTZdBHEiHZo45uTnKrkhpn+VCNfZxW6XxbWeOruN+i/MRNneY=@vger.kernel.org
X-Gm-Message-State: AB4q+uECZJiv4R1cISAFZ8uERXCbClhx8mVCUDS1M9ufPjyFGmZlCkE1
	Qphtonkx1VyrwpmBxN2Jwkl0bD0UfQcdWONJXj/j1EXTtBn0srrRuyybnyFF3eRxSDZlSd/iBHr
	tTXARbrVyd8XMA3N1C9ACxIPHonOrjV/PHeDcIDWu0R0X237bSH6Oxn63klA=
X-Gm-Gg: AZFdTZdYNbxCDjpvY7ecoavlfzfchhSOYiCY1IvpI5pW0g53Ea7/J+sqJBnSSNTeMwC
	u9I5EzY2LIX926wtxi875k4yJbO22MeZj9cgovP5FH72uvNtAHgPu6MPbSHL3uYtMVgD7Iwz23f
	LU+r/e6gIa8takrSqOuz6Pk4X0kHozQOV92EY2fGqdXpWFj7c7ZiU+8peFLBEUkeg/7DAsO8GTn
	hosQjVJEs7qxZIVd6eVjH3SBuEqBjaz4P4EN0pS7XCxmlSU4StDr98dJ9RFFjQJUIlNy4S9nx7L
	HAHlK1pwLOKtEbS/pTignSbclcDxNLs1QgL2ROxoASYEN6RkLLx7L8axE7uOz+EWfhbWqQve0Yl
	YAvzKJ7opa6n/STnqL7cFcGNvP2TPHDpXG3vJkFTLHmyzdqEPbQOc+ngxTNfJ/DV8wiGup+3eNe
	PubKbYQHAfvu5elmZt5GNvbv0hrMWqy2R2A++oSODi+bJ4Zr7K5arukCH+h/e4uQ3bO67L
X-Received: by 2002:a05:7301:38a6:b0:38a:adc5:4053 with SMTP id 5a478bee46e88-38aadc5450cmr663884eec.12.1797713438212;
        Sat, 19 Dec 2026 12:50:38 -0800 (PST)
X-Received: by 2002:a05:7301:38a6:b0:38a:adc5:4053 with SMTP id 5a478bee46e88-38aadc5450cmr663859eec.12.1797713437634;
        Sat, 19 Dec 2026 12:50:37 -0800 (PST)
Received: from QCOMk1gASIiYhG (66-33-8-210.colorado.intrepidfiber.us. [66.33.8.210])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a300527sm9551927eec.6.2026.12.19.12.50.36
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sat, 19 Dec 2026 12:50:37 -0800 (PST)
From: <subash.a.kasiviswanathan@oss.qualcomm.com>
To: "'Jakub Kicinski'" <kuba@kernel.org>
Cc: <netdev-bot+sinfo@kernel.org>, <sean.tranchetti@oss.qualcomm.com>,
        <andrew+netdev@lunn.ch>, <davem@davemloft.net>, <edumazet@kernel.org>,
        <pabeni@redhat.com>, <netdev@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>, <horms@kernel.org>,
        <willemb@google.com>
References: <20261212063218.630945-1-subash.a.kasiviswanathan@oss.qualcomm.com>	<179705745664.3307.12556074402269185082@kernel.org>	<000701dd8a04$c353bc50$49fb34f0$@oss.qualcomm.com>	<20261219121151.5aa1f7b7@kernel.org>	<000201dd8ff5$bb27cc50$317764f0$@oss.qualcomm.com> <20261219123042.36ee0a4e@kernel.org>
In-Reply-To: <20261219123042.36ee0a4e@kernel.org>
Subject: RE: [PATCH net-next v7 0/5] net: qualcomm: rmnet: Update MTU handling during format changes
Date: Sat, 19 Dec 2026 13:50:36 -0700
Message-ID: <000501dd8ffa$9984dc00$cc8e9400$@oss.qualcomm.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
	charset="US-ASCII"
Content-Transfer-Encoding: 7bit
X-Mailer: Microsoft Outlook 16.0
Thread-Index: AQFZu7p3DCBC2Gyv1Q8fICZG0eplMgKlZBmhAgYosHcBDzC08gG2zopnAfZ+2gy4ITugwA==
Content-Language: en-us
X-Proofpoint-ORIG-GUID: w2TkIUPxBeQrvwK7ukOSqOPHEbMIER_B
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA4MyBTYWx0ZWRfXxsvTYadGO6bT
 ZzoeYNhia8qWEdeXL6F2ZTK9rxuZcYAEiygWXd41n2a7t4QzEgTL5mTYNVTmTuW1JTBJa/tseY3
 6FOyPCS4wvAAHQLjcRZB1LLhPg2wy+o=
X-Authority-Analysis: v=2.4 cv=cu4OAF4i c=1 sm=1 tr=0 ts=6b26ee1f cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=OltkOWFNRHEXGe+8VJKHzA==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=J1Y8HTJGAAAA:8 a=20KFwNOVAAAA:8
 a=1XWaLZrsAAAA:8 a=VtQjNLtNT7blzTSX9UEA:9 a=CjuIK1q_8ugA:10
 a=bBxd6f-gb0O0v-kibOvt:22 a=y1Q9-5lHfBjTkpIzbSAN:22
X-Proofpoint-GUID: w2TkIUPxBeQrvwK7ukOSqOPHEbMIER_B
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA4MyBTYWx0ZWRfXxCvHOCLz8NIy
 f76GxhRgyQwRkSul0BksYV8eEJrlsHyds8uJbbwwMBcZhZLJZFGqiEjsfDaHI/mfyawckmT+ess
 K9F+gptZ/FDHuJ2ozq0XH5jySVICx15xgB9yB5mzTjn5Bq2bXAS463YS3/gyEc5xqTG2Ngi1Vt5
 hyEAPK5IjNKzpei2BYkB0PzVsVBy8FATFowaSo2IbRZQXgHdKcXNzEm3E+dK+YhLjqb1OhsZnW4
 XoHICkSBC24kbuISSIftFHlHOz8jqYaW7tE1xDOHp0gbCJGaeX62CvUswgmj+SUiHwODIGWK+uM
 6idp8Z6wknu/DnM85TZ1tYz6aYU1xrR1xpRIDx1sTcw0n8g32hzoQBa4va/A4xDrW1fiXvXwtIU
 SxkkbrW3YjTJLgx/etmjQer9MOfoiMFNpJVuSdeObcC9sOhx/O4uEB+MoYgsSNHFC4HXBhZShfP
 vFBgVAJgQoWSOzL3AaQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 adultscore=0 suspectscore=0 lowpriorityscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 impostorscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190083

> -----Original Message-----
> From: Jakub Kicinski <kuba@kernel.org>
> Sent: Saturday, December 19, 2026 1:31 PM
> To: subash.a.kasiviswanathan@oss.qualcomm.com
> Cc: netdev-bot+sinfo@kernel.org; sean.tranchetti@oss.qualcomm.com;
> andrew+netdev@lunn.ch; davem@davemloft.net; edumazet@kernel.org;
> pabeni@redhat.com; netdev@vger.kernel.org; linux-kernel@vger.kernel.org;
> horms@kernel.org; willemb@google.com
> Subject: Re: [PATCH net-next v7 0/5] net: qualcomm: rmnet: Update MTU
> handling during format changes
> 
> On Sat, 19 Dec 2026 13:15:45 -0700
> subash.a.kasiviswanathan@oss.qualcomm.com wrote:
> > > > "This patch series addresses the code review comments raised by
> > > > Sashiko as part of the rmnet coalescing series. Changes were
> > > > tested on QEMU only and not on real hardware."
> > >
> > > And which part of this quote answers the question "[was] the issue
> > > was actually triggered" ? "Tested" means you checked for
> > > regressions, not that the corner cases fixed by the series were
exercised.
> >
> > The patch high level description in the cover level and the individual
> > commit texts list out the issues and corner cases fixed.
> 
> The bot is asking per issue whether it was actually triggered / proven
> experimentally or it's just eyeballed / pointed out by an LLM.
> 
> IDK how I can be any clearer :/

Sorry, I think I misread that. 
I ran unit tests to simulate the scenarios based on the reports from Sashiko
in the older patch series and then validated the patches to confirm that the
issues are resolved.

