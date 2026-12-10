Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796936118;
	b=p7sENbxx6YmZQUBjEpyBNmDDcSdfDxpRGTC9/nyGDp25Twq/K31qUV2wjcio3Mw2MIiS
	 +cHFbNwvxj9BwNxKo65QCuajhjjcOEtozqLx2ZGVeJUiXYFH8fxZHl954VFn5oSz4/F7A
	 uChhHucCcGr0UuCJCa24qnRmQZt1+1MdDTq6yCfvZ9ZHjdi07qdwwPM/f1iXq74f/K/Hi
	 /kWdkzi6jb3VSHCtqaHUX93fOR7n1q77MJu6WDZnKPlZfA/cwsygYKVeE1j/ao/O/3+k6
	 NYRT83m72m5xxp4KRuLMYJKcwUNwCZJSEN9xfHoKI7jKSgL8Naj81aC9YyIEW7LoB3w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796936118;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=JiE7RnmSW+E1fv+OvHpGWenhT23LbGjiWzKWJISvXZc=;
	b=hGQNLNmaz1QwI71NgO7q7tyHz1+uAIHHRA9h0tcU24yvsxk2BzRUcfK3po0zxc3n97MO
	 sK21d5U+lUtxrMvxfRJEhrJGHC6C2+7spwR9k3LLHj9GmPieAHChcwGdFKiKUaWmfIKZI
	 yPCNGcF7oP/3sXuMsdw50B+NDnBZSDDyIiHr+ZjQ0QtIBgwtajq/q7IZ/PfjP1qMPJo7z
	 pytN6h0MTk1CTQCIZnLpg1VIfxQW0dwMUh2eINRWxFwWUCYSGRd12A5IXFdXZrdINoTa6
	 h4qG9OqMK1oMMrlwYsG4Hc20V0GMnCgJDOwdkW8CuPhJTbWe8mm5GHZZdcd+hbnoEfA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kaTbLToy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 491FF606A31D
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 20:55:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 491FF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kaTbLToy
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6ba2a448540so3320a12.0
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 12:55:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796936117; cv=none;
        d=google.com; s=arc-20260327;
        b=VW090FI0znkteFXtJygpOlA2O8bc/extBSPxq/JK9uyx6U/vfl6ywEtDrvE21uXf2Z
         q5lIWwIPnodwVUJw/yZVAonj+KaukZcWpfmC40Vfy3+b3aPybhgiWFyIsdHHby7GhCM1
         wUq4+ilOdZCTZvjbj6iUe9MSr/qE8Wpt7HVrW0vzs9F2VRNoFZNaQO+3kp2Kw3A9kxu6
         r15SxXHpEGNa4Qse2QbT8yw1WUxNTkCYiy73SlIl140Qir4CmF1jH2LLEBAmVLFYBulY
         VxtnvOFDOptBBEPrhjbWta/bJWcoeVqVNIhF4YYekqpvRpSahqvT0QM9QmmyHJY7y3z8
         OMKg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=JiE7RnmSW+E1fv+OvHpGWenhT23LbGjiWzKWJISvXZc=;
        fh=yFCUxzMIvTkcpnw81la0sOxX9rTFivUFLVZSNrdmZ08=;
        b=IlScT6CCJL8N0Q3r68vA/OlUMJ0G7uu8aXT6mkUYkB4DF024w+Vp1xc3kLeRz0NGbl
         DgRm0QZKNIFzQDqp5ZlfxxTQC9hJ/AvFgeX227c0YTgjgXv0h552mayorwHUnEukJUOI
         mvzOwqpSWBkEN7gl/SwxsjrFHslFss7j+36FevvZAdoMKCVunz8QvB1ZFS8xPmqfuAy2
         Po20//oIrDJzjjxar1KsJ7Qz1d3DkN8RUCuv0Bqn0WBrnevuRkrpYQ2aDokX3cdfzNtP
         gFgFTDsQK2x/Dwm2Zh5+LqtOoewgXKMJlYDoW1d/rOQnalorMjmbJLpN/7VVK2fYIG0q
         p+EA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796936117; x=1797540917; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JiE7RnmSW+E1fv+OvHpGWenhT23LbGjiWzKWJISvXZc=;
        b=kaTbLToyI4HcIqSyem106PUygRns/nIYOTgtqJzZEAHsfBdL2YtsEUxWHGmWevkjNI
         uZjLEhhFOwH4cfw7VVRzOM5IJxOGDvWQeXkZZr3McNSUX+9pjGo8FHk2+IBGjjhmUnL3
         WV+hKODuIvsbzgas0XoDpXZYeuJegErGJ8cmUQj9dXFXc5COTQciwanadVZY1LNdoA/9
         cxM71uqVww0CYxkZp7xtyzFfz2NgEtqlcGQAWUOVSkkHIOULbwEFXW0FsmzEPupA180r
         C7+IaIeK3+LTqyJTFMRODPCRQTiDboQQTGhQydxK1h9JGbi8eqO1OkCU/0XA2juj+PBv
         VCAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796936117; x=1797540917;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JiE7RnmSW+E1fv+OvHpGWenhT23LbGjiWzKWJISvXZc=;
        b=rpWw0ioz7Qz4aVbBGWlmS3uofUx58+TDdZNJrG3jxQWjzodUZ0lT2mpbqrgG0YPP+x
         tn4/rBbgsJkRVv259CMAQdIXr9zigSEJ8eblZVeg+AX+fd+grwQX/RilO8IlzAVoWMyD
         JFzuLG/CVDLC164zsPNCLFtvKykvzOUHrjt+1H7uq89maUHdTuelv7KOMGNW//dBvtGk
         vFI3U1gKHF52plunCT3rDcovSthb5fdhCLoQjfONutA534swuQA6xvNNK2d1WYFw+9lT
         UbJiZhEOaUePKu+TLJnNcMEUrztOKb1HU5I30yhpXoMjSDeiqRp9HvevX3SfBEI/QgTV
         kWDw==
X-Gm-Message-State: AB4q+uF+DV4ObupYXVXuf6xf1bg1shzmN2JiwyVUC+4mBEIdScdMM04p
	zMYjcs39SOBBSZjqxHVCYG46a1mPr5eGKIOQHaq1xEwckb7QLRrvao1xjtgEf0uShdoDsOVsfjm
	yCQkue5wT1nSjZLbfrqWyNt+6cndEpw0WqCsVyiW7r8L+BUVmqJ9SftBd
X-Gm-Gg: AZFdTZeSor1grNypSJkHVMx7HQiOuq/YAQBSZSWDdH6pgIXP7lt5ccjZ+TXC2x9v+b3
	3Caj1XbYYoNkS8fI9PuDdJeBTeXZyzXClNxaHukNnWX/LgtrJIcMhfb0Lpm7GdWbD4p/hvORtxX
	Bh7yoluCUdWLcbXaeLOa/H2m9rJStKvisPDhOAl2y5DZImzcU692isJ46mq/a9O4tFXUY3w1PUn
	BuSH0t/O4/OWKRILtGQUNUQRXTf8msJ6oZ42sT848Y7izzG1M9VjEZ+wPFeAxjfV5z+XoZNmzKL
	7B/SYo7DX/YwzebRHgTzhhksqV+BXudJSf++SAXJC0b5nMPYsf+MRUo/X+XFHu+fS8jbjNM3M78
	IjjDYqDTToKOzOGk/5APMUksjJm5DaQfYdKph3m+udcezZQMebsAvADz5r0LIrgTK7Fw/KBP8xg
	GbJKZ1qfRgVgSyCTJNno6OuUeX+NGYVvsu/nFNWjg/BJoVO0+33Vz3WftegrSivQzp2RLWLQ==
X-Received: by 2002:aa7:d805:0:b0:6bc:c257:ea5d with SMTP id
 4fb4d7f45d1cf-6c0122b7395mr67465a12.26.1796936116332; Thu, 10 Dec 2026
 12:55:16 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796769075.git.tavip@google.com> <008e670824d66680217e1954ac972706457b4a90.1796769075.git.tavip@google.com>
In-Reply-To: <008e670824d66680217e1954ac972706457b4a90.1796769075.git.tavip@google.com>
From: Mina Almasry <almasrymina@google.com>
Date: Thu, 10 Dec 2026 12:55:04 -0800
X-Gm-Features: Aa3M54rkutxuACz8Sh9xdQhr_YxWdsNiYqfG1c0n-JUWXYh-0omuRaOvOZy3vjk
Message-ID: <CAHS8izOh0wim1w8Q+rUgcRxp=ko01VqQs8uzOFmepwOmAUeSNA@mail.gmail.com>
Subject: Re: [PATCH net v3 7/8] net: kunit: test unreadable net_iov GRO handling
To: Octavian Purdila <tavip@google.com>
Cc: netdev@vger.kernel.org, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Narcisa Vasile <narcisav.kernel@gmail.com>, Stanislav Fomichev <sdf@fomichev.me>, 
	Kaiyuan Zhang <kaiyuanz@google.com>, David Ahern <dsahern@kernel.org>, 
	Ido Schimmel <idosch@nvidia.com>, John Fastabend <john.fastabend@gmail.com>, 
	Jakub Sitnicki <jakub@cloudflare.com>, Jiayuan Chen <jiayuan.chen@linux.dev>, 
	Sabrina Dubroca <sd@queasysnail.net>, Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
	Jesper Dangaard Brouer <hawk@kernel.org>, Herbert Xu <herbert@gondor.apana.org.au>, 
	Edward Cree <ecree.xilinx@gmail.com>, bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 7:07=E2=80=AFPM Octavian Purdila <tavip@google.com> =
wrote:
>
> Add KUnit regression tests in net_test covering unreadable net_iov skb
> handling in GRO:
>
> - napi_frags_skb() header-pull failure frees the skb cleanly without
>   crashing, caching a dirty skb, or leaking net_iov references.
> - napi_reuse_skb() returns the same cached skb with unreadable and
>   pp_recycle cleared for non-page_pool heads, and immediately recycles
>   skbs whose linear head is backed by a page_pool page instead of
>   reusing them.
> - skb_gro_receive() and skb_gro_receive_list() reject merging skbs with
>   mismatched readability even when both carry pp_recycle.
>
> Export skb_gro_receive() and skb_gro_receive_list() under
> EXPORT_SYMBOL_IF_KUNIT() so the tests build cleanly when
> CONFIG_NET_TEST=3Dm.
>
> Signed-off-by: Octavian Purdila <tavip@google.com>

Acked-by: Mina Almasry <almasrymina@google.com>


--=20
Thanks,
Mina
