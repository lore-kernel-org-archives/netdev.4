Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.91.233
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796985517;
	b=xbXO6/F2wkFIWLBdgp7mcxmMQ/Guuqn0FIn1T84oHVnFsTn4whpRtHOYPT8eSq5PZqG1
	 G3iBmZ/fVC9KKlvz7bqZ4A2JyWE5088BVemyAyj88xnSV7QmJ5RMA4pwnYbHGPBFiRIOH
	 psczrSB5dqwOYHzQvmIYBHV6yYsWgfTR4ePSJygV71qDSCxeMGetCrctZ+L3Bw85d4EQ9
	 VWkFUdHoVN1o3jYIL6uOjKlfaGLUkdPxYcQsnHM5nPawoi5fVhKokWD0n6+wxgm3pROpJ
	 vaPb16CLiZ/mqU3AzOyaTQP8PVnBayCJKD2lA2V697UZ5SSESPPLwKaT2EtL7B4gfKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985517;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Info-Out:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-JNJ;
	bh=Q4rycPwtzQcnE0/Qz+ZTGSiyjB/5JhnK/Fz7e597Ggc=;
	b=nImrUpBDPED96YGhbjiWlpm3wXT3trtZhk7gKS7fYXkG7jOQHpRjnnQ7OiuSexrx4Sbj
	 hPln/o72nfCNMNmHARMlkP6s9AnCoC8APPg9rQdVIXvUgwU40O1vHEbdM6K5BJI2LcP51
	 yghxcLvRDhjxvjD2+wq7n9ejGNLggwiVcelZ2Mpx4DHP9NYZ++NsoqxPQVjnkYCQ22oTE
	 lwimRsY/IjTA8I6kLAeS08958oKlyHl7B9HwTzpfvJ/QLK5ClT+NBEXe54oDhmtWKfSjY
	 Z73LlPh2rG4rY2XXKA3iLn16FMmzycefhbf/yQKiZuURP/vc7qBbfzo+iKO3dszDWTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=verdict.gg;
	spf=pass smtp.mailfrom=verdict.gg;
	dkim=pass header.d=verdict.gg header.i=@verdict.gg header.a=rsa-sha256 header.s=sig1 header.b=eVhx0OLc;
	arc=none smtp.remote-ip=57.103.91.233
Received: from outbound.ci.icloud.com (ci-2003k-snip4-2.eps.apple.com [57.103.91.233])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BC68606A325
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 10:38:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BC68606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=verdict.gg
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=verdict.gg
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=verdict.gg header.i=@verdict.gg header.a=rsa-sha256 header.s=sig1 header.b=eVhx0OLc
Received: from outbound.ci.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-central-1k-10-percent-2 (Postfix) with ESMTPS id AB7B618000BC;
	Fri, 11 Dec 2026 10:38:29 +0000 (UTC)
X-ICL-RepId: 01a264ae-d678-7cf3-8936-cd3483078839
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=verdict.gg; s=sig1; t=1796985510; x=1828521510; bh=Q4rycPwtzQcnE0/Qz+ZTGSiyjB/5JhnK/Fz7e597Ggc=; h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme; b=eVhx0OLcM/udoKm6SdIDJ/dFZAaDNSKdfzcG7Cjffk0chjPCxKp4GfgivJx8u8oInLWRVtaQuaSLPTQ6fBG9Gr0eZRR2vWa+p103balnxiJsZlsGfNHQ+IirZB0/MEK2ApBi1q6Pd8fI0p6RfzHWHbffxp0HBSOgRfka1PSaWfiRTOdijJ2lz5JOw706TrLZpC0Rcb2zQ/DOAPfLVuDlmK/bHMTWTDCGaNV7C8YastP/flljmwyjrpQFNRkPToydvynVUq1ncRDN/krDlAIic22GYA6WG0/tL3ac6XvFrNmBk6KCxya4NUP7JUFwdEEoPo/S04qJAztvzBlfmeq7kw==
mail-alias-created-date: 1621344842221
Received: from DelNac.mail.msk (unknown [17.57.156.36])
	by p00-icloudmta-asmtp-us-central-1k-10-percent-2 (Postfix) with ESMTPSA id 2779518000B8;
	Fri, 11 Dec 2026 10:38:27 +0000 (UTC)
From: Vladimir Vdovin <deliran@verdict.gg>
To: netdev-bot+sashiko@kernel.org
Cc: dsahern@kernel.org,
	idosch@nvidia.com,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	shuah@kernel.org,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH net-next v6 1/2] ipv6: Cache pmtu for all paths of a multipath route
Date: Fri, 11 Dec 2026 13:38:24 +0300
Message-ID: <20261211103824.83185-1-deliran@verdict.gg>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <179698144620.3148.2664627778530970650@kernel.org>
References: <179698144620.3148.2664627778530970650@kernel.org>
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
X-Proofpoint-GUID: C83oODyDxwqZwHLIRnkPrG51juOol9zz
X-Authority-Info-Out: v=2.4 cv=G/WJgNk5 c=1 sm=1 tr=0 ts=6b1bd2a6
 cx=c_apl:c_pps:t_out a=2G65uMN5HjSv0sBfM2Yj2w==:117
 a=2G65uMN5HjSv0sBfM2Yj2w==:17 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=fajnDIswKVxD1YtQT70F:22 a=_Rz6fQ0WGzhFMRq6gyht:22 a=3aRjYWjn_oSV75pSBewA:9
X-Proofpoint-ORIG-GUID: C83oODyDxwqZwHLIRnkPrG51juOol9zz
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MiBTYWx0ZWRfX0ql5ZqhQvUkp
 hWYuaG3zG4yX/eYOa8BTDq1J+6BWuqE6HOmOSvuQpZAHYZqMWMMyjBzgj7Z63xf8koNw9jvHBDX
 laVifV9D7ESkj5gAJi7ftNg1t5hHAx24C5gmjq+nspHspfa9oDNTtMN0quZI7Y4Jdx7ckfWpYo6
 xqUsB/+LEUUW5pFRbCbNGLSC95CvmHMUtGILCFk34jm1THK/Q64xIIaxa2G0hG5nWnR19fEuFvG
 71bUsDpnLZyqsvMipXIOMGMtqDkiisjuOCJREndW7m1ayaBLm7xGzoUl6GYRlUaYH8SkvHm7duA
 J8HepUJDvAE3YTkZhu9tKGoEQ7f2W8OIBq7F0tsOAQ2muiNJYmZCqqxD937yjc=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MiBTYWx0ZWRfX8YUBC0P1+dVC
 2TCqmeIOEKtyKWvVLXApipsbBlhsyeptwHZktVIS/tSJiE69kRlM3lZUCixwElCpzqi0kKe305l
 04Rb48VQtf02Cp+0/JTEkNF0SOsPAjY=
X-JNJ: AAAAAAABSF+qtU3vLjRhiRw5eiJW6938YSbq0rPkzRNZ39g/TGuFdMJJh/6Fdmvdj8dBzn
 bXha93Z4ws+tyuuL6gYgjPUkrIg0UnQLhWbpwr5D/+uGOcoiMyPXEFIqM/iCyG8z1K1/m5
 T2DIh8/J7+XE4kMfBktzmLu4AA7NHeabNOi7eBcVdtc6x4pjO0+LJWRaCrARfdawYNf4jn
 SalVAEeGSTXRH6xn+LKYkx18RrfcJTENq9Hl+Dvr/g34hGdWAvFZXy77h6kO1ZHfjw8vz7
 4ZUoVyrVqH11O7kR4o4broRGx062fPdCycPo48mdpUr0Y9MmN9bBXh792NOcZasvoQxGUS
 BSevnMValA7fXV8NdBTN1ip3CSiiSm8tTvVvRKiY20co5YPaakHKLzodpvZPxvMk4NG6V7
 r60kDQxZ2qFv5Yr3I2PqeeeAa86UUnsDDerVePAF5P2p8lI4+yDmIWbalLijYfW/xS0KlH
 4kGsQt9esfrjYD3gT9lBN6HwIWf4laaXfKa2d3X6Yac2goN86CBbrrbQ6DoKydZwEn49HN
 sDjxSNgMo0uSx/sBI8kp91FgtxlUN8rdeOTBmhYh3/tU+VrR+BUbLLHnc9Mau/Hf+8NRjq
 2IW7oHQQb3eiqZ3OMV+F/yIov2E1CjvRtapQxSHV2fFIp5R+mRF72d4WZCHsy3U0oFeSJT
 AM+QDaXEc0ZyRfFICNBZ2Ii7coH7nWbt9K8I7t5OIhGWW/uJP0nKL//j+CEftnFMVdJEdm
 ZmDTLxrW045QqHVoeHkrAe+uq5rturV6WKYLAdQBWDGoHQHFMDndYMdRXalU/iN8mMkQSc
 wd0A/ETexxG9aP++kvbYGqfpvaBwFTEefnWONWc0nwFYBMDu7rw0snROBmTVVXqh+Y4UUW
 bbtv+NCC2Yy7yPIG28hnhZ6BkEZYOdGqyQSgfoBm5wmAGxl5kGGmwArBOBDqy3yYLATnrh
 9KnB3PrEEUHCJK81KwlCp0TsO7RXll+iA/UnS+jX7KTHTZ7g1C4JjQWl4ERnm1ySYqE/Rc
 SxeB899sKUtK2GyfDlFWPZKQr3ITawYgHSgyykI9EA1rI6DRNPXfrIfVF0wTj2pvzIVuuU
 1mdqPZZ0sbKVI1jiUkVZi5YrDqeFpW3ezjV45DUn+lREQlOQrE8BCImJqxLpsf9R7nQr3v
 OFqIqRMxTwjnlIoraKfhIXdL2pSphJxEYGo9aS4lKfi6P8rPUacJiwtyGicTKhxKOxEeSa
 X/RZtaB626f3fzbjW/mD+AbFqmf1e0RvoxunzVAnyRDWrAnKzfG15IdASVDxRru3b82ZtU
 OsE9YAhR1dTWApofAyyQ==

> Have the dst accounting effects of one exception per path been
> considered?

Each new exception counts toward gc_thresh, so a wide ECMP route can
reach the threshold sooner. Crossing it triggers a GC check. Allocation
can still proceed, and ip6_dst_gc() rate-limits the scan.

> Can this cache an unreachable dst as a PMTU exception on a path whose
> device has lost its inet6_dev?

With an explicit route MTU, fib6_mtu() can pass the check even if that
nexthop has no inet6_dev. ip6_rt_cache_alloc() can then return a clone
with dst.error set, and v6 can insert it. I haven't verified how long
the exception survives after IPv6 is restored on the device.

Ido, would you prefer a check for dst.error here before insertion?
That would keep the early return and the multipath walk as in v6.

> Does this need to run the whole rt6_insert_exception() epilogue once
> per path?

Yes, each new exception takes tb6_lock and bumps the serial number.
An in-place PMTU update skips that work. Group members share a
fib6_info, while legacy siblings have separate entries on the GC list.
I'd keep the existing insertion path unless measurements show that
repeated invalidations are a problem.
