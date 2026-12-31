Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798760801;
	b=JxrBZb2H3z7bpD1GNA4ctRF8/V9QnnT1Rd0+Ib4EqfJ6/PUN8T8perYBMhHejrxbypAT
	 Bssn1MHCEeJZx5/JdSsq36qheu6zD3EDdJLARsytzYZIy6piB0vuOOES+CTwqMHFBewZu
	 gPdABuEbYam13C3hj0Jua+DuCFNqToh79KrZsLdDpRikiO+OjGJFgtnOFl9O5XgYCAgE9
	 dOtj+f7Tm2WwHWpNt4DRztHwil2HC7Ph5HmGvdp3LcugBZci/onmbK0uQbxhSXwsmXzMK
	 iQV6k0IfqaMH38aThY9BxTKp2gfcR9Z/CP1jnM54r/1tXLl+2lZ9tZ0I5BD7pLQ3eUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798760801;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=n6HvQp8JZWgagt3Z8zXu7jZvPWe0nBYGuooso1nStEs=;
	b=K9dh9nTKmjAcF4yE52nrIXebj/UF/nlgiVD7h4oxjjIzhazYiaH0UCMQoDavdi8p6FaZ
	 tXGOd1hWUvshIRFWk8STCe/cQwzBSUx7pVsEuR6Ye/3GumhgsO6snvUkJuSjz+xasdoza
	 9+RErm1juN0JzYielGt3GQhOs186ayMNCfRP7qRep+RafzcgLldOMmzXpf5GCrqgeb2TI
	 8DKuG3OrYmIQNn3LLs05+OoVcaOqK16ko3Wd3xWZrJcHrmlQMcsgJ7UY81KeZbpdTE2tl
	 4Adxd2nZgmhLhypk6xDSq1y5C1c6qgeNL7maRd/P4I0MPwozU6FUQDA9K6qmKk4CPAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ToE9mgAq;
	arc=none smtp.remote-ip=209.85.222.199
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E556606A698
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 23:46:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E556606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ToE9mgAq
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94d50bd21f9so1574478585a.1
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 15:46:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798760799; x=1799365599; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=n6HvQp8JZWgagt3Z8zXu7jZvPWe0nBYGuooso1nStEs=;
        b=ToE9mgAqRPbGiBl53WJD/NV2vLFQCVuVsFNtno8+qQY2/DWW/HqM3S34Urqkiy7R+N
         WcNyHgfupsE5L+FVvPRCbJpr5NbAtP7lVomgNOOo6P5CWQZao7otx/2Dm4FxQdeKPaOF
         TBLHb4BrZC9Laoa8paXmddOlZN4Z3kwMF0u6iMO0CebRb2kdtEM75Rs0w1qpIJmUqfQH
         wSErSR7Z/RtpU5hhJMqKIrlYbzRJaMr0sEz3kbwB2QKrPeKGOkWjVSW7W6hd12/HwlYT
         OSJjwyvTdP9tTgDPLb6iokqz95AiQT5X3BKTA16s8uhTOlA2tAODhLfcOrDg5LcZHGSQ
         7T1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798760799; x=1799365599;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=n6HvQp8JZWgagt3Z8zXu7jZvPWe0nBYGuooso1nStEs=;
        b=V3pbIdViKD4s3KHvM0tluDsf6MHhuO4MTtvvFllyf5leqfIKBPMNYXhg7dIlINIdh4
         e3TBYldgrSBmh96OS1cSBiE12K0Dbhc08NOq1l2yNhKS+rJfmrAvT3mtxjBBjSjp5JrY
         Qno4TXiou0r2OzlJC4BXojQz/tLrW5iSQ4miXgJEOqol0vgpCUo9xqUM3uTD/TAeQwhB
         u/c+b8wiwcK0Dzll45T/grF9NeO5JAJK0dbzv85RVYvuko8UqnFOnq3+Y/uKOYfJc19K
         dotGoFmifx0AOGhJHMzhszMiEcYzqM/BJl671EMnJo4AE5ADDz6Fn65WT80o3bSjFbdP
         VFuA==
X-Forwarded-Encrypted: i=1; AL+hErG9VHK3lQ2HIFzTj7Kz1gnyZpSSc62V+JM9TB/bsM5Luxz2zawBdzNJBVjEEaHsnuK8ZLNYn8o=@vger.kernel.org
X-Gm-Message-State: AB4q+uHnAgddGRficzNPOAt5K3U+/EBVDlXimTJ/qvRlewG3K2m5DBqz
	EvzslC6Tv4nLC9UWy2Y/EjB6Q8ks9xma0K5cJgWRUx7FSaH5FX/0MZ3SIJz64FiMtsB+lF6u77e
	AeCtFFHYuzg==
X-Received: from qkip3.prod.google.com ([2002:a05:620a:22e3:b0:949:ddfd:6292])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:3193:b0:94e:2bab:2f15
 with SMTP id af79cd13be357-9562c6c76a2mr5721799985a.34.1798760799094; Thu, 31
 Dec 2026 15:46:39 -0800 (PST)
Date: Thu, 31 Dec 2026 18:46:38 -0500
In-Reply-To: <179841851127.179043.14660182369014960443@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261224002314.3266624-1-xmei5@asu.edu> <179841851127.179043.14660182369014960443@kernel.org>
Message-ID: <willemb.208cc248b91ff@google.com>
Subject: Re: [PATCH net] net: gso: fall back to skb_segment for a misplaced csum_start
From: Willem de Bruijn <willemb@google.com>
To: netdev-bot+sashiko@kernel.org, xmei5@asu.edu
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, 
	pabeni@redhat.com, willemb@google.com, horms@kernel.org, nbd@nbd.name, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	co+827bbd373380a2af@bugs.sh, stable@vger.kernel.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

netdev-bot+sashiko@ wrote:
> Thank you for your contribution! Sashiko AI review found 4 potential
> issue(s) to consider.
>=20
> Critical: 0 =C2=B7 High: 3 =C2=B7 Medium: 0 =C2=B7 Low: 1
>=20
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>=20
> - [High] The fix is incomplete because the new test in
>   skb_gso_fraglist_ok() (include/net/gso.h:72-74) validates only=E2=80=A6
> - [High] The new false return in skb_gso_fraglist_ok()
>   (include/net/gso.h:72-74) treats every CHECKSUM_PARTIAL head whose=E2=
=80=A6
> - [High] The new test checks csum_start against the transport header on
>   the head skb only, but skb_segment_list() can make the two diverge on=
=E2=80=A6
> - [Low] net: gso: inaccurate Fixes trailer citing 89add40066f9

The findings look correct.

In general falling back from skb_segment_list to skb_segment is the
correct response for weird frag_list packets, as the latter is a more
robust superset of the first.

But in this case this fallback path does not preserve a pending inner
CHECKSUM_PARTIAL.

pw-bot: cr
