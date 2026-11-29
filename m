Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.68.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795994000;
	b=xfRTsn6+h5mZ6jNqwMdRMSNsqz/R63SDqnGe6OsqKK+3ttiE959oZZBDFpbwGOB9VA+C
	 98Tj9FhbtmPAHM/b2rTCNi1dgQ0M84I5TngwHOKKr3VT2pOeUBG9XucnC++pyyyx7mZmW
	 G3UFnmlZg3lMIH//+qGQU/g+CvsSZWFpKAqEYvGOOZ+tiH98lELI7+fifGb/R1C/hyOtH
	 5lvZX4Z9Cq3aCEY20mWmqVPEq7CVtxVEuS0N16Di8hkh9+nx3wFNNHzawwusGb+O48gau
	 rI0oqURkYYqDgD96mwDFMe5hk7eChsgWW+gp4KZCqM1u0x6xavAQ1PzSmQyjrd6ndqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795994000;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Info-Out:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-JNJ;
	bh=PlVDMRYnko6EBqmJVQHi1N6UTXD5bzeKWbBbK/6p7Xw=;
	b=Mb06YrO4TF6I18UDdpqG09i7QhTqSXA73SK2E432CrpPd1x8L3nujuj6hALDEyFAhChp
	 PxHIqf6WUiIMrIZAixvyyrPDk5Zxi40XwUgukHLJVfB7xAg3ayRls4eMwfs0z8VQEJPwI
	 winkVGWJD9z8wVry16qGlv0W9uoSVfZw81Gm86SMjRe84fdEyab52GAKacZbdHpWIEViY
	 u/eYA0dZUKHB0PZ7kWo12cQ8+W7vmod1nk2IKwkzfPcnyk1t0sHWhiyscFln5684c3OX6
	 Cyo7TL0k8ppbjb5eaIT7owAcsr9ZUbnocc21Zc6zaxd7n9eVdKucwJdWDdbSQA32I1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amir.fyi;
	spf=pass smtp.mailfrom=amir.fyi;
	dkim=pass header.d=amir.fyi header.i=@amir.fyi header.a=rsa-sha256 header.s=sig1 header.b=OBnfW3VU;
	arc=none smtp.remote-ip=57.103.68.33
Received: from outbound.mr.icloud.com (mr-2001k-snip4-11.eps.apple.com [57.103.68.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96DED606A31C
	for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 23:13:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96DED606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amir.fyi
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amir.fyi
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amir.fyi header.i=@amir.fyi header.a=rsa-sha256 header.s=sig1 header.b=OBnfW3VU
Received: from outbound.mr.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-west-2a-60-percent-11 (Postfix) with ESMTPS id C896618003E3;
	Sun, 29 Nov 2026 23:13:16 +0000 (UTC)
X-ICL-RepId: 01a22995-8dc1-7c14-a5e6-a7532f958c40
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amir.fyi; s=sig1; t=1795993999; x=1827529999; bh=PlVDMRYnko6EBqmJVQHi1N6UTXD5bzeKWbBbK/6p7Xw=; h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme; b=OBnfW3VUgYhEKfVj4odI4P+YWacImTpXcrrj5Iysc/VQR1zM9AkOzG4x2g8ELbZ3shFledhG5J+grXJChVZ4Kb1jGKeqgP6ygKsSLtCzAP9WPDXuI5mlScOhwH8SIEVJV2l84kgY+2ezo2XbLyQHjPYg2MoXBKunS75QNjfHcWjEJmABpINWu6t7iucIl8Xox6Du+hJV3x3jmWDqTG9WA2GNiyGawPjbNoeg0A/Jv+sgkqNEuoS8Jgb6aB4UElITSgVb/MlA6zptHvfRwIh7xNgFMbrGjpypa+nMsa99yen7hJvX0N71d7PbnwVDpndh3v1xh+MOR4DGpAXqJZeopQ==
mail-alias-created-date: 1772325270256
Received: from archlinux.geep-firefighter.ts.net (unknown [17.156.200.36])
	by p00-icloudmta-asmtp-us-west-2a-60-percent-11 (Postfix) with ESMTPSA id D492218001BF;
	Sun, 29 Nov 2026 23:13:14 +0000 (UTC)
From: Amir Hosseini <me@amir.fyi>
To: rppt@kernel.org
Cc: akpm@linux-foundation.org,
	edumazet@kernel.org,
	davem@davemloft.net,
	brauner@kernel.org,
	muchun.song@linux.dev,
	linux-mm@kvack.org,
	netdev@vger.kernel.org
Subject: Re: [PATCH] mm/mm_init: don't shrink large system hash tables below low_limit
Date: Sun, 29 Nov 2026 23:13:12 +0000
Message-ID: <20261129231312.1442788-1-me@amir.fyi>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <awgtymEawotNXV8f@kernel.org>
References: <awgtymEawotNXV8f@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: L5hJFUsnq3FLU3Bd3ZKKfxkKE5l7olwS
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI5MDA5MiBTYWx0ZWRfX/ihe3HWJ8txA
 ov7mstOVQfOLtS7pneMu1JT+UCqBF9ODVPtUZEv6UWvd5XGJc7QKouDh2x4qn0ZyhUSoNOS97Hu
 rSlLjWKZR/k41cz6L79cGfKq5RTAWa++GtqwT1n7WTFsxMBDu5Iz63dKnr6Fyepbf8l7mYaaAN9
 zHY2SM+AGZa9ifNA0wfoj3FQEBkbuItUsbkeDdmQMY4z3gTGmtP3ReU86PuFtF0kptLEDi3kWB0
 36NExGzPemeSZueXv69JOMPJ3iBNjxu1m7QmBwTsFYxqlsV+CLuOnmVZd6gp0kD224Z+oXdWZX2
 mBvbp06ox3kGi5Gpz2stlgW3oAfQn9S/T9p/qPkUEOHWYT7od6Dj6MJabHbAu0=
X-Authority-Info-Out: v=2.4 cv=YMwKWhGx c=1 sm=1 tr=0 ts=6b0cb18d
 cx=c_apl:c_pps:t_out a=9mRn2PO/+PIrVdEbaIuMPg==:117
 a=9mRn2PO/+PIrVdEbaIuMPg==:17 a=zJRp6_cAMcgA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=AZoGnDOZhPiq548KR6q9:22 a=wr3UKCLlmGLio-K0T5Oz:22 a=0FTeTjWnpOpfqnUf2qkA:9
X-Proofpoint-GUID: L5hJFUsnq3FLU3Bd3ZKKfxkKE5l7olwS
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI5MDA5MiBTYWx0ZWRfX8IGScN72+RF0
 /56nJtuq/WZkfobdnT3GW0HpsQdWRbi5rv6Wjcj/q/ATT8g8tiWO04eZSY+JU2jmS8GIULpH3+p
 giNH7Q6LxYP3mt0fK/zsqhmr0RVzeY4=
X-JNJ: AAAAAAABjq0vkFzlOuGuwWdpD4ljxsTLBWfQRjZTa8Bl9nm9BF1p22WmsYIeLW+A5Vtu0i
 VIYViIqCu06Zn5vW8/AA/w5is8yTlAL5j++AUE7qgYmhWIO6BIwgXjE4s3m8DxMvXlM3O5
 t9Mh/Hm16rACRmEU49RZbht05zxke8Hn7DKP0Yw0mA5r2N/6/HI3+APeDVHIaNUMpGowau
 aL8/boCncZjc8PuXJjSU8BQEKGjeIGBjFzu863wESFbLXnwlzZ3y6vVjHWZxyLqjJBJJ0t
 i3X3lczmp3+5xCKA4UYNcKb1CbYcBAS7YY1ZCfaP+GlJUfcB0zliotjOuOdimQaJROWj3e
 ixlrAjj5TA3qoDEgBxQIlJFsXqvyag3mmqmvsfwrRf2LihQqPVE3ZalxDn5KE+CxFZvs1Q
 V+iTHjyM/EPA8YAPWaqFGJOz4WRVhUsGgQJgqQubp62sfmcFfCvQpOlB9wuEMCRVdYbafr
 4SG3cSyw7rXL2PUouDGf+K/HBZznfy0QQEsQ1ZPPTy6btFlJmJBL2LAh2EO5rBLF+L5ebv
 QnZ/Iq98FVrPNebIBDeIojkIVkMGw95kKOtnYqQWGYI/i10zqNnP27UlyuFHnG8vXgkf9w
 X7SJaUXuK6m3EFUHmD8/qTCy1+paZQKPo9DQF1k6arQNb0S0SZcWG7y4mOK2tQKKtuUwdl
 86Yhwnr30hj8UEKMvo1Kp+N5zSXlZOUMclGkBygOgR5NlXh6N/8egbnlSlLwsLVithEFhj
 TCArgBrkh8VBJY11cvsQ7PhKLb37p6CTmJH0f8Qg9z+aH3SMFYL/V2nZDwjckMAcEszqvI
 aphzPVzisrhT0uwYB8OUEuEXvB/AeFN8IBpDCGNUSLZFKPy67VUWxWyp+8RDJXopJ1Zmmp
 UPzCaz1UGhnHrazzyZsvEs1KcQjOtnxaCjBIqJW9MBYAEVvDvfCIrnRuvgjaayWpYNH+qQ
 PdXdEpv7c0ujbm7srYuCeBM5DKZ4u1iOprWmKd4j9SKAlow12YM0Ey9+5ixtwTyjRQGe0d
 WqKMq+9OBzfd/tvva83Vd2xbRbPNL15C4RDai8AuO5TxGz/WeMc1GvX9Uugy+wR5EuSYsd
 Ee84LrzjepfGWTsAefDPm6/QUyR8sw2h/aMX0xOBAZq+uYTK16nTJOsLPdjO+yHnR/+ZQR
 b3zmudb0VNncEJeXDAsea3GYdTYqtceR6xCWeQkt/wYAmQE+66bPn/NlDcMLKgBhON2MIr
 4ubqqSl0Gt6ikJHg+x4rQ/LnUqo1bKF7GsjKgP1y8hYpx9a3iggfFVeDbzXNxDE=

On Thu, Nov 26, 2026 at 03:02:02PM +0200, Mike Rapoport wrote:
> This is hard to read :/

Sorry about that, I will rewrite it in v2.

> So, AFAIU the gist is here is that page allocator fails, let's fallback to
> vmalloc_huge().

The main problem is what happens after the failure. The loop keeps
halving the table below low_limit, but table_perturb passes no shift or
mask, so TCP still uses all 65536 entries. The first connect() then
writes random data past the end of the table. In my test it hit the TCP
established hash and the kernel crashed.

> The large hashes are normally allocated at boot time when memory is not yet
> fragmented, so it's very unlikely that page allocator would fail.

It is rare, but it does happen. hugetlb_init() takes the boot time 2M
pages from the buddy allocator before inet_init() runs, so with a large
hugepages= there may be no order-6 block left. Muchun hit this failure
on a real server, which is why e67b72b90b7e moved table_perturb to
alloc_large_system_hash(). That works on NUMA because hashdist uses
vmalloc, but on a single node system the table is halved instead. On
mainline I could only trigger it with fail_page_alloc. I first saw it
with the out-of-tree ASI patches, where it happened in 3 of 4 boots
with 2 vCPUs.

> AFAIU, we can just drop the alloc_pages_exact() case and keep memblock for
> HASH_EARLY and vmalloc_huge() for the rest.

That would fix this case too, and 64-bit NUMA machines already work this
way. My only concerns are that on x86 tables smaller than 2M would be
mapped with 4K pages instead of the direct map's large pages, and that
32-bit has little vmalloc space, as the comment above HASHDIST_DEFAULT
says.

Either way, I think the loop should not go below low_limit, so that a
failure panics instead of corrupting memory. I can send v2 with that and
whichever vmalloc_huge() change you and Eric prefer.

Thanks,
Amir
