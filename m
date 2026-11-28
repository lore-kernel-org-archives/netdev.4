Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795865821;
	b=1Tb6M4WV8mwcvyPjoFfQVFlAWCUS+jaF0fZzkCAZyuL4TkSQa7GqhUFD0M6397MXfsUG
	 2KXQk7+22zvisZOxWtgMLKuOtUw46dShnvyPFrLVHCM+ItJQxXvhmpCbm0lGcmPCtCopn
	 YzCewH7eMCftLfBkYnXjqvHQRzgxJVa+AqHVlFhkR3QXhVOjUVorIW8TXc3iD6OqQQhfY
	 lzk6X5ud4RFrW/pps+Mkdr85jOQy2pQbeIjkNPLrFhUi2mELrxLEd1QpEWxfAbZFh//XN
	 0YmkP0Q9hulQdhPQCxO1636xiBhZKVC7w23Bshqplsag5Z8e9dPfY/4f9AQboYkz6rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795865821;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qXOfPubqSoWHD+2jyzNu4qv47adfo/O9zoKHSdZkEsA=;
	b=lThR5mus7k8CJ2NsP5wjjS3wDoahhNGFDk0wgUN5zLviH0izi3zGDnZ1XU+aBVQ7Ej9r
	 Shf19PG7kWyYkXBoBi/mFVIuObefPEy+Xc94TtBs5fLhakVQMoZl2e+GDEojBLgTE0LuS
	 aHB/U/kjyKLKcpevmjVDOYk1dVS3uziXsRLmHv+KIAO2kSSE/6dUj424E7srlRYT0teJ7
	 I7KFfuA/1EyTAbiYwpMCFRv4025FqMbzJvXWEz0Uvg5niMw8C/lnLjB+a2GIaBsMvu66N
	 CjrKQArfAoeeDYm9Owq+YUXUgKKEGg884QJBvatKH6PUAI4UxAhw85rf0VNCXNEVwgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b="t53RZ/Ys";
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3C2F606A31F
	for <netdev@vger.kernel.org>; Sat, 28 Nov 2026 11:37:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3C2F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=t53RZ/Ys
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c5126505cb3so1169279666b.0
        for <netdev@vger.kernel.org>; Sat, 28 Nov 2026 03:37:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795865819; x=1796470619; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qXOfPubqSoWHD+2jyzNu4qv47adfo/O9zoKHSdZkEsA=;
        b=t53RZ/YsZqz1VdDuY4M8EIIWbmL/wjjrTg5HB4B7nI2YfCrx/CXbJYtLOSjynaTa4B
         sfbhQoTMPO/OT9Ef4YCF/+AK0Aa7LmVUxG5esF1SabnKOs0KCZrXpYK6TrLzn+kGZIXo
         yY9LNWqdPfCsj2u4RteGjvoyGjyc+XcDZS5TUMnAhnPigE2DBguPaLcWkIybNK8qli0i
         hCDgwVvRRen5FsaB/UUY19Kuc5YLfIBtZ3iIeovz8Qz/xVH1ZB8E/ZVamb/4/Mr/EJjB
         iKCLBGJpG1R8PMUTwk1CqFKBmipeoeUBGhTqd9SkN3nVeFo/kUiCSP5asIw2CC1w84I4
         VpFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795865819; x=1796470619;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qXOfPubqSoWHD+2jyzNu4qv47adfo/O9zoKHSdZkEsA=;
        b=HB8F9d32rKbgd/QaUiuRmUXyOh4MX2C+lMMPM2lk6h7MAqaWjhGJM9AFz2LnVyxztQ
         SWoRvTrpsADXB6uX6qAkLiZoBHEOF5nfb6gQkbQO0QZVuJe5yMAAN+rs8RpFhVeLJCpq
         WgIL1Cv3lhbemNtNCa8acYXa1BDSOUc2HkhZWlYOED8pTbS3jKC5zBD6U7zxbU6hNN0w
         CAU5hF8GCU5dugCfOu8XkuXBsbrDPrIbTvg8a6RNO6wJ5wHLg8Zt71UQgGty8oxOa63S
         raylsL5Zx+SO5sqX4nC+AKqucAFwDssOllFJAWhxJ80TYmnZY8jOOqbsMY30JoNz+wcg
         Jydg==
X-Forwarded-Encrypted: i=1; AL+hErE0fFVkevjdB4LpYVGs93Z6tKaFWi6cJhOU0MSB2V6J0StWdPHRrVhpG4CN+IPTK+LThX5BuJk=@vger.kernel.org
X-Gm-Message-State: APuU4Z8vDmKuA07JG2nO4BA7FPdXtfE4wtflrOn1JteALHwiFdsv85u/
	TXUQCKFTB/4HpRbcEstw+h69AB29I+/ysGWRCYgXWX3a+06/WDRknS83KwCEyiPfQA==
X-Gm-Gg: AZFdTZeAtutvFYGvsbYOxJibzizUoOTW2Ca4uw+Q7cHdYQLB3XnMhxakbL03sVRWT/o
	tqBhBInc8h93e1iuP+VHwaoyJ5T+N6IG/nA/C54AzzY6mv+uyoeZqoBxfzZ553TFCRD3VL4uZ9H
	ApK4NZj8sk+UOs/iWC+tHdv+put715w30JoLU5RsbYPXLFZhgcSq9C6bAyLnlmNOFVRyHNx1EzZ
	MlmKrA+TL/yIxgxZrNCCShQUIUOcVuHCs9rPVCu84CMd3AANzDjLkkxwIETWwor5YW/P3dqCQwL
	dHvLmZnK8mzMyV9T13VyWgNg6byu2ZkTLXfhJHBOdiAwmcgteqONP5RAdpsjIdlB9cbrUbFneaX
	HGH1G9zhfYxrDRq8wZS2FJLMDERn+QzP3cAt1Di3lPvVZx1oiHbmCgKYsz50uVMm9nTmejPoqZ9
	joZ7fDEWkHmp3Zh1U5WzKKhbtTHNv/RTa+8BB42iuLFQjTh4Bte78IATAip8b8XLXTHn6/Nvo4p
	ITyIDRNd9LZdk7hfrYK1UJD05hQSNL0gC9fPtT4yA0p9QyeIrEaiO67xf1Dw/5HegaYIvRHk6tx
	sX9WFNBouAPv9Lk+9iugjqFwMglSZKacaw13qCK+OPy8uTRcmzRU+gYUyJGlnJBG23xe3Gxsf9s
	YCDBKltuXnkc1GWynrLc6COGkN5g2SkxkacAOCMVTFhjGYQKECbFPTcDNzW7uLu7l+x9p0dKNAO
	XefxFh+WspgSi5lB8CorhSrXVINn8neLsNnzox3nIagkFnFNTBkkAVTdXAuDx3RatWQp4V+kNaK
	CeDsSfMdvPJBSRpRjbbvWpUoSAZFyTdlavj3e3WyBSkeDcwKfz4VV8Qhr758URhEUzOoEc3ECSm
	DhOEk3MoSyedaLmLeyTZqEFxcIu5aYNSD0oLHxshHj/rBppPIy+u4ppGdMA1B6gouReRhC3hHtA
	y
X-Received: by 2002:a17:907:c612:20b0:c51:2583:78b9 with SMTP id a640c23a62f3a-c513ab477e2mr1631296366b.34.1795865818556;
        Sat, 28 Nov 2026 03:36:58 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p200300f2470120008502fb937d9e134d.dip0.t-ipconnect.de. [2003:f2:4701:2000:8502:fb93:7d9e:134d])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513aea31e4sm972211866b.39.2026.11.28.03.36.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 03:36:58 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: razor@blackwall.org
Cc: idosch@nvidia.com,
	netdev@vger.kernel.org,
	bridge@lists.linux.dev,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	olteanv@gmail.com,
	vladimir.oltean@nxp.com,
	jbrandeb@kernel.org
Subject: Re: [PATCH net-next v2 0/2] net: bridge: switchdev state of fdb entries made dynamic or roamed
Date: Sat, 28 Nov 2026 12:37:01 +0100
Message-ID: <20261128113701.20291-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <9a0568ae-2f9d-4a25-9d34-65d1e74dc4fd@blackwall.org>
References: <20261122192118.1204290-1-julius@bairaktaris.de> <9a0568ae-2f9d-4a25-9d34-65d1e74dc4fd@blackwall.org>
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

On 24/11/2026 11:21, Nikolay Aleksandrov wrote:
> I've been thinking about this and I don't think it really improves the current
> situation. The problem is that it introduces new race conditions with the bits.
> It fixes one problem and introduces new ones that might be worse.

Agreed. A "replace ... master dynamic" while DSA's ADD work for the
entry is still queued clears the flag first, then dsa_fdb_offload_notify()
sets it again, and the entry is no longer reported, so nothing clears it.
Please drop the series.

Julius
