Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662767;
	b=mukGOXpb1pLx0gIHB5Bghk10HN2k07/80dizO9gi21UE/3rkJQRip76WtHmHc5DWc04u
	 d5kyZmmfAi2WbC5WIKMg/XPZiRGoLZHvSz7cWexckaaJ4GE3cnuKCTY3f5q6XQAN8ZZEw
	 telCW8JjzzAkk+p7V7I8Z6NzGvzBRvzItjd/pCCYC4xvUcsZjiAtQVarMBb+RlZ4EWCRQ
	 k2lk9g47CjDWYiVTt10DPhjnb2nCZfG9Q+teo7yszZfnUitjgGrB+2qRTKHhP/fcRQ9D9
	 QE+wIxTzuRNdmmkuzzFulwvyppilyHNcdQCUARCOmnElK4emUaS5F09OLRU5weH/hLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662767;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=StKp8WehBgrj+IhTB2tpLa+b53qoHYaM9vSqDaAynyg=;
	b=c/tcOMu8VIfTRAKcUSUD3TGCLg9SrQn4Ihemq0yWz2DSdYLVdGdGQEkgu845XbNNt8gr
	 Ec+8JTBXNkNoKFoPpQT0VNVILhr1NzxObIsAx33t/2e8ygTZ3knk+P6Ij0qtPdqEqPAOG
	 jtzPvYHzqR8b7MuW4y1izzNpeDywGyj+G7WNrt+xlfEaYBAR4zhlEmuYMogR241nbP3Xa
	 VomEnJU0ixWyXz27B+e1nVGQq15dCqQdgLbuEuHitErChjG/EtmnSFNAUXQL/AngPdwJd
	 0izV9At3K3QMZavaewgYUvizxGZDZECa9wSRuxUBNVolZAp9o7sUorriVPj1v+Q/mwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=andrii.net;
	spf=pass smtp.mailfrom=andrii.net;
	dkim=pass header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b="PHf/BDQe";
	arc=none smtp.remote-ip=74.125.82.226
Received: from mail-dy1-f226.google.com (mail-dy1-f226.google.com [74.125.82.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5557606A689
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 16:59:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5557606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=andrii.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=andrii.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=PHf/BDQe
Received: by mail-dy1-f226.google.com with SMTP id 5a478bee46e88-387504e1934so3847336eec.1
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 08:59:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=andrii.net; s=gmail-2025; t=1796662766; x=1797267566; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=StKp8WehBgrj+IhTB2tpLa+b53qoHYaM9vSqDaAynyg=;
        b=PHf/BDQepFGyhLEX8COqYKXcIMuZdPWJJ3apuwPAd1kkxaQDcv8WihrZQyAKp1u05p
         lDt/6xAD/xcjKJJGr0btEQMgLMOOEV+kP7qXPLI1VhwfgW0gTZsunHJKZbhW44WRNpFp
         IXdLubmNcp3fTPGZya3ZNqsL1B9hHPWpFU9Ekn/nkuSkTAF4FL+YfW3a34Ppc4Dq2snD
         merXcINk1SsxBFeEMnjihUHIvri+86z/7i7xOI8OdHGNM73ogd4zyncqECK1R8Ov4FZY
         irzoG21yRC/HDTyaR7sADGEKXbZz019kOpdytS9946kzJGH0yi2PeQBC67gxCp8usUy1
         wfaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662766; x=1797267566;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=StKp8WehBgrj+IhTB2tpLa+b53qoHYaM9vSqDaAynyg=;
        b=gTxSo7YrPKsF0g7oEHoil1jo+OU3PqUuFCWNkpTXswXUkvcyMQpfUhyGoU4cgd3b7r
         EoWJniot9pEPaTA6eEnXW1Gtt1ZDnF4uGxcMtNfqKgvSNWqpMLkKzNYM/casasKMg/ww
         Xanc1f+aNI9DMjUIbEcV9sDbo35jBs/D9G44KiGIIkZ455rCh+1BYTHXe2kvZnkOLJsv
         mwdsc2EqpZr+v3UW0pyP7+NpgAeyEXvy899cQPL+duVSuD1cuwBj8JfKBoIYbQ0m5XB7
         fdsJzzEJy4+BrMce+bagYwv3jgcDYfnPkahcStYEszc8IEG8Zlaqkr8NPRlUE6gStdq5
         uS/w==
X-Forwarded-Encrypted: i=1; AL+hErEWOW+JNYlaiJvmsZCtHVkrFbuyLIyTVUKNKAuXz1V1EYuBnnTgo+KwzrqJG42iKFSo+Oekb0k=@vger.kernel.org
X-Gm-Message-State: AB4q+uHL4dmYMb0iTBpiSER0Hvlg6z54WY/eKjMR4rUZSbXXzxe2EF5y
	S84lv+ZpU+OCEI7lsCgKDOC4o6fF+fqvdbyp17Sqsj+vyre5xai9wCAtTKKtZeUuI2HUY7ZHEfk
	T6eqaPgUYIWN4zbS52sAjYhfky6zOfCeTf21rX/5DAlTjYoAMndTj
X-Gm-Gg: AZFdTZc71lHGJHGC476Ul/cl89+PeiUEh7RVTAgmXGjDCDZ6lEqoYlYInoDPcfLAZ45
	MuWC6HRuzXvXZQd9VYwOf2G/oObyfQSFhbfYBtWaUy6dySIf03oCmZB5YhnqhoEGOpfTnlTf/4U
	Ub2M0mDFUrZt5JPLR13kKzubwwVoyuZHvw2UVNNOrfeslpkWaXAlc8ORj9kGQYJK/+p5Yr9YUAi
	bn0Bi64an6DkoTVY1qJBR2o+o+p5IzU0PUMzn+9DOmJTMRTIKW5vJBK2qBsrjZ/lK5WSl6OrHaE
	VXbAaRsKI4XbXrjJ/A6jOsTvMEVqTNrofKtm5IkxYQ+n2TXvQd/9pF828Ql+qKGU8k6urre1Cgc
	P3pP6rA0MqRO/Vlo9K+HCGsw8wss=
X-Received: by 2002:a05:7301:d811:b0:386:9d31:2d18 with SMTP id 5a478bee46e88-38751e4df27mr10185865eec.0.1796662765820;
        Mon, 07 Dec 2026 08:59:25 -0800 (PST)
Received: from andrii.ai (mac.hestia.andrii.net. [2602:f337:ed:4865:7374:6961:204d:6163])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-3875207ce05sm1679527eec.1.2026.12.07.08.59.24
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 07 Dec 2026 08:59:25 -0800 (PST)
X-Relaying-Domain: andrii.net
From: Andrii Tereshchenko <opensource@andrii.net>
To: netdev-bot+sashiko@kernel.org
Cc: Eric Dumazet <edumazet@kernel.org>,
	Neal Cardwell <ncardwell@google.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	"David S. Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Sabrina Dubroca <sd@queasysnail.net>,
	Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Matthieu Baerts <matttbe@kernel.org>,
	Mat Martineau <martineau@kernel.org>,
	Geliang Tang <geliang@kernel.org>,
	Florian Westphal <fw@strlen.de>,
	netdev@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH net] tcp: drop skb extensions before queueing a received skb
Date: Mon,  7 Dec 2026 09:59:24 -0700
Message-ID: <20744b6a-6df2-4a80-b9ef-8c9f0cccc50b@mid.andrii.net>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <179608651264.3146.13590410168903598099@kernel.org>
References: <bd169df0-f88c-417b-91aa-c9b0f11a28b8@mid.andrii.net> <179608651264.3146.13590410168903598099@kernel.org>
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
> Can MPTCP subflows still hit the leak described in the commit message?
[...]
> Would it work to test skb_ext_exist(skb, SKB_EXT_MPTCP) instead of
> sk_is_mptcp(sk)? Other options are to unshare the block before deleting
> SKB_EXT_SEC_PATH, or to drop everything except the MPTCP/PSP extensions,
> similar to what skb_ext_scrub() does for PSP.

Subflows can, going by the code; not reproduced. v2 will test both
the socket and the skb, and unshare the block before deleting the
secpath.

> Does this actually release the xfrm states on IPv6 sockets that have rx
> options set?
[...]

Not for the pktoptions skbs, but they are freed directly, not deferred,
and no later than their socket, which holds its netns. Across netns
skb_scrub_packet() drops the secpath; I have not checked every crossing.

> This isn't a bug, but is the reason given in this comment accurate?
[...]

No. v2 will call tcp_cleanup_skb(skb, sk) in tcp_add_backlog() too, so
the comment goes, and so does the changelog's sentence on the backlog.

Andrii Tereshchenko

pw-bot: changes-requested
