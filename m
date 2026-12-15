Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797356322;
	b=tODBjXFPzbKuLLYIUys7cCYsOiGCtpdKmakBBTRfzYLdTjhh5AnMbL1/ulOWgRnp5hNa
	 EBUJ196hPCo7LUGA2Of4QkO7k6/LdLlSjbchHKiyO2/0iGPUndtYFgTLs9va/z+2jd1wz
	 GkWRPnlIKwzud8ZadGyD2EbbXq8NE1vOYxjEpgVqSaKMAGp4rpJOV0VQDnl4frYuofrhr
	 h1ITXho+XK7c1uxPe1QuiSDleNx86IWgkeqzSM2iK4inb+PGYEGAvUoJYG456djyAnFGz
	 UJuB134XNJbISzJDNR92d68VasLb3QhOvODjkb6MS55HV2b7JbOTf3tp6Fi+h2+dOkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797356322;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=37yj34J9uSuTGUarDvoOYKxcWWXDrzYMzP12NMqbuxE=;
	b=w7ZxDU73CNpu7kFr+GkRNFKDP/mJT34CBnXs20w3lgo9PzUPHHISKxl2HMrgwguFrFd7
	 ov9PBDbl4/NUeL5JHE0cIff0AinAvfRD+jdL0FLyR5SXpn+qlliveUvdk9XWadgJI8IHp
	 GGGKGkhvjeSxrhL9sRmU7gf6bn2CPdddwecmjgvJsmbKoI56HMf9hYIJF9c3eOUouIZEW
	 HF3DaCFYv1YZ01X4ZDvbqNwPvmKGZ9KAh3bGtLPgmfJIWhknJ44jM7AbkEu8ihYfFGOPm
	 h4Qc+th2769Uu24OlJIfdjdbqeKgCJeesj2IaTGrJwCJcoADRcb9z0MFH4yx8ZHLTcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=networkplumber.org;
	spf=pass smtp.mailfrom=networkplumber.org;
	dkim=pass header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=atmfYdQw;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7305860A2610
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 17:38:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7305860A2610
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=atmfYdQw
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-ce146f2b8f9so515770a12.2
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 09:38:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797356322; x=1797961122; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=37yj34J9uSuTGUarDvoOYKxcWWXDrzYMzP12NMqbuxE=;
        b=atmfYdQwapl5B652l6ccz0FbDsQriufK7bRRvaOgcLUgoYM3kmnLvlp145y0v68Roz
         96LDk/MWLF0ZhM3MG7De5oDGZ4YhhjPxEamnRGtrJfsOrL3LsWFkeUO88ukJhqb04tIo
         odyjouDx+XpK4MQBNLhZaucwnLWVEcXpvFFyYrKS4iDsXgZiY2U987v5ZRijZliXIoxt
         mWccN9mCIt09X+SPqgV4E9lP4Z8IbOw1/hi1aEoDBH2CA89hBlMuLa/FT2ZHT7Ot3wht
         UzEgaI5xh276/6BXqLTJ3FY/Ht/NzMi0qSoStyLXyOc5Qli6JhmBcRwUaTLQlokWMITQ
         MAGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797356322; x=1797961122;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=37yj34J9uSuTGUarDvoOYKxcWWXDrzYMzP12NMqbuxE=;
        b=QxKgFpwtpSto9okA4snDaCiE30UryFen9KLNx2w1bNXGwGwr3jVe2Jbz13W+XERDCn
         8/xW1lYoBS2HO8BIh0+tPYGR1kt83WXNHo1i5DkCWr2tF90T0/N/tyozg96jZvwS3Ypp
         L8kXnoXNb01NynEeMvGsZTHixAAU4ddkUaIN8F2dcrGH69isWjq2OS0rQkDQBAmyAeBl
         ZiW+iCJV7dAzasGqup7WFMwLw5Drb3r+b5xyOpaJI9Mcp1mas5aiRmzCYkjcp1mLL6pR
         eo17he94kQgQzMokIoWgNlvq/PXI6iyLjq2K3pI7N3/BWoGQpDEodVEhLEwBD/6JV5XJ
         1eew==
X-Gm-Message-State: AB4q+uHm5bKealhw/qLmmMADt8bRsjIpU6DmfPRMadJELKco6rMz6jgA
	B6/I3mn2AcxDX4Z78Fr9BBfeKQJ11O2DfMwmbTu9U2BwGoH7BU8O4RwZXaIpVQI66grG2sVsoG3
	3l8FAS9c=
X-Gm-Gg: AZFdTZcIIPzNhXNydQBEiIjFdrLVlP+jAAXVNzcrWHmQ0JfkZr9So/aBiy0/E9yzQ+A
	rHoAStp1uSnNt/WJLOs/FL5XB9NtFK0MelhQW2TC1cnaOI4KrU+N4uyQCQqwz93kQtp1Ago21Lb
	WkRt46ipsX7kYDBdeQFNmZNAoYQa4ByzPIz5QfVehiD/hMmo7egs2xKgQkjtp9xlvKZ4tLaG14Q
	3w8jxRICTNzGhUVyEIaXPotXIjaHs8qEuzZ0TJEr4FOzPn0SNpb282Yiy1wq0zh9Pw5Cb1MZihh
	zN6s56rvhWU0pZgy7FziHaE3pISp3NIpLFmAcQWi2zG9ukxdd4TitAO/+0bFLkez18z7YKD0KdN
	Yzsj3TPRiufbh1sg1IYA9GZtJVbZhmTeTp3jB4ohTVq2H7JHHivAIiEqsazlaokH2Nv2ViN2OFs
	aXFlR1zm3mla7w8B27iOGlQecfUDEqudJlMR0J5gF3z/8RaloAIdAaKQ5l3GpBxx568mOTOiVpk
	tdngAGcXhfipKgYhj7Zr22vEcRqqtgOXRyIoGfOZROjWBGd1JftavkNUCpLTcdzc3qnchb2brui
	XCvRS0DgnYOsKtbFn2/hwsav3xUHOFkc1SVWPwuh3YRPDfM1FBfNQNUKfb1TAJ9ybMy+U3k=
X-Received: by 2002:a17:90b:448e:b0:3b3:ff70:4d0d with SMTP id 98e67ed59e1d1-3b94607f544mr228094a91.14.1797356321700;
        Tue, 15 Dec 2026 09:38:41 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934ba5881sm5285140a91.10.2026.12.15.09.38.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 09:38:41 -0800 (PST)
Date: Tue, 15 Dec 2026 09:38:39 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: netdev@vger.kernel.org
Cc: dsahern@kernel.org, "Claude Opus 5 (1M context)" <noreply@anthropic.com>
Subject: Re: [PATCH 01/16] rtacct: use the common generic_proc_open
Message-ID: <20261215093839.70f63867@phoenix.local>
In-Reply-To: <20261215173549.460239-1-stephen@networkplumber.org>
References: <20261215173549.460239-1-stephen@networkplumber.org>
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

On Tue, 15 Dec 2026 09:35:49 -0800
Stephen Hemminger <stephen@networkplumber.org> wrote:

> rtacct carried its own copy of generic_proc_open() that differed from
> the one in lib/utils.c only in returning a file descriptor instead of
> a FILE *. The path resolution was duplicated, and the local copy
> shadowed the prototype in utils.h, so the header could not be
> included at all.
> 
> Drop the private copy and use the common function. Its single caller
> read a fixed size table, which fread() does directly, so the raw
> descriptor was not needed. nread() is kept for the socket read that
> still uses it.
> 
> Output is unchanged for a readable table. A short read used to exit
> with an error from nread(); it now leaves the table zeroed, which is
> what a missing file already did.
> 
> Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
> Co-Authored-By: Claude Opus 5 (1M context) <noreply@anthropic.com>
> ---

For iproute2-next. not sure why subject prefix got lost
