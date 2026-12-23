Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.58.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797992473;
	b=lCZ6+a525si6Bc52VLG6Fd36ZzucJyo9w1Pe5XerfLsr5Rbiyp0Z85Vh9wbxElbFRfZC
	 F/QV24pDuEAgN6i2bHIYweSUkWib60mF+ztoj0S9Ej902ERIQaaD5+XC97ewb/AapMbBt
	 ZdAgltWWxyI3XgwTD+4D52Oq/KUZh4D71xLyAB6ZQCqxHR7Vtd+hhXjBEEgFTEMnFbKcK
	 RtjtRqP+6H9XPmqu9X6js8ii8dVy0D3kI4twGjFwpFyaeudvL3Yn5/irGwCEU1Ml+HV9/
	 hGMbOAtkzEAlp4C52ivrcrBA07laWn4ZjD1aQAc/iiNtr3jUoJgV+lHK0KQ/l6vb1Pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797992473;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3YPoLtWvgCRTWzF028o5TwBvsQjwf7ga5xe8wKc3HOI=;
	b=Bdb7pr2gaJvg7vcPHbhoL/kcW7Y4USIzMZD8kAptK3rvLK5F7TGTy3aw3hOJFDcCIrEE
	 V/JDFHQRY8mD8AyxT+3fGMXYPj82hCnn5x40LGcpUX5npNnmZkcL3OBPZaAJ2jRzm7fX4
	 TQzXuG2bfhFmy2RDrbG2dUze+MOLsv9Uv627S5XseIu4gP8jFogSL89ekEHhJ+eCJJTwd
	 PU55JmMSVyb1626WtvKg/2uAIJr7Sd2eE0m9cNFgmic/hubRO4FeAeeIHpq3q/NtsODOs
	 KoKcFFL3n3xApHfOtqSbt6K3etO7goznEFuOAGRlFvEPlvPE8pAAnHKIRtF0R/nnQEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=fK8L+1a+;
	arc=none smtp.remote-ip=162.62.58.211
Received: from out162-62-58-211.mail.qq.com (out162-62-58-211.mail.qq.com [162.62.58.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37CA0606A31A
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 02:21:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37CA0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=fK8L+1a+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797992460; bh=3YPoLtWvgCRTWzF028o5TwBvsQjwf7ga5xe8wKc3HOI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fK8L+1a+vw6apvkV0EVC5BWdnkIXyny4AkCZuIcB8dLgyvuHZ2oSLUF9zjtdGQat1
	 uRbzEXsVg8cYUx6LPPeGAwWyLkhBvu34kR/gjYjkXXovtiaP4+DNo1PfCCoIrsZDFq
	 m7wxlzAJdwKl4Xvh820qwKrehCsiEcwou0T9LB1U=
Received: from DESKTOP-6LNKCJL.localdomain ([111.199.66.152])
	by newxmesmtplogicsvrszb51-1.qq.com (NewEsmtp) with SMTP
	id 53420866; Wed, 23 Dec 2026 10:20:52 +0800
X-QQ-mid: xmsmtpt1797992452tid6xyd7s
Message-ID: <tencent_90137828B4F416EAD300F71C5DD40A45A107@qq.com>
X-QQ-XMAILINFO: OATpkVjS499ufVX7+RfST3mVGrPEABh5whYVJ7yfC0Z7sdNg9FRGVZnMTTbz20
	 Mh4sOmDWnETkyt3ON2O1x6Ipal6MbphQ50bEl8YEdFNlZcMXB9hZANJfS8ifi5LIOufu9Jqm+edw
	 Y7GIImNJgThYhgvEvgPoLaGAimXV+bggWIzTEBzG2AZ0+7tGZRLJQ/eNr+8lYOEX02fLnB2i1Qdu
	 8XR9YrZ7M2+1vVV2ChlVcMJdubDidCdJMzdBruicKPbGekLnFr8FA+VpE5uNFh9pWFX+bIQ3AA1l
	 8t0VuqmZb5yj1HnHCmmUd9rIqBQwCP/BTJ3bHDhZS/XPm2LEi64sBXg0TFFuabatd7/EWaDWcOrP
	 hOXeTcvNM5pc/yJt6QH0cZfU5tLaf7jcHb1lsZyKYHmsFB6+LJE5xc1hWIJWwyjA+ycFKAlJ5W0Y
	 n7R6BVuHU45ReJkVXduj/aGaBAPHgtJ708H7bvCQlIz+e/s2RD3Fu0TT1ZbWyTb44ZlqvR+omr2n
	 KvzRbs9orwmcDSxu7D+f+Hy+xRgQCP1405PqROFIrowe52CmUm2l24cbdMVKJ2iaa+VhC/MtMDtG
	 qSQBfL6z8XjUgj1XEKNQBcP3/KLdMrwl1wuDBqLdc9NNFgSoEuFVAQitfU7nncoWhkZYti/zonXq
	 3yt3LyKbzUsif139RjqmSIiNV711pkksM+a3Ivzn/q3BVP1QfbSwhRcTT8dstRdYTu1nQk4lO6cZ
	 La/6sRHNV5/mYMxLwLS3CY/EYgdnmT9BAxs7npou6NhjduSZHoYUy3c2uj978GUPQVYCDGTV96Pv
	 RYtJ9gq5uJHU+qtWHtj3zbO5bEszyUdVxHAirCpKqsJLQhVLPH/y8KSR54KTZwqetrSHEYoOIPpJ
	 /YmFNEbraxK0/8/Ag31if8kES3JBQjezsF5s82WXfCk2LE4bWJOTgt/7yV2RvJ4Jl/k7xGJQ+Gqz
	 Rz92aANBtEVmqbrVXlUdix5Weuwkk+l2fs7muVoO0KJdykzj/FXx2o3x69xLP1QYPUuZ7WMKVhmv
	 3ZszO4DCoh93tS9gCAHrftDv7U6EFCNc8v9l0a6amqv7AGoBMin/f84oUngCjb639EarayTU3NTb
	 f13fHHdoAiVRC1mVo=
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
From: Jingyi Sun <1045704958@qq.com>
To: Paolo Abeni <pabeni@redhat.com>,
	netdev-bot+sashiko@kernel.org
Cc: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jingyi Sun <1045704958@qq.com>
Subject: Re: [PATCH net] net: avoid 32-bit overflow in cstamp_delta() and inet_fill_ifmcaddr()
Date: Wed, 23 Dec 2026 10:20:50 +0800
X-OQ-MSGID: <20261223022050.4602-1-1045704958@qq.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <012a67a2-9fb5-457b-a0b1-9ea3bd865199@redhat.com>
References: <012a67a2-9fb5-457b-a0b1-9ea3bd865199@redhat.com>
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

Hi Paolo,

Thanks for the review and for confirming the Sashiko AI finding.

Both points are completely valid:
1. struct ifa_cacheinfo documents cstamp/tstamp in hundredths of seconds
   (100 Hz), whereas jiffies_to_clock_t() converts using USER_HZ (which
   is 1024 on Alpha), so v1 would have changed the uAPI unit on Alpha.
   In v2 I will switch to div_u64((u64)(... - INITIAL_JIFFIES) * 100, HZ)
   to prevent the 32-bit intermediate overflow while preserving the fixed
   100 Hz uAPI unit across all architectures.
2. I will split the fix into a 3-patch v2 series (devinet, igmp, and
   addrconf), with one Fixes tag per patch.

Best regards,
Jingyi Sun

pw-bot: cr

