Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797248873;
	b=jiXZf5l9Rfl17OAOzyQr/5gZJEEph3f7zhbUL0WVOmgpiriUSf6GxpVn7X0dQuefvDVQ
	 +QUbR7upU9bMhyad6R26Qv6CTO2c4pOsgtSkbRiYtKxYJDx+lmxpZ9OaFbgPMvUahhZVS
	 y8hw4TeEF83G9pi2aNiIUuotGmhpskEC4vUe9x+4upmJVbSpeYCtL9ShwEd0B2DFmdjrm
	 kg134JQBGao/OIZRRJGPju/1Bod0aNNaOjs4ncYwe0PLoVhO6k+wZR0+DF2xraEVJT3H+
	 YboYhjZ1X5wgHV2KCL+m6j2U8/vX3OeA+XUZpkHtkOyHs059x0cnHWi9jzOyimjvGXg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797248873;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=T9a4XWgHn2zAuxCxx6cPtb6Vu8hsbODU5QhccXF5fV4=;
	b=QOjNWKC5vhQj6qHlqa02eMpVZ797zCSJWtvED5wyJQN4V2s2Vi4CmqfC2CJiDYskd8wl
	 Xx1+RXLdmtkFWqgiDDKIgrU1uq/9CUFaQyMoNvV5QyzXahAzZGPHGTLrWDnyhg+GgRSq+
	 6jzN3LhwIljtiW2jwfBDDsiAh7p+gkBorToeMW6VX9ckTKCc9K34pryGCXwn7yEr+SEKo
	 uPcsIrH8owIGG6Dv/6TOkirYX9Q2jowSvfZzCYNf/YoQp5lbiaKWMaliQ7/AK9ukzBHMc
	 NH7mHj2qLVgEqncZ72G20w7gcxARtEA2lvEB3+0B9QM8kiWFFsUYJf8HvvV3w9eVX1w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=imNbSL5h;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C218606A327
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 11:47:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C218606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=imNbSL5h
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b5d5f9938cso2223748c88.1
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 03:47:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797248872; cv=none;
        d=google.com; s=arc-20260327;
        b=S5IHvJ0nT/h+fDTMfd+7zYew2sDWSGHzatHwdC6FsPi+hlchMBPAx4ymzC1dCjsd/7
         FDf67qXQdrkPTg1+vRypWwleyVDvhIxnheW8PausszdAkKlfGiO/YK4R/hqRYB2Cd6aE
         d+q7ge14dqrdTVLmnQ/I+6pgfIhI0ntnaGTOWKFgfn2VHp/nXovLMmz/k5tuuf5d0Pws
         8eDvoVzzx/D1/azq3xYv+1nNHUBvQqYUzJbi/SiH6o0l6YxtstJLO/tlNi7De0Yd+5oK
         Z09F/c4YApvaAW+VmA5EVotk9AA4Gbi12oS3kj8jipLJh2w3NxgU4DyFCUbJ0RZXhAjL
         MGww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=T9a4XWgHn2zAuxCxx6cPtb6Vu8hsbODU5QhccXF5fV4=;
        fh=jlV1n7CI88jIm3m2xY8dvTKXkbg8X5rDM2WaPKLlRhw=;
        b=QHIZMsTxpby6bMAf1G8pY4eUME0mg++8xqhJaujLk5GKvW4HU5JKIt++fk2GhKLKIF
         m8u6+oNlizKRUD2fpdUxfLVDHhKXJsBllRSbf4Y0woGsZmZY/9l7RWvO3slgPCv8z5ba
         G8hQz+ilYdWMUoTg27GtkUKsxbTwlLLQL55PFUaSEq9naixDQeC9+cxufm2aEyqanb1j
         z9GmfY3HvZj34i6m/ZQwCqlm5D9lw4AECjhWzeGeydg0dAH9L5qJIhJYMIZ6EUgj7UYy
         gT5sBIQHtQiaFI6jGwgQXLnE8tvZKLBhA9bAPNAH3pxZ4olQ3iHM1q4mJEd2qumiOOCT
         Ic2Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797248872; x=1797853672; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=T9a4XWgHn2zAuxCxx6cPtb6Vu8hsbODU5QhccXF5fV4=;
        b=imNbSL5hXnfy7XQxgP55jItRr5NNNa3IoLlzIvcKg4UK1L4txB4rtJDh3am0Z0boRT
         QxL3ONMTqA8zRt0Eavm5hrhTzoCGRIjiam+/itcZf8oGZZEz1aGdZMEKXGNZwglV5Z+F
         l9O6M1P8ZjxCLNosG1pYyKhCYIXMXZI6UnLfO0xs3WVbAycYq6JSuG3CgW6p/ou/UFrH
         kbjQOGxWt/j0f659beZRf7CkjpRrn2u8OdhCqjypNacCVGneih+fmn/RNrDm6OI4XLc6
         bXCqtxLF4HWgiHvYXa/e/HwYtO1FFqC4GemZn0KjOpT8DFuw4krrwTyKfvdl/J0yWPa1
         U1hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797248872; x=1797853672;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T9a4XWgHn2zAuxCxx6cPtb6Vu8hsbODU5QhccXF5fV4=;
        b=vnBQIMY2v1I8u5friP35Krw9H7i9QdGtNG3Nl2Wi6IZEcK0Ij4rbCnJUah+CSiA0PO
         iArkp2mc+hRv10y0E0h38q6uptTz+RxRNBDtXiZkU02cWBZQb6KGChFP7QIZ+8Q86Mud
         p4NUjllnoODB1kHdmQJ2tQXWmCu2QVD2algj3RDB/TF7x5EbvVna5DHM+KYKHJgIRwwk
         DVPvJW1GCN5swkHY4KJYbL6W2Ns9Wl6ieLmi3Wiw7BBAD6yjcP1MeMr9Ajfq/GH0ZEAm
         CmBqbrJGESF644bqBF826az506K8rJXA25IvbWb6yWEw/le2EmppiXZT/TQQG3UY80Rt
         VVLQ==
X-Forwarded-Encrypted: i=1; AL+hErFotMDUtIcjYAAMw/Sqw81q2vP5OV/NgLWEnulXqtg/14SW5BS51bywZesMhaGg8OCBGAzLHcw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/as6/ejH9h5yKVVNj4MRO+VIic31akj6kH1en/6FML0phBk+dN
	F9hfT3c3QCw53XwPiCh7ueB751qNfMDoVB1CJT+nZqDxOtDvYPdkaFoHBBTDG19dRTL/gG200zS
	77Y3DSVSiePGdgo8zPElMr8l33UJikI/XEzvwZIE/
X-Gm-Gg: AZFdTZcoyRmvOwOGtKiRYyMu9nspVmSBlMnKFU9SKYP2mcKp/SEPGWuFkXZo7jSAVxt
	OpX4PSPKWSE/rsZfCoSxEM/BUBPdFb1rn+jn6m+EAjKM9JOjlj74N0fxEVHBTUTsyb3N/8ADh4x
	gwS/5FDbOl7c2EdJrcCdIY/gipAQNZCotyHV8WSKFlmKbM9+qIykF+ysyWLK7K5B4yGMjSy1QFn
	q98A472DVsZt6y6b+jYQn4B0m9tyIpCByB0CPt7kBS0dEaEd/YsRHevAW7ImutVK0NdNPmEHQli
	iYwe3PIsWcqVpXnervK8JqYBPaVCIlj77cQ4aE3Tv9hJuCQnL8c7L9xeyVzl/2qbITRDCYlpcNK
	WqSqZnSlwl/mIRwoYHnX99wGt0dUYJWi2JkWl5CAEJGSyPFEEaxCbbunr/0LXz0xhDdMaat1Zly
	4aWsI2ZqiOZtyy5JO0S8W3MPtXa5nvZdEa1W7IOUnSXkgohx7SnhFvjWiDXEwClEeioQfnGzE=
X-Received: by 2002:a05:7023:c9dc:20b0:15e:9126:c60f with SMTP id
 a92af1059eb24-1b621b8f8c6mr5107055c88.29.1797248871832; Mon, 14 Dec 2026
 03:47:51 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211-tls-rxlist-rmem-v5-1-eae844a31dff@certik.com> <c430ccf4-f8e5-4994-a49d-4536b8b5384c@kernel.org>
In-Reply-To: <c430ccf4-f8e5-4994-a49d-4536b8b5384c@kernel.org>
From: Kuniyuki Iwashima <kuniyu@google.com>
Date: Mon, 14 Dec 2026 03:47:37 -0800
X-Gm-Features: Aa3M54orW6iQj-rhcqjnXdXrSZvaUbbMzMQ1rSebZDnj1hJAeWEcH77hR_104QE
Message-ID: <CAAVpQUCOxsSQNjsBVkK9LfeyRavNPSVvAdGv2DfTHoi_c1bxtw@mail.gmail.com>
Subject: Re: [PATCH net v5] tls: charge decrypted records held on rx_list to
 the socket
To: Dickson Wu <dickson.wu@certik.com>
Cc: Matthieu Baerts <matttbe@kernel.org>, netdev@vger.kernel.org, 
	John Fastabend <john.fastabend@gmail.com>, Jakub Kicinski <kuba@kernel.org>, 
	Sabrina Dubroca <sd@queasysnail.net>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Neal Cardwell <ncardwell@google.com>, Vakul Garg <vakul.garg@nxp.com>, Shuah Khan <shuah@kernel.org>, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

-security

On Mon, Dec 14, 2026 at 1:54=E2=80=AFAM Matthieu Baerts <matttbe@kernel.org=
> wrote:
>
> Hi Dickson Wu,
>
> On 11/12/2026 20:07, Dickson Wu via B4 Relay wrote:
> > From: Dickson Wu <dickson.wu@certik.com>
> >
> > MSG_PEEK can leave decrypted records on rx_list after TLS has consumed
> > their encrypted TCP skbs. The cleartext skbs have no socket owner, so
> > the memory they hold is not charged to the socket, the TCP memory
> > counters or the reader's memcg. A single peek with a large length keeps
> > decrypting and pinning records while TCP reopens the window for more,
> > which can drive a global OOM that kills processes in other cgroups.
>
> (...)
>
> >  tools/testing/selftests/net/tls.c | 100 ++++++++++++++++++++
>
> It looks like the new tests are quite unstable when using a debug kernel:
>
> https://netdev.bots.linux.dev/contest.html?remote=3Dvirt-net-dbg&test=3Dt=
ls
>
> It looks like the new peek_window_update test is a borderline timing
> check: 250ms wait hit exactly the 250ms limit.
>
> Can you fix that please?

Also please do not CC security@ for a public patch.

Thanks

>
> pw-bot: cr
>
> Cheers,
> Matt
