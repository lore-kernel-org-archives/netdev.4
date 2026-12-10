Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796922065;
	b=gKaYX+GEXLVBrcT0hCs8Qnn8f3r91PtlTkwcY+9cdu4U0BPF9SpbD2rbQtpbqVrjC0It
	 f++WvfeTkb0UtsPPWH8Jx+7JV699gI99jGILQBoKzvbgzPm/GqjCK7t6NmlhzQ6ZGUQk9
	 K6zcSfHny/6zp3psH3pe4ausDb1foosCVRUHqdrHwAcDvHeD4gFA4fevxq1H5qB0/hHnr
	 3Wgz64sZAStH48/n8sYR5TP1uv6dzytaCr0HHBS1SkrX6YYO3jHaD1xLBJgslXWs9EPfc
	 X2s16zHT14gNgpOh7rf6ccHTUWmMH5Y+Hs8aeWNWugndE5lKY2Bm8Q2CqMqZ7Irc0/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796922065;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=3a2SnGHUWhVEvVzxy8kz/RKXoVVTI9DYypbBjL3QRRg=;
	b=nNhUkDIgaQ75TuwGxqutnZRcv2HfoOuEy2MZ6qKTDhiqq+56vM43wk+CMBznhNYP36Ep
	 K4PZn5bnKVdBfGP/EwpHJ9+yAk6fdOTAuOLz3dL5fbG8DPe6Dv1rRo6rA2lByoaqh6dXh
	 dNQvApZRcLl4eA/qVOZSpoqfthL8ILZyC0s1Vk+m6xqWnc0OvzS7Nu0P3cCBUK0cTt2xI
	 XGOGg33qS4QV/eqKwuxC7M64UN7ChaMrCciKJ80/l9leUhZRGxwyamiRF105Nr5a2FgpA
	 pTTLsJ7HL1MSM8C8sx2WfZLqgEMlPP8NKSzltwAalODyz3SFyMJobxA6n3ZFITNAeMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudflare.com;
	spf=pass smtp.mailfrom=cloudflare.com;
	dkim=pass header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=QezoPeEn;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B5B5606A680
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 17:01:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B5B5606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=QezoPeEn
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so264285e9.2
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 09:01:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudflare.com; s=google09082023; t=1796922064; x=1797526864; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3a2SnGHUWhVEvVzxy8kz/RKXoVVTI9DYypbBjL3QRRg=;
        b=QezoPeEnawx8QQjmpIy9wsreOQr7nvAYlQqSbemO8tUtruh1H6kAwJoGqRrMD/OXkH
         0v5rWP6OqmWWExQ2UpVxOisV81efHAbBLdxS1cDFJpOsB/FrB4xZKVrPGK+5a/qHyX4B
         XB1LJ84/ai3MIQljBntMtjhvre//D1Oy3lcBpPhxqdrBpRM5ClnzGa46xPcdY9jF/pf5
         Wxr59IqdKHvX3poaQoTsV8TuMBOLszSpOJGl9P2Cn6uVmJylC/ZZTmbGK2aQFkF6kzei
         pGTTp21gNYyBQL8MiuMdcdFpu2UXlGCYUg+HiWSQehNhOdCh+wJ4GfJeDwPIMJ/GwNUX
         abPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796922064; x=1797526864;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3a2SnGHUWhVEvVzxy8kz/RKXoVVTI9DYypbBjL3QRRg=;
        b=xFZukiyljqXjJnAIEbtQ3d8tl4JRBs/gd5fmWv8vyCQRkGFqJyGIoEnjMVC0/4eJa+
         BiqcK0uvjqepTb8IcZs3ObU1dFcaAMmdKloXfGjr2KqrJfNZBWmcNKP+OaPN8SMkuc3W
         1bpaP8ulQR0BdxStg7cQaSWSYa3mDwSo0255b7frtazEWJFnzXFh539DAm4zy9BTNYId
         1otGQzpbckvv6ms4NMBIWrjkP6UUJF2Zn9NNbGg7XWNTzCbI0/weJaMFcfkLlXxCKLlq
         yGzOt85muu2XX1b+UAGDW28ozMIkKDsstCWu2uuCTB/0Fq5bbQZygaByJ4wJkj3XQWY4
         0ZjA==
X-Forwarded-Encrypted: i=1; AL+hErG71o8RdNwPL0VkBFXKK5ucY+7m2GkQlgxrRfm6xzzjuQF0spmsyeLGwwLmg5F8D8Il86nLuvw=@vger.kernel.org
X-Gm-Message-State: APuU4Z8X0+HWuEHik0n9Tcq42hao8rZNxh9q/SBX0xPMBd9ZaTbtHJjL
	H5teqowETcIR7lakhw1Hxt9lKqLk4VI9OoxzBZrbz8f2e3oHUQ8aZ6fhTdyTFDzEvyQ=
X-Gm-Gg: AZFdTZcykaHxGUpZTxLpu3sNwmyiTzyOp4xoxn8zpcZJ86X/Dvff6fSkYCp389lFnFn
	JQUnlPlht29myQsDa9OoWqGMTPuBO98uFpP/wRx6qvhpOvhDRPMQy+gKCLq8k5iYWKjQwzv2O5N
	CANFA+lu6zCrmWWIA971mjhHB+QhAhR84xnL+lIu1KhOULk/tMHPBYTvnNZHMY7mF22vMsximIa
	31geSRWKoWuab4AojtUv2NgpRy/V5e/2ufnfU9mIchdJFV6VckSJzgYrLURHYubCwe8HYdPKUKt
	IV0wy+9wvMUANGPm4Yb+e3IrHb6Z+r931vswGQrNAUvTFUNXQ6fQlwtCZVWrMke5Ii1TXtg2ebC
	TA74yneTsHhEZh3I0jW6TVw8lGe5m1kJlQa6RBwsTV49MbQqbKwfxfa8WwAy/8whdO2pl45pBmq
	lOLOqBDPb4iRjBKaKIbiA7kED5LAP19FKh6jVQz0nhLH3pHR+w0gKM0UK7SrA1SYqJyPCDGQbVX
	hVgWKYzjVagQsXwQOcyRmADR8vK9tuz8W+V7a7437hu0ReByng8QrxMXY9ZblFymZTTQzsHAsBO
	3+dJs/CnyioWYQ6lre0HeehHf+WHnsaCy1gWQjFdBO6G1B0=
X-Received: by 2002:a05:600c:1da2:b0:4bc:2433:5213 with SMTP id 5b1f17b1804b1-4bc277f0b4dmr575665e9.0.1796922063710;
        Thu, 10 Dec 2026 09:01:03 -0800 (PST)
Received: from L9JK9NPFH9 ([2a09:bac6:37ad:26c8::3dd:4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e031b150adsm13827405f8f.21.2026.12.10.09.01.02
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 09:01:03 -0800 (PST)
From: Tianyi Gao <tianyi@cloudflare.com>
To: Naman Gulati <namangulati@google.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzbot+7e247f00fa813c05826b@syzkaller.appspotmail.com,
	kernel-team@cloudflare.com,
	tianyi.gao@linux.dev
Subject: Re: [PATCH net] veth: check NETIF_F_GRO in dev->features instead of wanted_features
Date: Thu, 10 Dec 2026 17:00:59 +0000
Message-ID: <20261210170059.7170-1-tianyi@cloudflare.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261210164812.3232-1-tianyi@cloudflare.com>
References: <20261210010619.2951903-1-namangulati@google.com> <20261210164812.3232-1-tianyi@cloudflare.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit

On Thu, Dec 10, 2026 at 04:48:12PM +0000, Tianyi Gao wrote:
> This does not apply to stable trees before v6.9. They lack d7db7775ea2e
> ("net: veth: do not manipulate GRO when using XDP") and need a different
> fix.

Sorry, this is wrong. d7db7775ea2e is in 6.6.y, 6.1.y and 5.15.y as
8c1901e75ccc, d343a618bc3c and f85c87a80328. This patch applies cleanly
to 6.6.y. On 6.1.y and 5.15.y it conflicts only in the xdp_features
code from v6.3, and dropping those changes is enough.
