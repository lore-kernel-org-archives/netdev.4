Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.78.36
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796342939;
	b=jsx65J01d2TtEDzCAepnrU3+NP9/a7HA49PPas04rVKg/mUjXVxFUnReybpaZKqRYnp1
	 LCS3WslfuBhpzB4PVgWFY0A+mRcmbGWziPtGutKOEtBvUe0UAp6pE6xEth7gPnzGNHndY
	 DuyvPyC42XtWnDX9Oe3El3eIwy7whfyeBl7iYRAZivDFE3rFIk2ThESEyaKfWRXWloqkT
	 bXW4eQeZQb5LGRjm0TK2s3Jwqnzv2JlcDqDtrrZ6rNJQc8k0POILvcw/a91q7HYw4ks2l
	 zqF9HHgvKw0DavFe2ELdzMNljMeCAhqKzR4iQ3wFO69gcZJC/bny4sLEe5GG+fw0PEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796342939;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Info-Out:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-JNJ;
	bh=Fn2Jg2EspWp39rxEHgNjFC+hV89aGz+YuJycYbPSg4s=;
	b=Gbd67YTLXZJGq7RXUzslSyhwxDfIbKAKuyh4cE0s399A1G5vZuVJ6wFKBzLPEKGGbuwL
	 zxz8vpNZZiNsPEadxybh6LA7B1hZoYgfz/BjCPTtCxYZAQmmKnFp1Lp46t8IkxEOf9srX
	 t7FcSXZ1vfNoY7TMnqM1UFjq1mIGncmEw1D1PCyvkfpHO6CtiyT+GOyyGguoGR86+g2VB
	 2AJqy4ArAlPyFabq52RvzKb5x7fNEnPAoHPAOzmQt5wY/tmR+XqY6IJrGg3QbVik5u/R4
	 rcOduciGNuFxo62YmWIGE9cq6vuXXRiBtFjCM1ifb/S9KydoSvKKIWT44RKpzZ42EFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amir.fyi;
	spf=pass smtp.mailfrom=amir.fyi;
	dkim=pass header.d=amir.fyi header.i=@amir.fyi header.a=rsa-sha256 header.s=sig1 header.b=M97KS192;
	arc=none smtp.remote-ip=57.103.78.36
Received: from outbound.st.icloud.com (st-2002f-snip4-3.eps.apple.com [57.103.78.36])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25592606A322
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 00:08:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25592606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amir.fyi
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amir.fyi
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amir.fyi header.i=@amir.fyi header.a=rsa-sha256 header.s=sig1 header.b=M97KS192
Received: from outbound.st.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-east-1a-60-percent-9 (Postfix) with ESMTPS id B26F91800554;
	Fri, 04 Dec 2026 00:08:56 +0000 (UTC)
X-ICL-RepId: 01a23e61-f447-7adb-9292-3951bd2d8fdc
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amir.fyi; s=sig1; t=1796342938; x=1827878938; bh=Fn2Jg2EspWp39rxEHgNjFC+hV89aGz+YuJycYbPSg4s=; h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme; b=M97KS192JNx+HfId3BvtSyuYjnv4+6muW5bM8d5+6k/Qg8mKySEFbfzj735Wt9zXtxVmw/5nNhrPDeGZxeUrbMMJBnKd/cALwHp9iWi+Wr1Jdh30uaG0AKdTA0xd8qrCesHB+XpI/LWzBfvj5lmydB1TwIYyFMEf5kEAyVEvA8rKvPUW8R8nO4EWTbUDdMFqe4HJV19uSpt/ToDBptLmA3JCP9UdAm4IU7vxEUG+ohzeUWKkwTJwtF9LAfbqKZQelYU0UymVyaqFVgj7TIpTcOMfJmpS9qKNVfQvvFLUHIRjl/xAPxzLGjLdoxhgXXJ6XT/yRWizhc5EfcMmFuCDsw==
mail-alias-created-date: 1772325270256
Received: from archlinux.geep-firefighter.ts.net (unknown [17.156.216.30])
	by p00-icloudmta-asmtp-us-east-1a-60-percent-9 (Postfix) with ESMTPSA id BFE8018001BC;
	Fri, 04 Dec 2026 00:08:54 +0000 (UTC)
From: Amir Hosseini <me@amir.fyi>
To: Eric Dumazet <edumazet@kernel.org>,
	Neal Cardwell <ncardwell@google.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	"David S. Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Muchun Song <muchun.song@linux.dev>
Cc: Mike Rapoport <rppt@kernel.org>,
	netdev@vger.kernel.org,
	linux-mm@kvack.org
Subject: Re: [PATCH net v2] tcp: avoid table_perturb overflow on single node hosts
Date: Fri,  4 Dec 2026 00:08:24 +0000
Message-ID: <20261204000826.102565-1-me@amir.fyi>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202-tcp-perturb-kvmalloc-v2-1-03af5be7b237@amir.fyi>
References: <20261202-tcp-perturb-kvmalloc-v2-1-03af5be7b237@amir.fyi>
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
X-Authority-Info-Out: v=2.4 cv=dYcVTnXe c=1 sm=1 tr=0 ts=6b120499
 cx=c_apl:c_pps:t_out a=oyWFxbOnq+dmhQrAPgaJYA==:117
 a=oyWFxbOnq+dmhQrAPgaJYA==:17 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=fajnDIswKVxD1YtQT70F:22 a=VVJ28YZw67JHBSQwrKnE:22 a=9R54UkLUAAAA:8
 a=em1xEMzb0H0jgeBpBAEA:9 a=YTcpBFlVQWkNscrzJ_Dz:22
X-Proofpoint-ORIG-GUID: KarUvSQKWMhvmhdD6QnnrEBDnGUA1b5W
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAwMCBTYWx0ZWRfX6Pk4/K/+9iom
 Z2XvznuWqzH16eo0uFiTBkfGJLnpe71+BBdmyTbrDQlf+hRi+ru16kP800rv2Wmrcf53HZYilLb
 Exb8dRuiFo39ZnO2sDAQRca5KC3DIRdCKcbCbpL2UArrikAqDUqdmAZmoK6PUziG7TQTPpO/K5W
 jXpN6pnQskzuHD1wwoXmbpEFBK8ARXHfv7uQ3oqx3dMnmJjpG1MW9+pOaFydChP7v6gUrlSKBbe
 XupQ5a9xnbgxbe9asfeJA1mAGIkOlsQI6mEk6rMB3+YK9UJKeLCBl3aqcg8A0x6RfhdKCj22GKL
 2rn4KREEfKK5jUacA39dvBf3JkeGBudZi+LIqD3GUcBi++ZQMn0FWRMpdtQuak=
X-Proofpoint-GUID: KarUvSQKWMhvmhdD6QnnrEBDnGUA1b5W
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAwMCBTYWx0ZWRfX1YkXd02PAcO+
 +FHDvqSXBNfgoKw0ZA/9FYfWu8yKNS35HEcHaKM7pK+P5/MMwuoUoLfofSrE1B4QF1MJB6guWlL
 ErovHB6hg+yz5ki2gix1LhD6hDjxNDo=
X-JNJ: AAAAAAAB2eOBKeR5QF/z3EgJuLG5B6NzEzjUqOpT1220KRMYVBq6ZA4RU/MjKJxrZjDwwx
 psV4KA5n7DhlNK1ccUmWzwDVUoi0LaqK3dataM2VklMD9J4WEirJF+yJtzNOrlSXhWtnmD
 wWRXctE8m3I2q75e4hksBkIiNZDZP/Vgif891Z9t6EafO7xLytvwCQBxfcWBTij9GXCLoA
 9dbYS/uM9QoTT+i+bI8aYKzojIhsM140fhBN+6bZBcWYIvzRBO+ENz96MweJveEpC/RxF+
 RqjosQ2gTYza6vCtoUdWk7LtPE5ifXG7Qhm6hP1qw3TBH3T8ZT08LojjGqk5+JXBVnBsDq
 yE9boQn8vZzkWwhy/4Ho4CDQhP2bsnF/t2/7Xze1fULq1lZukCCk5mcb4ag1kV8Kfrz9g8
 EMYzQxVUfNtF5V9vPFifoCioJO+RJgv7gkxxH8T9/4G6cM6+nnPw+5Y8J8TJT6FZeFYOC6
 uikc07rVTmKkbLA4uHq0nLIK1gEeiXfqlW3HnYrs+/6WoBVNueXay9jimHZs2edYK5rPDs
 fEe+9vdcUVQQCTT9aEmY/FAAFbCV1wi++4CSpl7uNbA1KQ8FgYd2acoFrMb6NVEBYcIGmT
 SEnbnFuNG5IuSkDNX932xY47mLTnxSlx1FrOs8FRWpt6UE/U/zetXjHl1wKA9WTHke1Jf9
 dkKQIb5r76FCgTZiST7wrrSlcmIO640UkYz2vKEMl8DUEJtSwVgOXfsi1/LSMe7z8PgD0G
 qDfGU2N8u0EZ4nmfywRXJtKrf406WTMwdorK2vbwU9cf+5Eq+Hp087uyvs5dNtfJ6cc/Ef
 NvKCLZ18gj7Y9IP+TyuNOh5UKqL3m6LRcdWlkGpKvLSb9x+2aYzToU7KGlJuZyrLszlQsT
 2PAuJbOcPRUUKbzBCeTSeDR7QLT7/CELyMcQluPCokw45LmsQWITL4P155BLzhafIcujE/
 epsZCOs7RVMfkysZr+vT5G4xDL02Wn1mczCK9sn1TQiYXNLMm5Foq/hc4LwvWnWFoB16Te
 EXZCEb2HI/EUlnJInuIHO5/v3h80sj1lzKZNRkA/d4vpzu18JFldfAYaHClcXtoA7cy16j
 AmxsQfd//Ro/ZjLnvArLnORsUfPs9Jn87mPpeZm/B9WRDROLgNXY4IKgQp1V99eiXTqthm
 fEFIW/7V1SNfDvG8zash7dqW7U827ou6fGoQzJg2xDV2BBgDuVtLDvnAVCKhgtIR0KKcib
 mZQb38YYKJoOqETdgxjUM1jRlOUwY+UcbHZxbz9rJPIPelafqnmH3BKalm4Wg9FRoOzIfO
 vlVDFkXnh/B/RCwluegZhPK8F2yPt2ml+ZNOVkLwel56ac

About the netdev AI review [1]:

"NUMA hosts lose nothing" only holds since a06157804399 (v6.19). On
stable trees up to 6.18 the table will usually come from kmalloc, on
one node, instead of being spread across nodes. They still need the
fix though. I can say this in a v3 if you want.

The INT_MAX point is right too. If CONFIG_INET_TABLE_PERTURB_ORDER is
29 or more (EXPERT only, default 16), the table is 2GB or more. Today
vmalloc can still allocate that. With this patch it panics at boot. I
doubt anyone uses it, but I can add a range to the Kconfig entry in a
separate patch.

Btw, I missed that the netdev docs ask fixes to say how the bug was
found. I hit this while testing Brendan Jackman's ASI series, where
this boot allocation often can't get a 256KB block. On mainline I
could only trigger it with fail_page_alloc.

[1] https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261202-tcp-perturb-kvmalloc-v2-1-03af5be7b237@amir.fyi

Thanks,
Amir
