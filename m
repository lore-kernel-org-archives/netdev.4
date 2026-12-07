Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796617976;
	b=AixIgu2bg9CdX0aEXjkVUkKDjDAG0W82sbTbB4cPK1UXiFMRteXx92tzhhkyM4e1xVfM
	 gfkqwwZC7FVuRJ1T4TOg3DsBr8i98RFP4hEkVO64WhQF0NLyMitgEWNZYg7rk/LSxyL8B
	 8CaoJZAbI1AJkVKCot+KkmHrzZ2ATT5TxVWAQmp9yldWVee637ixIC/6PDAqJ26bKoLp1
	 lVTJxVlmqFMej0fF7h6GM3R6iC71VSwAjLbm/gQZT0KCuZuX9649lueVA1jpmukt6AWj1
	 2ujtmyxbjJqmb2ffi34xupvBlWtPjcUM1ScfWwKCehNppg7qdAZRR+T5haAYuN9nmSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796617976;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=i/8ZHIm9FoETjkCww44pkFnEfaqG9uUF5x0ZzECRHGA=;
	b=Q9hObWyLWEqDJ08AterLNG0dw4wovrRtZ33jxmPVWy5+ODZO9DoeUP+/leXDvo36qYfE
	 AfyZ+6XgsYVKlln54OzL+j5Te+kq+rQVANMcqN3AJJbSN2esLE11w/Lp5m2Sy81qmjzx4
	 A6NIR/3GxBkMLNYtc/qOi+Ph0av2xvbOOYgvJgz8sQQ+hsZdmFJsr8ETq9Tzls8D25fuB
	 Gtjv4jtmyA7S6gq41JVfvFAg0KGweuY9yuMD+4AGYFY6rhGyGkhr87VfKLQWG3aEl1Gzg
	 KOuzfbA3dMoxErHfK1fMUbmVJfrZefU+WtEmtJl3b5Iw4F5y4QmTS2YiwOXpr72xl/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=andrii.net;
	spf=pass smtp.mailfrom=andrii.net;
	dkim=pass header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=cutsKcTV;
	arc=none smtp.remote-ip=209.85.216.100
Received: from mail-pj1-f100.google.com (mail-pj1-f100.google.com [209.85.216.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A545E606A321
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 04:32:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A545E606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=andrii.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=andrii.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=cutsKcTV
Received: by mail-pj1-f100.google.com with SMTP id 98e67ed59e1d1-3b564fe29cfso1604668a91.3
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 20:32:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=andrii.net; s=gmail-2025; t=1796617975; x=1797222775; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i/8ZHIm9FoETjkCww44pkFnEfaqG9uUF5x0ZzECRHGA=;
        b=cutsKcTV6PeaicDyOWejpLGTdjMp8tr2P6VE7Svhdxji95vHmrp06RtCdPIJ0B/ZSd
         e0dOY/W7LxdGZKsR27KqmMwePVV/DTeLFsSrRFR/kVh5/nj+rb7hRFPxhAOOuPFNxqUD
         8TJM5PfkE/d1ua2Q5DJyQXNprI82XGY15St8ZPNnHWFHww69Up8NUE08OMl64lRQ8tJ4
         wp/HStP/Q+NsdDQRJyWpZde+wprAcqZC8qWT392/IAYWsHles7f2u4okduxZK/VjUNVS
         ZZOnqRjzSPxencrktNichGKpG5hqHqXi5LVZcSP7ZauLcev+vwl6HKd5sbZvgp4RsMvR
         lggQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796617975; x=1797222775;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=i/8ZHIm9FoETjkCww44pkFnEfaqG9uUF5x0ZzECRHGA=;
        b=w6F96dQvZubQbUEx5DkQABWAISkWQSal7hyQWwgV54uPFzPwMt9WUlarMKh2Tg/bdh
         XU5T/4CZy2cE9uavWyDc3Wk6Otu16bKpgl9fFZ/7eBbuT63nCaL1VI/R6IllBnJDeF5S
         ZZN7t9uf/BeDXsPWme1jda2DV64O4CimFWU5YavEUpK4YMMTIkPcFynhnE9fUaseoa6a
         RRDuKrR8dOFom+4Of2oG8PgYjrbUphqfsAEqfeoZu8587384s71z0HwSY1k1UgS7Rcq9
         LKi6o93fD+gx4FuWDmaC42648mhzSWZKc2rEU6LPBYIA6P7Ma2nK90MqFMn6fHuQJSNu
         8LXA==
X-Forwarded-Encrypted: i=1; AL+hErEN1JTgfylPfCXZwFjFtFA/js8oQGkhF2KlSPLnXOW1j7qFBPYe4BNDzdbbh18BvNwul8SvGWA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEKTG0idNIiLq9sqIRtbGD3cmzCzL7Yxbvaibdegq5Qda5Yi3ay
	n7AvMj0bWYLRUnKnRTdwG4K/XXKodNgix/gROrK0ycAG3OrTAY+WAAEefxfDiL3T46XBpFW0S7a
	YIPKHIiYJiXvYK8KUgOEdbJDxS3b/z5K5P4LXheL5JL3pGpKvtuyf
X-Gm-Gg: AZFdTZeOzwznex2QU3A2MCI9xqoiePNLBGJHl8JecxYHEF7mnciiys6p0O5jyKpbXc+
	JbNpgpPYaqDQv4F31GNTmt7uf2Lw1QJmdOtrW5cot9AFRXQHXQA2BYBbB2rLfMDThR9kAV5lw0/
	59+erYoXe/sX1EIJE4pCGuxz5a2QXRldIlBAXmauCoNxjVjrd/QMV0Z4Jtn+zFNvYVNCrRGDj0s
	IGbm0Rc8Fu/X/MYPpIrVzBePDnw7X9FadAUKJGMRN10xy0wCq0BN//ZZwZAkYTdZxc38rufckuM
	KSJO4CARcTSwurBQFPOQu1kQylnKKS0IjdICofxhiLWMg76Ye9u3JT/MPSqK/Bx7Ysr6udo20bl
	zESNqORxo+I8txLhvAPRfUWLKxwA=
X-Received: by 2002:a17:90b:2804:b0:3b4:1877:8d35 with SMTP id 98e67ed59e1d1-3b5e063d909mr8929952a91.52.1796617974849;
        Sun, 06 Dec 2026 20:32:54 -0800 (PST)
Received: from andrii.ai (mac.hestia.andrii.net. [2602:f337:ed:4865:7374:6961:204d:6163])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b616ce05fdsm2484643a91.5.2026.12.06.20.32.54
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 20:32:54 -0800 (PST)
X-Relaying-Domain: andrii.net
From: Andrii Tereshchenko <opensource@andrii.net>
To: netdev-bot+sashiko@kernel.org
Cc: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Christian Hopps <chopps@labn.net>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH ipsec 1/3] xfrm: iptfs: don't let the inner MTU wrap around
Date: Sun,  6 Dec 2026 21:32:54 -0700
Message-ID: <6ba19831-fe37-40f2-adf5-15b071c58025@mid.andrii.net>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <179601434170.3146.9884657168587090352@kernel.org>
References: <10ceac4a-a93a-4ed9-9ea5-356c931664fe@mid.andrii.net> <179601434170.3146.9884657168587090352@kernel.org>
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

Sashiko (netdev AI review) wrote:
> Only iptfs_get_inner_mtu() raises the new 0 return value to 1.
> iptfs_get_cur_pmtu() is the other caller, and it passes the raw value
> through:
[...]
> Would this put an MTU of 0 in the ICMP FRAG_NEEDED and PKT_TOOBIG
> messages and in the socket error queue? For the same SA,
> xfrm_state_mtu() reports 1.
[...]
> The packets are dropped either way, so only the reported value differs.
> Should iptfs_get_cur_pmtu() or iptfs_is_too_big() use the same "?: 1"
> floor so both paths report the same MTU?

Yes. With dont-frag and an outer MTU that leaves no room for data,
iptfs_output_collect() hands the 0 to iptfs_is_too_big(), which reports
it, while the get_inner_mtu callback gives 1 for the same SA. In v2
iptfs_is_too_big() reports the same floor. iptfs_get_cur_pmtu() has to
keep returning 0: without dont-frag, iptfs_output_queued() drops only
on the 0.

> This isn't a bug, but the kernel-doc above iptfs_get_inner_mtu() still
> says:
>
>  * Return: Correct MTU taking in to account the encap overhead.
>
> The function now also returns 1 when the outer MTU can't carry any data.

Right, v2 will say so.

Andrii Tereshchenko
