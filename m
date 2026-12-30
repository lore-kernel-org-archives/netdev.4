Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798611481;
	b=nj8n1HdFwLD7v22SaG2WyzPrZksY4K8gpgPX2SOkmrUfsMURYzxNm2bUwIq1hPqXfe8x
	 PtU9qQQ4N/+nXMLKKpHUDQXKm7NUHDm53E13ss+Kp3y2dUGpNRaN3y3DhoZTGkPZSCkVF
	 mFwJFkWgxUi8WXfuWPJpRsG2JvJY32OZvZMObMJ22sZWc73f1uyecoHMP8xktT1amQSPK
	 YVRyApIFJFdi3UvRP5aI6Xq/ucm9ltYBTPzskcMCM1+BG1LnOExX/X5tm5EogjtrJYeBS
	 8hQSBmvFRKjV1JcJcgWLJjLMYVopa5JKj3hhXE6NIL6tTBYWxsRVhpf9pUnK0Y9zYcA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798611481;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:MIME-Version:
	 Received:In-Reply-To:References:From:Date:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=8BKH3rk4MzTJ4gWSLlqudlTKuBnTeJO8vX1FIypE6xc=;
	b=GZZHnk+WYY5xIwrwB+t4PEcYL3vP2xTQ0QJv3NgSrij02jNU2YqjB5cQlfLr3InT0oVw
	 lwo2tVFH2EEsTR9bZu8K+nA6pYBwebHKsg9osMoRanHA72kbBHfmVPSajVUku+99pTCp/
	 sthsq8RQxyjt9nCnrdoj7sRLu2jypdRGaO6QayPDfOZgcpnL2TXpJ7/CJ97Avboradtz/
	 zEJ2/Jbyk1Rm8hieS6wxtH9LzffIIYS+Q53hTuL3eHa574nul4eh9GTloptBKucczQrkK
	 lLIyB2biupvx1HcZbl7N1XmLG6y5ghJ8d07GjLemEsGmm59jTYY2hBcHt8QMyZ6GbYw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=certik.com;
	spf=pass smtp.mailfrom=certik.com;
	dkim=pass header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=IqJBocMj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.47
Received: from mail-vs1-f47.google.com (mail-vs1-f47.google.com [209.85.217.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2E86606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 06:18:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2E86606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=certik.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=certik.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=IqJBocMj
Received: by mail-vs1-f47.google.com with SMTP id ada2fe7eead31-7db1b2b94b7so1625800137.1
        for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 22:18:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798611479; cv=none;
        d=google.com; s=arc-20260327;
        b=MCUgLrulFby58loEQz+1TD2I1K/Kz2aIvZxi8tAPdXi7HkZ5J3Gf05/KG3cs9NjfOP
         R0v4MluRIh39wx+xcwhzVXUTOY1H2Kwl9f5VUJ+/+6W8u3tKUdbTbJRipfoa86qdBJYn
         /Pkz0hG9lbZu32stc9uLF1nObf0boMmnTctKTSn3v3JbsqhUnr2kvtpddCouI31sMkal
         fHmRWXaCz0WwfdkasnuYQszx9MBaZ80h7Yqh/ghZuX7M448TAioYtoQNHBWKXoIZOMjA
         G0oXpTREhHTn10UVCiR2YbPZh+BaGJnRRueO3wEZLh5yK1KTEdgmnqiQh4SYzl99ggM/
         MU/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=8BKH3rk4MzTJ4gWSLlqudlTKuBnTeJO8vX1FIypE6xc=;
        fh=is68SJOr6rwj0bCZauzpl3fVtL+5ca62dLOnHE4wPvs=;
        b=nELQaL40eitPSSPTeXV7dggWMDJFY+JBXeV27+vnIJXWbZyw/49l51aoEX/FvK7qgu
         IT4ydXYbWqCA3oHTHC/ICvG08O7pv5VI/WKrraVUv8fRgUYF6uydALh257InOo5tQTwX
         XfCT0ECmiKSU5LX/gDU+bWwZZXgeq/IHAG3cE8Zb70qUga9aQQAy6/ZzI2JOSJUGYoHz
         9Z9Mq14EIOPRe+G6sLYO7oz1cCtjBJIEHsrjKP54c0+t7r/2cLP1IU6Vb28dPyH7OWiw
         tDZ+WpqnqmVJpgMtH5SXdo6TabefoKYnyn1p7n9E8Tf03j35rwiK80EA5iBQJSnoXdpr
         t8uQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=certik.com; s=google; t=1798611479; x=1799216279; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=8BKH3rk4MzTJ4gWSLlqudlTKuBnTeJO8vX1FIypE6xc=;
        b=IqJBocMjc4Kyv36hG7DwVtaQYwhDw18rKQXkbDPfYbWLYxBhPYxvICUDQYflFJTvvP
         8HAf1m6FqzrbKWcxIxLZWRAiHQx7Xxp84PSUnWyDxw8xNs/vR8nvN4I7k24zDiIduFjy
         pcpkMc5yArBM93PGbpbtzyQ3WdkCHOHOGV6yA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798611479; x=1799216279;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8BKH3rk4MzTJ4gWSLlqudlTKuBnTeJO8vX1FIypE6xc=;
        b=jsxQupbrp3YvJZnp7iJtv8YCOWfTsfA6jF3gBQxaO/gtk2ZmmXd6vn6ONvVWutTdRp
         VPNdbhiY1ZkhG8DjX6srSJkMh06rxlzcvJbA4Nc4mIcDUzX55AfTCB4aCKj6NfrU7+JV
         X2AvTxfNuz1hnWKEHb8NFm/z41etP3jNcUddaPF7/FQoZAHqntKSu3fFidLYciCGvvj2
         5oc2jCIkPyZYG9aHVnh4ZPObmS6gqlshrp3iFRaZRZLTSFug9uor4gVjuejcDx0tQuwS
         srf1blwHjHpnxJiy6mLXiWbAkyMabXAxefp1cr1BLh5JDbm9D52w+ktoD3h0DEus8ftk
         zK6A==
X-Gm-Message-State: AB4q+uHryVsA03oXYI4ydLUEgA/tuQNBoKqfnMkFQ133fc1tOlDKB6L3
	x4sARF6hstcD8gTIZzp975fcrnxImEmFdfiZ+wIx2TkjPLxZ5lQqsXZvQ8jLh8GI3bsNENZGGZZ
	Rs/PQD+oHgcnJ3fFG9SzJoNkSj6r75QSLgmh68FE78w==
X-Gm-Gg: AZFdTZcutzhquVDWI4IjFnTz/yCc5KQpGHV+SThRniReDM/KnZWLNCCSLJm2rjaB0/o
	qFnPUnWlyju8iOCCy3bzwdWrCdOnERjLJn2WAbKLNXeDddycF+8ZbW5rUmVpGSsyS7wKnnEwNim
	+xS1++Yawr3xTJeZTTiru//JnaJVT2vYFaZ7pv70kKzt7giRBGl17H7Ik3/9a6aCaDf2oLdcNy7
	OE4BW/vHHAiy8BF/176zq1FGJhCFIUmgvnOBvQOzjXmvTqqNyZpjIIP9e7/EwGFAWaV+7B5XdIT
	EEJ17h9DbD4HDkxfTB5AN+W3yl2wtsHpnGzWT8ugu4cH3y/ofSjvNxkLyIERnsWWIil+Br9NgG5
	7ubWLycdqt869VDLJfdyO4ZZDjnzkkaXZv1bmm8M1IGvGJnRZx/nz219zbo0/1+JT+l52LL+ZYV
	hl/PiMmWmAZUK3KcA9lbRCqatHm7fTlnA9yi5NnGJlZoEo1mPR9yotQt4pg9apJe5C6qJ81tIUe
	zm7La3FQ/9VxRAa8hlEu0RAh8DYpYq57A3rat/eY44Bzme+wgkW6twjLg==
X-Received: by 2002:a05:6102:2929:b0:7d6:5e38:3434 with SMTP id
 ada2fe7eead31-7ddc00f65d5mr5285569137.30.1798611479651; Tue, 29 Dec 2026
 22:17:59 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 30 Dec 2026 01:17:57 -0500
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 30 Dec 2026 01:17:49 -0500
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Wed, 30 Dec 2026 01:17:27 -0500
In-Reply-To: <179860051156.2435140.3742294305959189295@kernel.org>
References: <20261227-sched-taprio-v5-v5-1-8a39f53715c0@certik.com> <179860051156.2435140.3742294305959189295@kernel.org>
From: Dickson Wu <dickson.wu@certik.com>
Date: Wed, 30 Dec 2026 01:17:57 -0500
X-Gm-Features: Aa3M54rrHYXlb-bheIiiVSXjWkKPS6g4R9dJYxAdpvHCNifThZT49ZX0ddQPnmQ
Message-ID: <CAFaZ9eqcC8uHZ1i59D4M3gyoKg0RRto31YcZwvskaqt8RxeX_w@mail.gmail.com>
Subject: Re: [PATCH net v5] net/sched: taprio: check the usable txtime window
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, vinicius.gomes@intel.com, jhs@mojatatu.com, 
	jiri@resnulli.us, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, 
	pabeni@redhat.com, willemb@google.com, horms@kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, 30 Dec 2026 03:15:11 +0000 netdev-bot+sashiko@kernel.org wrote:
> - [High] The new fallback in get_packet_txtime()
>   (net/sched/sch_taprio.c:539-544) moves minimum_time to...

Correct by reading the code. With a base time near KTIME_MAX the
interval ends wrap, and the retry need not advance when the duration
is zero. I checked the arithmetic, not a full guest setup.

The far-ahead queueing and queueMaxSDU findings also come from that
fallback, so v6 removes it. Packets that fit no current window will
then be dropped even if the pending schedule could carry them later,
and v6 will say so. The equality finding is right too and v6 makes the
test inclusive. The extended-end projection is there without this
patch, so I'll drop the claim about it from the commit message.

pw-bot: cr

Thanks,
Dickson
