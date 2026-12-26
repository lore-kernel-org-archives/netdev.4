Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798311177;
	b=OyGMyyJAUA4C5ZXh2fhWzGwZDjWTWNI8Px9X/C81UX4rl53Su7174KE1ngYnOdyjSNR6
	 17rDh1q8DHRCF9ZKoNh3i1T2uWWwTGsHqctVBmryKCSEmPSANDSj6szk6XazRZiJBcT4K
	 KPjsaYMzT+qL4wzNiXN8oA7bR3JbvMWa2+q3mHahjj8U28LJVqvQquEmgAVSE3pW15Omb
	 gRdPqJOPuwBk5TepOy0PqcKKHip37PecOw6K3jUSojweNkzXgcAmjVQIEUChHk62BTWbv
	 5tdCPTid/xtl08a1e1r95FH30bmLfCfiReLOcI5kNKMA9d4KgrQc7nDA9anycapuN6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798311177;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=XRymeVQxJs6NJLcMxme8UrRy4G03fsXTivTtPAksBq8=;
	b=x3Cn1XhRdZ2eMtuM52jDov5TTazk+H93c2Uw5LDbfSW7Jk5NcU9c+B2hr1zq8/7KiNpc
	 9d7WPZo0wHbjOKegl0tfmoRJW5O5bLimt1goFPO17vmi2Ew3+62sempGZH6GUE/2LLZmH
	 fxIYUMWsKOGOLQNtp+bv3BhM15B6yv0XprOrFCmb6kFiTRcKy63wJ+QX83by2/Q6U1b+B
	 wVBEpCeNQzsY1srxdu4PYW2aXx27/PKa9IJlzl9tbBSV7pe+ubpPLQQO4Fo/i3C6Y7msv
	 lCroYTiqaG78wn389JGUA1WrB7/JuRv+hTnk5VW0aXQdbfSYyhUAoN8QVtvRfonEE+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zc3RVWeR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0445606A31A
	for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 18:52:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zc3RVWeR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 37C701F000D9;
	Sat, 26 Dec 2026 18:52:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798311177;
	bh=XRymeVQxJs6NJLcMxme8UrRy4G03fsXTivTtPAksBq8=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Zc3RVWeRpYRoaf1+ojA+Te2JTWGi36dB+kUr5HGm1Mu/FItX78h2YSIn8rAwu/qSU
	 +phtIYcTq7+TQiKTUayq1L71pM7n1m4oFE8cpAJm4wagLwEtZeFO6MV0H6UoJqwFPW
	 623vQ02tf7ywy6ESCN5SasJjUps+vt353ESFVt57pgHATpYPCsZl4Rx8+nQVi2S3ya
	 6JqBpC4xKAJyTlm1NpTZW8dIliF+k1JlgsNQDq1WuccfcMhICQ069aX5V8NNzcWHS2
	 TKG2cXkDeAdrwxLRanng6PutUVAajedQ+crHRayDhdZgvwJX6kq1r9BSbUsgcvuv8q
	 F9nTqHnu91i8A==
Date: Sat, 26 Dec 2026 10:52:56 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Roi Levi <roeilev321_@outlook.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Paolo Abeni
 <pabeni@redhat.com>, netdev@vger.kernel.org
Subject: Re: [PATCH net v2] ethernet: enc28j60: don't read/write ethernet
 FCS as skb data by default
Message-ID: <20261226105256.32e788b7@kernel.org>
In-Reply-To: <LV4PPF63A47B47A503F73FA1E41627671D4DD24A@LV4PPF63A47B47A.namprd05.prod.outlook.com>
References: <LV4PPF63A47B47A503F73FA1E41627671D4DD24A@LV4PPF63A47B47A.namprd05.prod.outlook.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Sat, 26 Dec 2026 12:29:41 +0200 Roi Levi wrote:
> enc28j60_hw_rx() prepares a packet for netif_rx(). To determine the length
> of the packet it reads the Receive Status Vector of the packet received by
> the hardware. After the packet length is read and saved in len, the path
> calls netdev_alloc_skb() to allocate len(gth) size of packet.
> 
> However, according to the data sheet, the length field inside the rsv
> includes the CRC/FCS fields of the packet, so I made sure to first check if
> the user requested that the FCS should be appended to the packet data, and
> if not, trim it off.
> 
> Note that I've put the subtraction of the len variable only after the
> various validations of the packet, as MAX_FRAMELEN is set to MAMXFLL which
> does include the CRC/FCS in its calculation.

When you repost for net-next could you please mention in the cover
letter what HW this was tested on, or alternatively that it was
LLM found and compile tested only.
-- 
pw-bot: defer
