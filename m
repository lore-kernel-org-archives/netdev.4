Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796741032;
	b=KWekosKykDJjB27BqYZt3BBQ+9Z+MLzv39DTH/8vyYBNe6B8Ip06JwW6F+KAGjStU8xt
	 OLkWTiYWCwVtDy4cvkXmKbOWFA43JcbvgBF2qJ3FsLMEF5KIo4qfSjjYdQRynEWWL3uFW
	 6UKWtqYHsm8MB1KViSGHwx21A4zD0CZFwnv5W7+ImyHbqvOzKe3xVvPvs5CDAueObMd4K
	 m3PryJNzR6xmNwGaYj4NjwUeeb1njopgN1W32171IdGNSbnWsUr20tFAxCA14q695dgdG
	 +daNJVi/tUg07Z9+pfrLRzSOrtmtbCyQ3rhnaHpRUFH/Nqz9LXY/7KuYP7M1kbQXPKg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796741032;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=oCanpbnX3m55CgatpMrnJbaJvg6SvvXzP3G6BPJ1Z2c=;
	b=X7Pn+NoJ6bvvroi3UOTw9DlC3ddt2obyoRNvQ5x1hUwCODxUz3qoNU290Mne500WDFYu
	 /qYczp7FBwTV/vI/DBTQvL01ZcS353nmS5WKGIWseiPvSH5TidZzUSWsBOioEPc5E//Xw
	 HbOOxVAhWdYcz2B/vl1S82bKm8E3y+vbW3ksahmA3nLCPaYeSljiwYCK/4zW1vwAt0lzV
	 mMtpi2S595RPeOXS1MVSrAmi5Z6XHu46r1PRZG7c48kDdQ1Bz47SoE5cSWzXc/bm47Wq8
	 XlOmOI07tJZdVzddiUuS0paKwDdIRfGdVUxwAUuHSkG0qAr2MGiWYNll9DtX2OGzChg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="tZrRr/3l";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.46
Received: from mail-ot1-f46.google.com (mail-ot1-f46.google.com [209.85.210.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29F00606A32F
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 14:43:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29F00606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tZrRr/3l
Received: by mail-ot1-f46.google.com with SMTP id 46e09a7af769-862b98b2e47so451566a34.2
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 06:43:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796741031; cv=none;
        d=google.com; s=arc-20260327;
        b=lqLtSY1cj4ZpWE2RFNdo1KCVffT6ZHduoHOBXaKyDY0SMV7MewyJwY0zRIovBaTwaj
         8ew+08V19c1sSkCg3gvMQZIk/ccmG6qwHKKHHxWu8vPWBYJ6xr+UDtrFJ9lW+Fp5PkpO
         2WCwybVc4b/xrrhRQ8MbsJ1YhA2Ubs/78KBg9jo4Eduo1xcD9ZwnoYO/2u9xgqoMLwgS
         XXyuMUT0vPxjT517D5jPIx7ycs9fXm0X3NOAsrPlUW4KM/lYnYL571QKoPq18iNDfE05
         xZEHxLpOqwVkopxvdQLfgY6jEj7TMs/5DzRqAPrKsfFBIA/Cxns+3QGCiyoobQJ+h9Az
         PdwQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=oCanpbnX3m55CgatpMrnJbaJvg6SvvXzP3G6BPJ1Z2c=;
        fh=0dO3QUzw5U1VohMowUxY1sLzJMcpknpze2qk2TAV3hE=;
        b=oEk+h/2MwEJZk8Kx3wEI0Qj6mkzJN4JgXzAK5TahLTiCfwyc6ErQEJ05oNcTGytMcY
         +FPCfTvwbJ42T6BouJQkgM18h8z11QQf7Am+cKrmDtQPHknOxtM85FJjKye1PrEWzGO2
         Wuqn/1/OIlhbKtgUpTiqvaa7oCySKKi6wOW8WzLjEARBjTR0cSvdaMHox273PXPflszX
         mqwQ3EOnfqN1AIutamnmurWgjp6WPNfY7Uw8h+2+eDRvPmfQVWBOFWcvwlfC0Fud58O5
         Em6MsuVyZc+LWOUukH7/asLf84rIv1rPZoSC4hZhhtbAsvtJ2EbCJ1y/qD+SWgSQji9a
         FKrA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796741031; x=1797345831; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oCanpbnX3m55CgatpMrnJbaJvg6SvvXzP3G6BPJ1Z2c=;
        b=tZrRr/3lRY2XrVGisdX6Ztjoomb+S4wUbq2qpQ9dL6AmaYtm7Ci0e9/CRh6UzKi6ve
         6NFf39/mDWkxzE4EkmNcsPdxn2JQsKqS/PTTPt06J71MJL42zrUY/KOr/FwFUKedum2q
         1q0ai1nz7j53rNkSYTNFcHk5pgFeY28fY9m2Hm32D05yQBrehujOYZCgSS/lCwR0oita
         6mTw3i/kEDYIua8A6/ysw7nRvLdBpH8sArXlqjXn5MfyUgpN34jqBCTCEqrNNPRXqVSG
         h0brHILiCGA+og7lFTXth/IMcPdpMJYRTod7Xb5H3f7akLjigsNPi5660ePHAJ7YHaWR
         oi4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796741031; x=1797345831;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oCanpbnX3m55CgatpMrnJbaJvg6SvvXzP3G6BPJ1Z2c=;
        b=Th9adJrg+8Oz9GdeOm4ov9aSvAYTOqGQc6Lgc/ICgJVXTKL9Pa/cUZKXuzCrQmmQwK
         VHYXrUP29mV0ORWSiGtf169pbGEzsWosHUGWqjL3KzEb//kV06fK9KmgnxDnuGgPeCXf
         M2sfcrH5++TF804yfo1/vbsioo0nyZapTUDRpt4cl7KFc1LDQjky2xHy3B84PErXIOAl
         fWUWM0MY6gQwSB8q1TGrnonjeblVdUL9lG16Q8TB9UQAN0YUimHGpXvL/8Tynr95zyg2
         qSVFlH06Yy2ttrnyDEy2mANgwNLNyhW4CuoCWFWKgtQ7QUE4mXFXbwyES4tbZukK/tlp
         cbCA==
X-Forwarded-Encrypted: i=1; AL+hErHqj5zrBr/b6tGJ/k6qhi080vL5aY4bnFwpea1dV7DuE7NSxgEMCgyDIC9KBmN/UV0gQSrpJ4c=@vger.kernel.org
X-Gm-Message-State: APuU4Z9ec7FdYlP++MtSEApLjGMQX1opFnDY38gjzo8OYzCi30QirxKj
	Yt4xMQj0YoIlk6pwnbDq+8havGZzouC5rlGpY9EUd313nEvNwfp0Mdq5EEmofndVbXRnj/a8MaA
	9W3GaPttvgZtmgTPC+Wg3+UFaynR6vhuN3K+t
X-Gm-Gg: AZFdTZfTBQxXVF5dTv/0T6D5eljcTBVYwe0n2hSF+fx3GQLaQ22r3OhPtB5VM2o9jPO
	i+thA5cGcdB8h7xQxo12hzECYfbBwaX+2xVg+M6dpkNMt5CmCTULTA/WSao3Wmty5J7bENJNlpQ
	388VDnTc7vQ+86WBYTa5uUKXoJczK7n+1VIVJnv0Be1nWhA8QlKXONDQH0Vs2fMmicjw3eIgxsE
	E6GRfJeqhJW46WT6bxvFhfKUTTRz5PlHnV+uOVPFXbmkgMd6y55uunGUaLWFwbsfTBKvfDlxX5i
	eBEEUgOK4qvecP059q7FlGEzzjDIXBLF9fNwB3tlU94tOOIx4sWsuqwJLNfWklAlgnoShGhKww5
	A10hwN490SoyoQXtewQ3eJxKCSwZ1YXzky1Mr
X-Received: by 2002:a05:6830:4c0c:b0:862:f05c:2fd with SMTP id
 46e09a7af769-863f891bad9mr12650284a34.3.1796741031085; Tue, 08 Dec 2026
 06:43:51 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208-doublefree-v3-1-fff4c061f74f@gmail.com> <179673647489.3307.14211419385270325265@kernel.org>
In-Reply-To: <179673647489.3307.14211419385270325265@kernel.org>
From: Zhi-Jun You <hujy652@gmail.com>
Date: Tue, 8 Dec 2026 22:43:42 +0800
X-Gm-Features: Aa3M54r8LZ1RJgz9z8tzbGEdiCKsa8mGreZ5fgJa6zpoKQxdD6lfEoAlMRVsBMU
Message-ID: <CAHGaMk9Cx39n=7Z465u7c66txmRLEU+dq+n5HaU0shXPn39VAw@mail.gmail.com>
Subject: Re: [PATCH net v3] net: ethernet: mtk_wed: fix double free with mtk_wed_free_rx_buffer
To: netdev-bot+sinfo@kernel.org
Cc: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Sujuan Chen <sujuan.chen@mediatek.com>, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org, Sashiko <sashiko-bot@kernel.org>, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 9:27=E2=80=AFPM <netdev-bot+sinfo@kernel.org> wrote:
>
> Hi!
>
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
>
>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel messages.

It was found by Sashiko but this is reachable.
On WED v3 this could be easily triggered just by issuing SER.

>
>  - What hardware the change was tested on. For driver fixes please
>    mention the device (and if relevant firmware version) used for
>    testing, or say that the change was not tested on real hardware.
>
> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.

Tested on mt7986(WEDv2).
Don't have a WEDv3 to test.

Zhi-Jun

>
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.
> --
> The evaluation is done by an LLM so it may be wrong, if you think
> that is the case please reply and explain.
