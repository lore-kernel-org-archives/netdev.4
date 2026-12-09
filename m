Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796825121;
	b=L8NY894B6AwY6bBhONb9nTkuCC3+jb6fe/Gv/CS5YUk1JrBW7yZVlkfyDg2s/iyEFCB+
	 2G5esFAOmbhP26/y8MFStSzgTYXz3HHOkqTskQbvZc3jWyJ0w6KTFBWMN3/Ko7U0nKVvE
	 Vlor8sa6SWcK77LWaOX5CQtfPUdxw3xPBPs4Xu1SSzvp8YRx9GWsTKNHGqzJJwfIhDruB
	 LmHdxp7Xx0r119MwXYo/dkX3DdALjxYyDWECD5AeAGEsX0+qZXtJshxTVOaQPsATgEJjU
	 EqSp2PKXFJSSt8M8lD3e7EqWka+fIpeXAtniQng+12txz78TJJEz+GtNi8MwJYNhSoA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796825121;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=0YXnO9ZZuCvDnzQj/yStv//Afx7KGQBYbDXSU58X9xw=;
	b=eD/raONoy4ofUBlia+sM6jfUdF4+s4AXC5n/jGeU84a+Y5q1ZC8cqmHPSOhPfEuT2rsb
	 0NHOeryVaeefHyL8lwX/BdFmSqJsA/unw/Sav7zmRL0hy9b7QGdGDWZMB4hJyh6pHMBTi
	 fWUlvxRACUKl3Imnbtywm+AHtfy8tOClL8TOtcqCsQAPLjAFdKU0hf/XBaT+JPwHuEJop
	 JTayD59GzZBPmHEDlMNHkeNhyg8PqCPYBUb+/SKQC4wxIpvTS+2w3AhBys5I5nUDaACyc
	 Wm74q/SB7wdxMGG1hlJysgzcg4nNnLU7zXNv2/ceaQbVtRZD0e3OLWt+QBbqwrkN7GQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bj5pthLj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.45
Received: from mail-ot1-f45.google.com (mail-ot1-f45.google.com [209.85.210.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 597D2606A31D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 14:05:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 597D2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bj5pthLj
Received: by mail-ot1-f45.google.com with SMTP id 46e09a7af769-86288992de5so658737a34.1
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 06:05:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796825120; cv=none;
        d=google.com; s=arc-20260327;
        b=DPGI/xkToKWZuPaU47ASKxhL2kk6rCSvGhKKeCP2KaZkaPybEgnEm69Ontdec28ttu
         UeKZE7hy4t+XkMvKpn3Ayy4i0FbO5zMxrxkLMTTFtYjEKv6U6BEx3w8u8gUrKUOrUbCh
         n5vzWFqsd+KM8xwbNKXGbQs6a7ELC1AVNUdTXKAq4+uoVPSeBz+1XV5ee9h/2mu529w6
         X3pZp0DDVgLizejhSLzl/Awq8jYQvEwctmYbPlMDSHTJSK4m+EP5kPs6ArcfoVgga7GA
         76Pwl9jtSBfLFNBfb63uz2vwiCNsUr9DKcy0c1gq860CiIAUX5uW8uI9q4YHLNpoJ/C3
         iZ3A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=0YXnO9ZZuCvDnzQj/yStv//Afx7KGQBYbDXSU58X9xw=;
        fh=OM2DYvhS4rMKot+KO9llsQkHkrkhSpbuGZ/iERpF2e4=;
        b=kKNbjB7bPpvG4SRKAZaTvJGdGKRNVmIcgdiGHwLT4CWid3Tkc6Itns3w0264RPifs9
         bf2zXFX6i15vDDT9Hv3BnmcX5dzlb5uBSUEt9IhgEg/zcbj3sx7JjnFn+A+YMVeU5ziy
         3i9Y5UyEjnv99PTBBsRqOkkbGvfGu/y1HAakS+NsdkFmMS005KqVPzvad7ougoW8kRsu
         qBIAJfgjt/ukCpM+/fwwiC6wjW6IComQxzEMCFB7IMX6YIFWIN/QjdHsaFzZ1GZABPBz
         XPecf0scxOwPegG9PUSTNRCklNnBg8W8HxZGub+Jbtg4Ryxhl1kxtq9KRKEPepJrXwkw
         R4KQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796825120; x=1797429920; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0YXnO9ZZuCvDnzQj/yStv//Afx7KGQBYbDXSU58X9xw=;
        b=bj5pthLjKGhICQlcXMuHfWUYqHQ+UcXhNZLlIkB+9LXuScp/HnPF+ftDRA7z65c+Mz
         YrK/3zGTlxH90oASJwoYEtGuZO9NFD5rfjWarCvpr0aPzYW0dwBlhG1lEimBpMfC88K0
         5elYlJlmVhFxf7p2y3AVBGT84Ogr6ZMrZSFVg408iq0woQFr1MXknkYnMTuKgqxaTaZa
         kr4yexto07fEd5aF1iwusUonFXS/n4TBCZ1iYQaEh3G8x4c534P3l+WJmEgcRmIK0wG5
         Ijx7p+fvyW3yk3IXezSjL/0FrkFR/PTZYTazZnCdps11MRz/6KGK0dzWp6OFA4uqXY/i
         X7gA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796825120; x=1797429920;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0YXnO9ZZuCvDnzQj/yStv//Afx7KGQBYbDXSU58X9xw=;
        b=jvidc/A1hqNd8IVMgxTVEJieyeikCSv+pwp2H9/UKv2R2tZUIJDu652gKwNGCr1ANl
         JA1+8q6nxx6laC/lqvFCD8fiOOWOnXHOmq7lfYO7Bp3QMkWt7MjpFYj5Co62IClXfdS/
         iIzmh45mNa30ef3YA7Q3Rq0LSRkEpwnyP/XU6NQRknENrcjOHs12ROrHAXFQSlviXjv1
         xWOMvPUY9cHhDF4EYDnMseGsl27yNHIcHBOgdfiwJa5hgzORN8N4L5XRr3XwFmQSHpWW
         W0fPO9NxlO2voLdgLo04BJTg6egqtHEZKc3ptYXzpyYpYWqFp4Ins/B0eC9PxEXZoe5H
         CAOQ==
X-Gm-Message-State: APuU4Z9c+4nX+lPnXbJD93z+jDfPLBWZnM2zfQhzBHz/COZQoOJXEpC7
	OA6gTXsoV2cZKMej0Fh8UkVEd0ghiSIpT3n2LAIkSOiEt6aPQbY0x/CqHoqd8ndUEpnmOTXt8+2
	clyfP3sLqX58NPVmAMNpznqUIWTou3IQ=
X-Gm-Gg: AZFdTZehR/7B9fYHlyqdcnmwED1gzy0dJ6mrfs5vua0X2qBHTWQXCU6/wteYSBsEgUL
	Bw4K3XVryiCgkLUdxe794tnXFjhzlpqhSK7QUmWA7TM8rAxQN3dgVXQeO8E+URZqr0BC2TC84lr
	tdXtEMcYPnHPuaIzYmqSNHaKoi7pIOS6RYza7Stngv40bIu0S03dmUVdYuewmXo1XViI/CpJulh
	ytHEOVY4sn1Lir06jH+0g4ECnYhxXE6DXBl13hqicrtUnkrX4LVwmJSVtEet4RoClL6meMQ0MjG
	reSOcCxVLEihpVf8wNg5j6zNh5rKg7eezXuroTiJobPRL2Bbw8Ht+8q5ai6dZNb9O6MjSKbg49F
	vtvrfXTucOciKEOKNFQhwQtAHnsRg/srAlNxF
X-Received: by 2002:a05:6830:a14d:20b0:862:bb95:4148 with SMTP id
 46e09a7af769-8642a2ec07dmr2549383a34.33.1796825120209; Wed, 09 Dec 2026
 06:05:20 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208164929.73330-1-stephen@networkplumber.org>
In-Reply-To: <20261208164929.73330-1-stephen@networkplumber.org>
From: Eyal Birger <eyal.birger@gmail.com>
Date: Wed, 9 Dec 2026 06:04:26 -0800
X-Gm-Features: Aa3M54qR6KQun6qG_ZDs9N68Qj6H38WIOQ8AyceoWo69qf9Wno5KiDneKNevTp0
Message-ID: <CAHsH6Gvjnh=yBw3vizbL3x0CXpymJs7xBYOb8KPfiQ=SgjjpZg@mail.gmail.com>
Subject: Re: [PATCH net-next] net/sched: Retire ipt ematch
To: Stephen Hemminger <stephen@networkplumber.org>
Cc: netdev@vger.kernel.org, dsahern@kernel.org, 
	Jamal Hadi Salim <jhs@mojatatu.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 8:49=E2=80=AFAM Stephen Hemminger
<stephen@networkplumber.org> wrote:
>
> Found while cleaning up stale xtables support in iproute2: the ipt
> ematch has not worked in two years, and nothing in tdc exercises it.
>
> Since iptables v1.8.11, xtables_free_opts() frees xt_params->opts
> unconditionally. iproute2 points that at a static array, so tc aborts
> in free() before sending a single netlink message:
>
>   free(): invalid size
>
> The only reports since have come from scanners, not users. Commit
> 94cea342e891 ("net: sched: em_ipt: validate hook value from netlink")
> came from a security audit, reached by writing the netlink attributes
> directly rather than through tc. The last feature change was in 2019.
>
> Retire it rather than fix a frontend nobody has missed. The iproute2
> side is being removed in parallel.
>
> TCF_EM_IPT is kept in the uapi header and marked obsoleted, as was done
> for TCA_ACT_IPT in commit ba24ea129126 ("net/sched: Retire ipt action").

Thanks!

it was useful at the time but indeed better to remove than leave as
scanner food.

Acked-by: Eyal Birger <eyal.birger@gmail.com>
