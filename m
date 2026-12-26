Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798286285;
	b=FrAZdsZtZqRu79vYweJEbqYg4MN6HRHo+DMUlTm0KqoPJKLCut+33Xx1WaAa+DXQxoq7
	 Jv2uh/q1OqEtrZ7Dp4kc+Qv4eehi6q4eMwBCWO+LbWqQqSw8zDhwx7G2USF0nAZ9aeuGd
	 pp0HyWdy5kUHNxszZw0VpDGqzaonYL3Y/vOofu4nSn9C2qgstZSJeHCEAzoufwcr2pp5I
	 0v+LtBX6GliBTeP667SjshVRsDEMGDQxngFiVWMZrj9FwCgvroBIV0fvFKJSOFJFpNIxS
	 MVqAvSRICe71hNtaevAiJ8v8FKvhbdWVAeEHcBIxdr08TXViQmEZUH1kv5xYbW5LHqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798286285;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=7ERxKHWgRk3unsDVJEHDqTqSGmsVa/ezL8ZkmsG/uJY=;
	b=oSGcOnr+6eI7LOi85xPhMNmdr164+bbiOajo3MSmc8Ykk4JjkShhWz4SSZt3CdUlMHm4
	 kRSqKHB/A3zxp8TlnQnpET4nf33hWWYSnvA2yxxE55UQZv71TWyGEAGGZphvTU7KSXGOU
	 HyZiXaiOTezU+7z9gMih96l3COr6AmLI7RzBwHbqYAcJYJWTlKXGstnlQmC7k5wn+rjO+
	 uX1KS5/Xfc77+YPGBImyr/Pzo2ZjKNBwJHjyOcxz4Xs/fkS9j9EXWrW33rSiKo2/4Q3eN
	 Kat251xTH0WzsoGIvOH0BnJpSSDcYUJcBTQ0enyxztxpQVK6qT8S30z4k9eKmHe7Qhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nSxVm1A5;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72941606A31A
	for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 11:58:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72941606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nSxVm1A5
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4eff3b8cf92so2241944f8f.0
        for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 03:58:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798286284; x=1798891084; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7ERxKHWgRk3unsDVJEHDqTqSGmsVa/ezL8ZkmsG/uJY=;
        b=nSxVm1A53qZHpXhsYSKlEmIIMC5cLQz2QnZZS0UiLssIvL9QMrZQse4a37x9EFxYRT
         YvK+ZrgcSAw0qZMeu769Mbji5agxHDK+M8fkP0kQgL95Q8cYLTBB93mbFjBuMltpZk5i
         dLs2l2fx9/Ywx5V/gje3qHlD5aPqp0sasB7XmsHglIctBGJHnm/Go/TfCCHdJJ7ITCnq
         rCIRp2221nAnGUcR0QGuqgfq8xd4gFxjMH8xdHA1nRhQXj7hoaYOTNBkanFsel432dB1
         DDX+w0jaVfeTu9lHuz7GvNvvcg0BPiJetsUIskqq2jPyMzG+1iY8f/cqaOR2i7KboK3L
         W+sA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798286284; x=1798891084;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7ERxKHWgRk3unsDVJEHDqTqSGmsVa/ezL8ZkmsG/uJY=;
        b=FXv9jC247y2L32medEG/q/L83Pue7XzciCeln++nalgCeG+T9asT1UMTxzAK7k0yLV
         2lZaVp7ChXyjkZLOZwm6CTKDYZ2CntrcpF3ffu4NmVc/TzJ5YPZu/CwYxxKqdo33vmjL
         CGm7xy8E3eTGNge1KXQBN9PAE7bIRjKNlfMSflAtZ8s8qxuJ7cj3RLqqztOcL61l3LEM
         rdT13gPmE2id5RNM6h237NdirpSLsvZuZ6YwgWj/fb/FLbkIVX5NjrCqbpvxyRwVgDol
         Tm2NoTqnIcsUxh8zEfDlzQbYJmP8Q7T1lHaz2Ex4NIKnMM9JvoeZmejjFOogNTH3xTAK
         /v9Q==
X-Gm-Message-State: AB4q+uFpgc5Apj8tA0dTeSfyQ0c4nou7/rUcz4r9Egni4RWRAmLLSzcy
	RfTfcfhADpnHejq/ezpBcRlROiEyI7KKrZETv5jxINbzKo6NVt/iLCAgUkt/+PhspNzvBIeg
X-Gm-Gg: AZFdTZeQ22XKJ2RFdt1ZuaRPD7/oIEXBqmSEyBGvnRFkiv1kQ5PB0EyoKnKAOu9eDH8
	u/kFNTX8/hPeWs+HYVvm+ggyusWGb7cr9Dx7gn9eBW674iiP2uahaPlVZr0KOHgcEuM+0HIB5Wc
	XRSJrph8D8a1+addb0Htt8m4+2eN5ZX5d1ZrdVcFLlKA5hmqzytBPngzKmrlIz5e4DA3Qyw90fK
	TWNDF0/ZfXGHB85aGvjYHzYxrXUg86sHjqiHDxAdy1p6zn2iTuL7fFmInpgjCwM4+jSx0UBWIly
	ZJSZDuC9owi4ncKnUa/81i9DowKGYlRcDSMUruJ9BWkuIAgYAJlZvhqIzn5b8dpSzxH39tpXZhj
	PVSxzFihlSGqyTZg3bLIgyQunFOhCy3tFFnYLjsVS829nnMIN+QMu8AdwSqgAg9VSStF4D1Epvt
	u7lgQnaEifMSm1tb94LSERcnoyZtZ/2IXBZrF7m19NrAsu6/8EAGxqcrd0Lqy1SFIveZiktrRlQ
	oCSjL5PJc1sQ/AKC1uVi/ZGdRrl2PC2au+PGn5zE2yW4CI0JygJVA/pm3KOAyFvy2V2cvFRBwG3
	6kgowR23eNlsQ13YF+xuGJNraZXbiMjlBGWtpYlzcU12JtoZhSYfPTkwj0JVPJFO5+xS8kT1b2C
	5fqJb4W1TRRXC2mWNewc9GwF++ba1+Ex8
X-Received: by 2002:a05:6000:240e:b0:4ef:da21:c102 with SMTP id ffacd0b85a97d-4effbcc6eabmr21438583f8f.22.1798286283804;
        Sat, 26 Dec 2026 03:58:03 -0800 (PST)
Received: from localhost.localdomain ([217.131.80.72])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f14e68a588sm16249017f8f.5.2026.12.26.03.58.02
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 03:58:03 -0800 (PST)
From: =?UTF-8?q?Ey=C3=BCp=20Can=20Akman?= <eyupcanakman@gmail.com>
To: netdev@vger.kernel.org
Cc: Eric Dumazet <edumazet@kernel.org>,
	Neal Cardwell <ncardwell@google.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	"Wong Hoi Sing, Edison" <hswong3i@gmail.com>,
	"Hung Hing Lun, Mike" <hlhung3i@gmail.com>,
	"David S . Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Tobias Mueller <tobi@cryptobit.ch>,
	Stephen Hemminger <stephen@networkplumber.org>
Subject: Re: [RFC PATCH net] tcp_lp: use the RTT to detect a growing queue
Date: Sat, 26 Dec 2026 14:57:40 +0300
Message-ID: <20261226115740.58236-1-eyupcanakman@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261223084849.55282-1-eyupcanakman@gmail.com>
References: <20261223084849.55282-1-eyupcanakman@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Sashiko review of this patch is at
https://sashiko.dev/#/patchset/20261223084849.55282-1-eyupcanakman%40gmail.com

> Keeping baseline-relative OWD when timestamps are available and falling
> back to RTT only without them would preserve reverse-path immunity.

That was tried before the RFC. It filled the queue when only the sender
used usec timestamps, and with a peer emulated at 100 Hz. Traffic in the
other direction starved it too.

> Can truncating tp->tcp_mstamp to u32 still misfire across an idle wrap
> or when now wraps to zero?

Yes. last_drop will be a u64.

> Does this strict less-than check unconditionally trigger a congestion
> cut on the first data ACK and pin snd_cwnd to 1 on very low-RTT paths?

Yes. With the posted code 75 of 80 new connections on a direct veth pair
sat at a cwnd of 1 for more than 20 ms, waiting for delayed ACKs. It
also reacts to its own queue. On links of 5 to 100 Mbit/s short
transfers took 2 to 4.4 times as long as with the old code.

The next version ignores a rise of less than 4 ms and ACKs for data sent
before the last cut. In the first slow start it judges only the first
RTT samples of a round, and within inference it halves cwnd.

Short transfers on those links then take as long as with the old code.
The price is that it cannot see a queue under 4 ms. In the first slow
start that can be 16 ms on a long path, and with one ACK per round trip
it sees no queue at all.

> Can 15 * (lp->owd_max - lp->owd_min) overflow u32 and collapse the
> delay threshold to lp->owd_min?

Yes, with RTTs above 143 seconds. I will clamp the samples lower.

> Does zeroing lp->sowd bypass EWMA smoothing on the next ACK

Yes, on purpose. Without it a flow alone got 0.3 of 20 Mbit/s. With a
short buffer the baseline can still end up too high, and TCP-LP then
mostly does not give way.

> Can lowering tp->snd_ssthresh and snd_cwnd inside tcp_lp_pkts_acked()
> double-cut congestion state and corrupt recovery on the same ACK?

It can cut twice. The cwnd cuts were there before this patch, the
ssthresh cut is new. From reading the code, an undo no longer brings
back the old ssthresh. I would leave it.

> Does setting tp->snd_ssthresh from pre-cut snd_cwnd defeat the
> anti-slow-start goal whenever LP_WITHIN_INF cuts snd_cwnd to 1?

It does slow start again, but only up to half of the old cwnd. Halving
cwnd there avoids that.

The next version is still slow in some cases. At 100 Mbit/s and 100 ms
RTT a flow alone got 10 to 80 Mbit/s after the first 5 seconds, the old
code 24 to 94. With jitter or reordering it is slower than the posted
code. The patch text will have the numbers.

The question from the RFC is still open. Are the costs acceptable, or
would you rather change or remove the module?

AI assistance: Claude Code (Claude Opus 5.6) ran the tests and wrote the
code changes and this reply, reviewed by me.
