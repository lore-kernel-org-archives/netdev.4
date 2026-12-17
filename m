Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.80.4.32
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797469694;
	b=AL1zD/UEqPANl5EZilIwt1dx1msOdMu1mS9Hz3Icok+ZhVxoLLxoX2t+LJpKfJEX+mfC
	 R3jFkhH+pGFYZv3fN5R2A862Vt49DfV8/V4bTXJnc7b+4Wz2BbXtw/Qq05mU4SlIJeSIV
	 J8vi1BypXcXIjEgl66AyckYJvVqobUhdvosK6sydXdUIQC4GPJn4cHrms4VrQEwmZj3NB
	 lXJKJXc0wr5DYa4+KHWdHE9nmsTLs81zD5w6VKyihFQmSbb3M1YnKPHJR+2sWAz2EcMDc
	 r/0FhToze8XzCqO8ybhPewZV0NzVHoXB9mOJ7EdRg8mfQlYGfIdTdLtMopNWyvRvyqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797469694;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:Date:
	 From:To:Cc:Subject:Message-Id:In-Reply-To:References:X-Mailer:
	 Mime-Version:Content-Type:Content-Transfer-Encoding:X-Virus-Scanned:
	 X-Virus-Status;
	bh=oSy+VJqySzKQccf4+VbmySozCRf8tcDm5gCFp8B4jS4=;
	b=gcwFF4X4M+KVraoRJnDZ1x7dh1P1eydHcLBlsC4+pQ8c+BKTzaykBlMMJDDnXfNQ2LZd
	 1rv2QZO5l4RMZqskAwQPkW4o0vL7TjtE5cW9j01DrD7bViFUOKANMyS4v7XRbQOUARviO
	 Sbc4ZGZaLBZ3eXK8BMLqaamgXPPVgMGUWsDoGcLG6uzBkeL6AHIu+R7itodgVEGkV8q7F
	 x/erKpesdQhrkgthcuKosb4QU0X6fe0OdBNlmqSxftDteBCwa4DnxcxlHhBsSZuXqK7+k
	 ULS9sJyqWKRt52iICm8lnkPL7jMq49+0RWIjl8LJpMelXVDR7ciGBhmax6oB4ImIEIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uniroma2.it;
	spf=pass smtp.mailfrom=uniroma2.it;
	dkim=pass header.d=uniroma2.it header.i=@uniroma2.it header.a=ed25519-sha256 header.s=ed201904 header.b=eL+26aLx;
	dkim=pass header.d=uniroma2.it header.i=@uniroma2.it header.a=rsa-sha256 header.s=rsa201904 header.b=TARpqDjV;
	arc=none smtp.remote-ip=160.80.4.32
Received: from smtp.uniroma2.it (smtp.uniroma2.it [160.80.4.32])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 345AD606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 01:08:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 345AD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=uniroma2.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uniroma2.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=uniroma2.it header.i=@uniroma2.it header.a=ed25519-sha256 header.s=ed201904 header.b=eL+26aLx;
	dkim=pass (2048-bit key, unprotected) header.d=uniroma2.it header.i=@uniroma2.it header.a=rsa-sha256 header.s=rsa201904 header.b=TARpqDjV
Received: from smtpauth-2019-1.uniroma2.it (smtpauth-2019-1.uniroma2.it [160.80.5.46])
	by smtp-2015.uniroma2.it (8.14.4/8.14.4/Debian-8) with ESMTP id 6BH17g56001809;
	Thu, 17 Dec 2026 02:07:47 +0100
Received: from lubuntu-18.04 (unknown [160.80.103.126])
	by smtpauth-2019-1.uniroma2.it (Postfix) with ESMTPSA id 7AEDF120542;
	Thu, 17 Dec 2026 02:07:37 +0100 (CET)
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=uniroma2.it;
	s=ed201904; t=1797469658; h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=oSy+VJqySzKQccf4+VbmySozCRf8tcDm5gCFp8B4jS4=;
	b=eL+26aLxhwfe25Of6LKaVc0Gxpy7M3oCnhaCBhsqrKoGmUegfMKUpoGw75Tya05LQMvxjp
	bTSFHyOCfc2j/RAA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=uniroma2.it; s=rsa201904;
	t=1797469658; h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=oSy+VJqySzKQccf4+VbmySozCRf8tcDm5gCFp8B4jS4=;
	b=TARpqDjV25BLlXmMjd8FtP6JB9aEAmXOJGLSQvpwD8rAJwr31loTTvRJJJlcyNyIw+Tkuw
	70K1u4PRtHpQBVXYCRb5dZ9Zb8F4vJS1dx0okIXARFVeT/rLEzPhlcwM/Y7cQ/2jelKrk2
	D8QpzJFVwzrkHiJNuPZ8/A4mn376MSp6dvCdVmO057wzNrjDoblSC+SpHXmH9xR2X1NW2D
	kjOH/GU0m47MmLJeZEzO/BvGVWwmaOwckUwyJGINt5a05hM8Erx1CGvNYDUODgu5qwSJxO
	bb/udWFjXH0/HXCpgti+oeEN47uxKgV/G81RVwgmCnigZyke3+V+m9qt6k+9ug==
Date: Thu, 17 Dec 2026 02:07:37 +0100
From: Andrea Mayer <andrea.mayer@uniroma2.it>
To: Yunzhi Ke <1578597627@qq.com>
Cc: netdev@vger.kernel.org, dsahern@kernel.org, idosch@nvidia.com,
        Stefano
 Salsano <stefano.salsano@uniroma2.it>,
        Andrea Mayer
 <andrea.mayer@uniroma2.it>
Subject: Re: [PATCH net 0/2] ipv6: sr: fix RFC 8754 receiver validation for
 SRH HMAC
Message-Id: <20261217020737.40f92a980d7d9ce1cef1e600@uniroma2.it>
In-Reply-To: <tencent_7B028D9CEC2D1C8B9C2602669A010947F808@qq.com>
References: <tencent_7B028D9CEC2D1C8B9C2602669A010947F808@qq.com>
X-Mailer: Sylpheed 3.5.1 (GTK+ 2.24.32; x86_64-pc-linux-gnu)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Virus-Scanned: clamav-milter 0.100.0 at smtp-2015
X-Virus-Status: Clean

On Mon, 14 Dec 2026 17:11:52 +0800, Yunzhi Ke wrote:
> RFC 8754 requires two receiver-side checks for HMAC-protected SRv6 packets
> that Linux does not enforce: the Last Entry / Segments Left bounds
> (section 4.3.1.1, S09-S11) and the current-segment destination address
> check (section 2.1.2.1).  As a result, one valid HMAC-signed SRH can be
> replayed with a modified destination address, Segments Left and TLV-area
> bytes; the kernel then forwards the packet to an attacker-chosen address,
> or decapsulates an attacker inner packet through a seg6local
> decapsulation SID.
>
> Patch 1 adds the S09-S11 checks to ipv6_srh_rcv().  Patch 2 adds the
> destination address check to seg6_hmac_validate_skb().  Linux's HMAC text
> does not cover the HMAC TLV D/RESERVED bits, so the D bit is not
> authenticated; patch 2 therefore rejects reduced-SRH HMAC packets
> (Segments Left > Last Entry) rather than trusting the D bit.  Details are
> in the individual commit messages.
>
> Tested by building v7.4-rc7 with the patches: the reproducer's attack
> cases are rejected, the SRv6 selftests pass, and sparse is clean.

The series has some delicate points on the SRH HMAC receiver
validation, so I need more time to review it. I will follow up with
detailed comments.

Thanks,
Andrea
