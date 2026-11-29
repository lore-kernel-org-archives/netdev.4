Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795982298;
	b=I372HObNbvOPGV/VqdiW/oZSghg6Cq+zD8jThmpfx0UofQZN6NMQQI4GszlnrZbt4Nbr
	 knDoVOSuqT0k+2P+jWw1HCDMe9Jedv8GZCK0rdY1YGo3XiqFbKT9p/asfargYc4le48aK
	 q9pt1xSCUxuMfgxQ+1yIIH9p/UqY0Ye0RQaKHU4jvY4yyLow3TP14wBdr34SZERRAh2Ym
	 ygHPJtGDptFtda+N0p8mwMfaOpMPyPKgxyFBSV+jZkQiU7IddYuRjjVXGzlrEVtLvzxka
	 rfcYIJHYFwfow6B7IfuHLtBSdrsA4bc0C2zBt9v2WRHnNoNZoWFR8f+0XmVjX9kaITA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795982298;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=v3wswv2dLvuGmVJ0Zq/HLD40AdcZlI6QQFaKWTPZx34=;
	b=wvxkG1PfeQ27bcYDQtZ8IdBFnqy355dWhrb8u3wdOv9ZhE5dKo3on5RswgMDvj9OfKUX
	 70lIpPdwksxNuxT3GWj9mKrVhLUeFbsU2O1QSZUBS497cgFuTnqa6ZKgzi/vCYkXwgvpR
	 5LuMkdFZT7ZoYCXlpcp2JHTziCmx07rVuweDL+5fYggT8zjO7tQ2TIcq08GeQnx2Yfj7t
	 A839paJMhpWRBh8vliEtabk6LNGppIPCkPKblYY5Dvluis+D5UhTb+D5149T0CKOSTjhI
	 YQqEbRkBYbXAwSzHPRZ/xZ1AoTXFuZp8u8Zut3tIXtsv7OwK9icy/ApnN4hZq7GTxPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=andrii.net;
	spf=pass smtp.mailfrom=andrii.net;
	dkim=pass header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=ahOzTcJp;
	arc=none smtp.remote-ip=209.85.216.100
Received: from mail-pj1-f100.google.com (mail-pj1-f100.google.com [209.85.216.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C488A606A31C
	for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 19:58:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C488A606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=andrii.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=andrii.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=ahOzTcJp
Received: by mail-pj1-f100.google.com with SMTP id 98e67ed59e1d1-3ac78f4c10bso4283094a91.1
        for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 11:58:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=andrii.net; s=gmail-2025; t=1795982297; x=1796587097; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v3wswv2dLvuGmVJ0Zq/HLD40AdcZlI6QQFaKWTPZx34=;
        b=ahOzTcJpuYOaKRlaUqJqJJdQZlUk+uNcGMQaWTulHdx8xk+RReH0RzKxyxA6jvuye+
         yyu3F5TBKkFd8RrseBHim2EjxZnZLIFnpTuUUEVByKLl4DpFUA+MiV8y68yQX1pQ6CBb
         j+2jnvx8dzc5f8Wvoj8qtOm9pvOrjwreOwq3CKXujuo3AWoO/UM0wBeG/s75yuNWOyaV
         R4fwdkVnBkiYHc8xwNGw4fGIHbyjs4VLUH0OrrVpzvFQljfX3f9YBFXKwX147oJycRZV
         Xr9Jysd41sRNcZYzefUrrvMuQI6+6a6Kqb/N1g8zTolwFAzIRfu1bbvcEX2JuX6mE9zB
         kIYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795982297; x=1796587097;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=v3wswv2dLvuGmVJ0Zq/HLD40AdcZlI6QQFaKWTPZx34=;
        b=LF7mbFHrRErBCZfzqRoxGrekjV3YmoPRPl0bHXa4OeCGy9lXiJyw6no9jHhv07R2Ds
         7NPvXwOavUb1TUGUyZbC5/Bm4WWXNxb5roMUDEwDpKSrjbIgMCcq6wd92ERA/kON2rcC
         4bDGtwWgNgBkhL6DJ3u4XVKZIAQbPtychSVadkbMaR+KT9nU8dPR4l98Imq5OF8zmXnP
         GU7yMV2LeZIB56AdDOL9g8bbAVXFghjfe8eOPszWSIwPbzCQh3wbmMjzykVyXYhi064h
         IyHvXsGfo+i4kjN6HamqC5LfVC6o0XG0hQmpG1qI4UhDpX86+0NbKetpThMiYEt/M4BD
         2S2Q==
X-Forwarded-Encrypted: i=1; AL+hErEih1SsmvYIKyszyC9Cl+eU2AI2lbGEaWVW5j8nEDdpf5bht8mZFX19QpFOGCD6ixOCiVaPZ4s=@vger.kernel.org
X-Gm-Message-State: APuU4Z/4cayyCyLZdA5QI0H+M4zBFpHDgrhBCKE7D9SZVBTLI3L54r9T
	722yPGT4hpdKPHtkrC3yInLmu9t7WcYh/eEaxSjf2vj79znSc73oqI6xIxm7ns8Ggv/JW9O4h8b
	386NZNXWMwt0QUl7Re/N0AnMqgW6lMCJalW4H0k+/+I8IqyPPmNAD
X-Gm-Gg: AZFdTZd+bzKIdUwtfJRx5TARea5P+SV/V8BU1bVbj6zBwPb8aYfqBxPn0fKF8r2zioX
	6A6ZjdCfDCngPnruRcD12pIC0l6cL3JiXT4yPQEGDqwvA5fVvI8ChilOgFGWALREk/UIuMhcP1/
	61qeiEQrWqS7iQb78bkGuiS0aIMRbb22cLLMgRwSNijLEjJq7SmoUWLn4+e9G/4hZC9yqQc3XPM
	eMuSceORd2ibiNlS7MGSI79gmyfe/Ac8xaxGPgqRzwnPYov68mndkC8+9533Xi+lKQjSkbMiHxN
	ZhWI8dr30cOtm/6i2j8EzYur6pmRuQPLyO948Bak4OEPjcagH/uYEaQiRXyQqoG1ZEOzy4kJygg
	SveEbnD+PM5LIsI6p8sSvszwbSCw=
X-Received: by 2002:a17:90b:268c:b0:3b5:32db:11c with SMTP id 98e67ed59e1d1-3b532db0430mr10421626a91.12.1795982297108;
        Sun, 29 Nov 2026 11:58:17 -0800 (PST)
Received: from andrii.ai (mac.hestia.andrii.net. [2602:f337:ed:4865:7374:6961:204d:6163])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b41ab582a3sm20654853a91.0.2026.11.29.11.58.16
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 11:58:17 -0800 (PST)
X-Relaying-Domain: andrii.net
From: Andrii Tereshchenko <opensource@andrii.net>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>
Cc: Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Christian Hopps <chopps@labn.net>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH ipsec] xfrm: iptfs: give a runt-started inner packet a MAC header
Date: Sun, 29 Nov 2026 12:58:14 -0700
Message-ID: <4de11468-7743-409e-83a6-d7c839df56d7@mid.andrii.net>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <e7d0ab12-61be-4ba7-9a2d-4a71ca73dc4e@mid.andrii.net>
References: <e7d0ab12-61be-4ba7-9a2d-4a71ca73dc4e@mid.andrii.net>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Both AI reviews [1][2] raise the same issue with this patch, which
another of my patches fixes, plus two older issues outside it. Neither
review was mailed to the list, so I am answering here.

Sashiko (netdev AI review) wrote:
> Can this write past the end of the newskb buffer when skb->mac_len is
> larger than the headroom of newskb?
>
> newskb comes from iptfs_alloc_skb(skb, ipremain, false). That call reserves
> a fixed amount of headroom and ignores tpl->mac_len:
[...]
> The note below the --- line says "this copy relies on C1 ... for long MAC
> headers". That patch is not in this tree. git am also drops the note, and
> the Cc: stable tag lists no prerequisite.
>
> Would it be safer to check skb->mac_len against skb_headroom(newskb), or to
> call skb_cow_head(), before the copy? Another option is to send this with
> C1 as one ordered series.
>
> __input_process_payload() already has the same unchecked pattern:
[...]
> So a fix would need to cover both places.

Sashiko (sashiko.dev) raised the same point.

Yes. "xfrm: iptfs: reserve room for the outer MAC header in new inner
skbs" [3] fixes it in iptfs_alloc_skb(), which both places allocate
from: it reserves at least tpl->mac_len, rounded up to a cache line.
Without it, this patch adds a second place with the overflow that
__input_process_payload() already has, so it has to be applied after
[3], and stable needs both, in that order.

Steffen, could you take [3] first? If you would rather have them as one
series, I will resend both as a v2, with the order spelled out for
stable.

Sashiko (sashiko.dev) wrote:
> Also, if skb->mac_len is non-zero but smaller than ETH_HLEN, writing
> eth_hdr(newskb)->h_proto writes past the end of the skb->mac_len-byte MAC
> header into the IP header at newskb->data.

That is true of every h_proto store on the xfrm receive path: the
reuse branch of __input_process_payload() and
xfrm4_remove_tunnel_encap() and xfrm6_remove_tunnel_encap() guard with
"if (skb->mac_len)" too. This patch follows them. I don't know of a
device that hands ESP up with a MAC header shorter than ETH_HLEN, so I
have left it as is.

Sashiko (netdev AI review) wrote:
> This issue was not introduced by this patch. The new comment names
> __input_process_payload() as its model, but the allocate path in that
> function does not have this mac_len guard:
[...]
> Should that store also be guarded with if (first_skb->mac_len)?

Sashiko (sashiko.dev) raised the same point.

Yes. Over IPIP, point-to-point GRE, ip6ip6 and ip6gre, only one inner
packet per outer packet survives it. I have a fix ready that adds that
guard, and will post it separately, with other IP-TFS receive fixes.

Sashiko (sashiko.dev) wrote:
> This problem wasn't introduced by this patch, but earlier in
> iptfs_reassem_cont() the blkoff == 0 handling triggers [...] an
> out-of-bounds read when skb is completely non-linear:
[...]
> Direct dereference of *skb->data neither checks that linear data is present
> nor reads from the sequential state st at offset data, so it reads past the
> empty linear buffer on a fully non-linear skb and otherwise inspects the
> outer IP-TFS header subtype byte instead of the inner padding byte.

Yes, that check reads the IP-TFS header instead of the data block. The
fix, which reads the first octet of the data block with
skb_copy_bits(), is in the same receive series.

[1] https://netdev-ai.bots.linux.dev/sashiko/#/patchset/e7d0ab12-61be-4ba7-9a2d-4a71ca73dc4e%40mid.andrii.net
[2] https://sashiko.dev/#/patchset/e7d0ab12-61be-4ba7-9a2d-4a71ca73dc4e%40mid.andrii.net
[3] https://lore.kernel.org/all/a502a95c-de83-4f8d-986e-80f804ebe76c@mid.andrii.net/

Andrii Tereshchenko
