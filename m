Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.190
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797163050;
	b=zqmZYZI/xWCD5C7/WKdLH1u3nOuxCtdVzKMiZpBoFi0osQteY1MbF0o9iYcFeJBZOf23
	 82g6K6ZZm77eCSioNliCPO4PfHUfkX4x6+L4DbicNRWGMZi5+0YL6QPbr2F0B7aHUjoDA
	 vMwzCgm49JQsdkXA+TCmXc2xNA2YaHqHdQrLouyoQVl/tlIufbQph8nIfsSHb3LEOs2Bi
	 bDJ+3T8acqd6cwXOVgecWm0zZymQd4/UeY/EE0eSF0+Zaq4Y7sOKG5tRaqcO2996RgWoQ
	 zdU9se4w8omZ2RGL/pF0bhmOy3rted8/0E+YZEPURD/S5WJN4d3ZWWZjvbWJcXdFoZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797163050;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZoHo5lJVHbjYkzf4py+3tR1rGIYDdTdffpgKBBbktAA=;
	b=CgfkKgI32s4pNbiFqExVoq7RAkxNrMRtbGukczNdKvClJyLRtECCoRPzF/LeKjUWTKEW
	 8NqkYTNqMy0Oi5zdeYX4/SrQUySnJihDyD9ScRDw+0fn7AU29D5n2TYAJqaxryJ0LjZ3A
	 drnEPpWZ6RxrBSd65ynaTvaWdJRtjsFXaXghlZiC9aVNupxFzHWbThakKnXPLHFsIBGiR
	 TvbNA6TJxha8XXgSZO8dMK5TNO/GBcTmjlmtGXw8mDWC3wp3tvxyfGHNZm8zgrP+DZjGV
	 +E8jLv6ryMwrRm7PAosGtB6TS/7wcq5vEfoBym1b0eotKxWotNT45vF1KzUk+umcD8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=x5Bbb1aM;
	arc=none smtp.remote-ip=203.205.221.190
Received: from out203-205-221-190.mail.qq.com (out203-205-221-190.mail.qq.com [203.205.221.190])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83436606A31D
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 11:57:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83436606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=x5Bbb1aM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797163046; bh=ZoHo5lJVHbjYkzf4py+3tR1rGIYDdTdffpgKBBbktAA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=x5Bbb1aM48zKoUIzVSVzcXF2NTMtpz0xzyCSbuOHNcx8R1ICWIjhXhyRmqaF4XZy6
	 9LKy40rQTuvj1UTTDtodqKfQiFLKODdWXThkSmXqgWsMoqHjo7SEDEOuNQMfMtrQS+
	 laU1ZoNbW23ZqfSkWR50P30RZqiukG4URpipLQwc=
Received: from time-VMware-Virtual-Platform.localdomain ([121.231.158.254])
	by newxmesmtplogicsvrszc50-0.qq.com (NewEsmtp) with SMTP
	id E57176B9; Sun, 13 Dec 2026 19:57:23 +0800
X-QQ-mid: xmsmtpt1797163043tx4b2h7u4
Message-ID: <tencent_849F34F32FF8DE916B966F3F8D218429FF09@qq.com>
X-QQ-XMAILINFO: NdOfaeYmA1G+CjQiDee2d9IVzxKyGelqP3kkwYAz6DOtZi5CY6ppdwDr/Zhr2D
	 yeCmnVsxjEFUulPeLmFy/V92WnEFTR7ZkO0bnmS59izpcR8hpoyzZpiayjiyxBKufa1hhIxUdfMS
	 dimiPwRxfVRwic34iApl+R6ED3+vzYka/Qkpf4MYNi9IBI0xe/Miq7V2Cx0r6wdPuzBn2jj2Ocd+
	 m5FAeH04VKawD7N394+D+EIdnahrqN5HxGvKJzVdjOZ9+k/M9Z733itmY9PJsigelz1OP03w9ieM
	 6Lb/vkgJUq9uOiT5Z8BZsdTd1a0Fw1DzjS0PI4ezZ6XpgGdyjQtc2LK9HVNxRt3xFK1oeUVx+9d9
	 DuS2m3+e2/aMqDErTvr/2g+wMxE/nizw9cuTH6nk5olUZXcaOiQZlR/7CTR6aVo4M9CNjDb8+Zx0
	 yUwrIvE439l+xM8oMqBPA7phRxXzym280+Uv7hkbSQKrfeXNmS9KQJ8fPkbnJ3T+gCFerbaF7ORa
	 r/sa1hSI47sM7jy4Hh/MzbxnfIjXli1Abr1XIGFEzH8rrVOWonAfpwjR6FtcUbX3WnqRJRHDBv7O
	 Kc22meaI0HkDXnv1tf6BC5B3c1XFH4UAf2aOPiJoNP+RbLer2Rt585fnEEFcjGwExjYZ0xr3g9Ds
	 xUwLU2BkQdKTjqyZTnNjD8u96q8I6fazZO4sGrnGSl6CDJ++Jny3itKR/Zag1mRcKAV8VXhPdPKx
	 +cx3evpRrFulDIVLCR7cqI6uogL2/AoqQb7l7MELxDXEbEGvTZ+HU09NDYkfRWYu0GsnmRobLlPi
	 o5rLSLV3abH4o7mOu7aOyz7iJE1H5jNk9aKTpdNOoQfOrrA9u6F6AQHsx1JHnEXqottYqvvx2v5Q
	 jmGqdsxmeKlXya/P0IQbBC6cvvKAGVt67IcJjxANfJz3dfv3BOf7ycdfqbmha3kaKcqzLBq8rG1+
	 Y0UoswV0cJ1dVO+ks9rHoWbbZqsHcwtXNrfrNKG06vss5GtnUmlNn2ruDgs2xcA9D4rEBMkT1JXb
	 W5/K9tNRhBLaP+x9bseGGGjwUxdEHvMfgryGeSQQ==
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
From: Dai Wenjie <3596417740@qq.com>
To: netdev@vger.kernel.org
Cc: Simon Horman <horms@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Eric Dumazet <edumazet@google.com>,
	Paolo Abeni <pabeni@redhat.com>,
	"David S . Miller" <davem@davemloft.net>,
	bo cao <treebacker@foxmail.com>,
	Willem de Bruijn <willemdebruijn.kernel@gmail.com>
Subject: Re: [PATCH net v2] ipv6: reject datagrams that leave no room past the fragment header
Date: Sun, 13 Dec 2026 19:57:22 +0800
X-OQ-MSGID: <20261213115722.22021-1-3596417740@qq.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <tencent_E8EFDDA8E6F376CED84FD8F4FF4FB3EA0205@qq.com>
References: <tencent_E8EFDDA8E6F376CED84FD8F4FF4FB3EA0205@qq.com>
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

Correcting my previous note: calling this series redundant with bo cao's
was wrong, and so was "the two overlap only in the maxfraglen <
fragheaderlen test".

Sashiko's [High] on that v4 is the same zero-progress state this patch
addresses, reached through xfrm. In the geometry it gives - transport
AH bundle with dst.header_len 24, fragheaderlen 1240, mtu 1280, and an
8-byte fragmentable dstopt so transhdrlen is 16 - the entry check passes
with maxfraglen 1272 and room 32. ip6_append_data_mtu() then lowers mtu
to 1256 for the first fragment: maxfraglen becomes 1248 and room 8,
which is still above fragheaderlen, so the window test here does not
fire and an entry-time check cannot see it either.

What fires is the second test, room - trailer (8) < need (16): datalen
is clamped to 8, pagedlen wraps, and copy cancels to zero - the loop
this patch rejects.

So these are different layers rather than redundant: that series removes
the dead half of the entry guard and bounds the entry geometry, this one
rejects where the clamp would leave the paged path without room, which
is only visible after the mtu recomputation.

I have not run an xfrm test myself; the above is worked out from the
geometry in that review. I can try to reproduce it and respin with the
xfrm path in the commit message plus a Link: to the review, if that
would help.

Thanks,
Dai Wenjie

