Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796468193;
	b=OxAYn3qC8k+HeX69s7b+jWo02t/TCS9+GdtBb8pziLZEBuD7AGGzXeKXO+T/tWqr8VbK
	 pd4c5PJT4+7A7Xg5SQHh1MdOGJbWH4DfPREoQyrmey5idWw9ZBcAZh1lDJcl89IW7pfDk
	 wm1bnsrDHphfcAH04LEcKRU9qAV0ai2LF6ZayTa+vNHg9XB9EEIDvhc1BR3z6mbDYLfOb
	 M3KoBkujFUFNvCqgohUbBF0LP90Pmm4UJsFHujccJioFsPCU3bhD3weGucfFRvbepSU/J
	 wkjRnTFpumk7ejnFONAEEmKmiiTvJNUvNGXhmvJwaK3hXn9qyFyCND++PwLSjmTeNBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796468193;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=4bxx6PsUZrEnBsW1u3UpLPSFuZTJ/0iUEMe3UbvnIwo=;
	b=kukk1E8UbINve0G8Tu5AZ0E+6LrJyLiZ336obAWw9PRKCZox5h/VJ660VGxJXWKBpYM7
	 byluHiU41GyD+v31/R9CwgEveRlQ7oOGtRMVFOZaBXEXY2vGj5qh6Ttd9aADZUd1Q8vEy
	 oaNGL8PFkzdutAJT0pPAz/YCGsPpr/+0uejRlOU4HTfGGeq39TPqTCSdV+/eBt8dgQp9s
	 +sgxr+1RyUZpnr5OmU5NCT+CLb6Yagsy73MPn5f6bSvl2MpVYfaEd/SLhQq7cbn3WiZ/e
	 wvb8GgqDbu7X3cx7c3ha5YZ/Yvg5pdr42yFqRjJbzJhUCdZG+1m22iDGPuOLUggTHsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jaeyeong.cc;
	spf=pass smtp.mailfrom=jaeyeong.cc;
	dkim=pass header.d=jaeyeong.cc header.i=@jaeyeong.cc header.a=rsa-sha256 header.s=protonmail2 header.b=hO8Y20v+;
	arc=none smtp.remote-ip=185.70.43.97
Received: from mail-4397.protonmail.ch (mail-4397.protonmail.ch [185.70.43.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DE94606A322
	for <netdev@vger.kernel.org>; Sat,  5 Dec 2026 10:56:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DE94606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=jaeyeong.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jaeyeong.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jaeyeong.cc header.i=@jaeyeong.cc header.a=rsa-sha256 header.s=protonmail2 header.b=hO8Y20v+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jaeyeong.cc;
	s=protonmail2; t=1796468189; x=1796727389;
	bh=4bxx6PsUZrEnBsW1u3UpLPSFuZTJ/0iUEMe3UbvnIwo=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=hO8Y20v+CI2sC0x3OBStdP+f7cyLZES2Aj9QWO12uEFk0qt6Owfhmw6iNWy6SpiDC
	 kp4VLRHfNPk3HcxJ2cR+dLWLpEIhX+rnAYQ1tm2//8tsiIXgUpY9HGSILhDJP58eSi
	 Z+yUyPgmRGHf2tS+8zJ76TiimaS1sZSJkDQeRhtIFUu44L0NemdkHLyzkEQIRY0P1R
	 Gr/Z3SCULC4WphNXfNFhBEIBJsChCT4SCkNdsLDA9paieLRWHDSA3c1F6bChd87WQ/
	 CmL1xHeZocVV/gFS85QueDB6r+N6qP/2cxp6/Rv8cT7KeCj7P43A/2hb2MWSa4flyO
	 bU7zBUimeOsWA==
Date: Sat, 05 Dec 2026 10:56:25 +0000
To: netdev-bot+sinfo@kernel.org
From: Jaeyeong Lee <lee@jaeyeong.cc>
Cc: Andy Moreton <andy.moreton@amd.com>, Alex Austin <alex.austin@amd.com>, netdev@vger.kernel.org, linux-net-drivers@amd.com, Andrew Lunn <andrew+netdev@lunn.ch>, "David S.Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Subject: Re: [PATCH net-next] sfc: wait for RCU readers before reclaiming failed CT entries
Message-ID: <179646817823.15645.550359851772240285@jaeyeong.cc>
In-Reply-To: <179626795510.3305.10442888705932848341@kernel.org>
References: <179626774776.1539442.17436520173285566977@jaeyeong.cc> <179626795510.3305.10442888705932848341@kernel.org>
Feedback-ID: 177356447:user:proton
X-Pm-Message-ID: d5a76dd8d3f40e96809849e130d8767469c8e84c
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

The issue was found by a static analysis tool.

I reproduced it under KASAN with a focused kernel module reproducer that ra=
ces a failed FLOW_CLS_REPLACE against FLOW_CLS_STATS for entries in the sam=
e ct_ht bucket. KASAN reported a slab-use-after-free in memcmp() while the =
stats lookup was traversing the hash table after the failed replace path ha=
d freed the entry.

The reproducer was run on Linux 7.3 under QEMU/KVM. This was not tested on =
physical SFC hardware; the firmware-facing operations were bypassed so the =
test exercised the software hash-table lifetime ordering.

