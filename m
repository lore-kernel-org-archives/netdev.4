Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796409119;
	b=eTpXpOsaLVjIF/WsIip7JvdpfCJfBbhc+HFeV8tSQFrSWYs/frnsKdZzX6LeDoEuiEQ/
	 eWILsKLzr6Wx8l9mKYIsfLZICN3TF6sBR4okZ3o4apHuvRiQ6RQvGvxKtlx/xB2VVLmqM
	 QJZctpRFdI6jHHYoKAEYcCcJtTCohvlKDPpowrqzT5V0sLEGZ9m8UI4qTIHlW2TO8NcDV
	 5Psge8b2eOdW65BqMOq61wvyPgmhOB/Cijo7dc4VivlYfrEvak7GbPIXELBtA4pjGZ55a
	 qkoNJRz7Uh/M3/NDQpFJFnMWqkEolQozAOQe8QmHK+7X1VYq/JZxFCNRiXcwRO3SpBg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796409119;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=9Tizak8JSe2VCE/NJaN3RIzod17IIZYXX9oDX4GIhEo=;
	b=QrK5hLU1qYg6l9fajQCU+0y/NQyj4Q/0l+FG5HssuqqXf27tD7HC2EzxDvvqyBkuDiAj
	 JG3YbviRNAAAkINO4tMhVN5sypkOqyN5JQ3U1IPj5+gHipw8zaHRSbjKP0MvNV8ZR+IZG
	 pg3kFGPQEPTT+QFKLJn83JF/7awITNwpX3Hs4DCYkJa1cgwKAP2xsgDQwghI8F7XIMPxF
	 AVems8+3aPH73zqKqCohDvnBOk2DHmmoLIX92GovqdZo8+fZ96epKJ7jj/a9XNyCZPXBq
	 fCAVcIMNyEFXOp8h2wQXyDSNRVM38hPWY+lMLZhOnZrhjHSw+XnKMSK4l2aoq6g2zcg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=B9z3gmz4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94770606A32D
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 18:31:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94770606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=B9z3gmz4
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6ba2bd43dd8so607a12.1
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 10:31:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796409118; cv=none;
        d=google.com; s=arc-20260327;
        b=ZbXSA9knoEqu1qEm5m/BZ/ohVjOBj3mOfERhLMDksrPzTDSep6YAG1KcGjkKd1Vt7i
         wHCL96kkaoFaI2iffWIxv0dXBMbL6WJ8WGVrN6R7EWGLyG+nX2kr+1M3uNLNzRlHCpfH
         KuUILFT1dwU2lLT9hGzVOFRzu9I3ch/owMTQ/+1s5c+5v/EQWxXwRUEa9R0F/nYmsHxJ
         VySGl7cGpkpS0i/WLDjCmgnzD5dBwidUdyTu5DZzd/Yqjg4JsQE5m/GH9i5qmZvFKs9J
         Laq7FmtHsCjP8VLQo39Ce1SwHGxDoukrb7bWZm4o7DtMw7wLpj0FpBsy1nvUszq3xf7u
         poTA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9Tizak8JSe2VCE/NJaN3RIzod17IIZYXX9oDX4GIhEo=;
        fh=11bw4lRRNZ9t72EeX5ACafCpgbysXkIgLqkBoNJtylc=;
        b=RNHNcSJfdN1Dmc1XEvYtc5HvYD3Oeg41ynyOQL17KxwD3YFT3Fcp0WBi/KbdJGZbFP
         PYZOJE7XrAaPjIoraO74BOopOiEz63PHtdamScNEKaWW5QLv+nmJPTAIAicbvKUlcaGc
         lRK6iHx09FfYE2U8jWELr1A9AETTm011C9jg9uSU9nKxr0rU4hqHzx7qnWu/7RyXGxet
         WoA2bahPqW5AnGQhqeV7WB2wPPcviWQtbZdlwt6b7XmY0ygGDCeqyra8tXhOGpAHvHOV
         XPSmnbzDoyrFvG5AhDZS1ymPC8mZ7LKpLGU1Bkmt1epfQllCLigdQ3TdefgzFIC5UGJE
         2e8g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796409118; x=1797013918; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9Tizak8JSe2VCE/NJaN3RIzod17IIZYXX9oDX4GIhEo=;
        b=B9z3gmz4vQMr48J+bPc/g5j3f6IVcVAXTreiCgPliXHMfsTpf0bgBW23hSTmd6AIbN
         U2Xxb8aOSx6KmJGeXBVkncUd7V/NqCbXxWvShV1BwNH3WqK2G9cTu82CgensybVfK4U0
         /n0IPYOkwZcefVo7UqqCMi/8ocq6v1J0HnFoCnialoLIUPE31EQPuQQ6lLj9xOS2Tbho
         a9BmujBYn2Rj4ILTDGFAO4laeo+n/8L5hNSa0DYpcCt+eB8xmI5EK0CuBckCMznNKmBV
         tuPVAjZ8M3KZNisrRGGsfhYRXZe2V7MwndMsrgS8igojGWeSVbgEmK/VnTwYyj6WKwu5
         3RhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796409118; x=1797013918;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9Tizak8JSe2VCE/NJaN3RIzod17IIZYXX9oDX4GIhEo=;
        b=Fk96Hw53nm33RMinSo6A2XwtpnPOQ06OZ7x1GVgbbgPNIoF/cHWQGE1Wp3eC4NLOpN
         nW7aTROSnsPsyCmgxdBnH+yoLqdJc1ekWsxcvX2UjiD+KvBkjB/OxszjiSTMNwAvECfv
         bsbZQC82xhgcNt9O4449B3Og838mCQX7+dA9zPlQd0wMaKAWZfRyZHMDuEFavk0v211o
         /ZdNJVSTqfBWn9AMk5sC3xhhzYMKzutIh1hy4WM+NLVPLgFmo/drAEeWDrQoscnwK16g
         KljM2zlQdlgUlI2u2gvmC4NXBYDnH2+TgbwqaCOZZcJ31PWH4w/bswkjYfTKAHul7x8/
         Cn2g==
X-Gm-Message-State: APuU4Z+3bVkDqonOHhFiNWAT2svGtqcJ3mYa7NTNfLiUgcBF6W33LPOl
	vqltOtmJ+/8N1TU4GfKkFmwwJkzG8NRKVDe+phSgMr/FomydJocSgvlqOfDq9YC43QFRPCuwhUH
	W3ZARSqpfDZ2912X22TqIOL0RlKHE9etdA+g/A7Ie
X-Gm-Gg: AZFdTZczLn9/CG9EiJA0F7mLY2Bqb9r8DjkfV5o7DOqME5FOMfN+55vxLFFvVhmmWBY
	S/v6ZdedQRNAVVi69cFFwdsEBo00hbkcP0nET2DWW4TWaARFJcnsXElrRm6CMGh00SH9qT3+lJH
	n3KkyRmEqeQjSSOyXKmSJLspPD302DNdYC01BTYnz09TqooloLqFmuV4N3WsWO6I1HD5cRJ4KXz
	f5dC8Bjo691U9St6krJEmN71JsJjw7NR/OTZRlf0yAGoAo7Z1pD1kXXrzSvckLra8XsOnmkBrkG
	QGCLGMjubGVLviaNDJWXJGiYXOCKTIbWiY/5i+Mhe9L+VlmHISCxtQR/Q776G6+COsZcewBKdJ5
	7HlIrNYiLoYENyguJeClazn6wVRGY3C56swiB31xBTxn64NGxSBUjxMh3+laLqUOdaUoZ6B8JEs
	6jxF8zy+FcihWJ8bLGby5Dg2+4yiYInHJ3uhlK5XzJ4jZA+CI=
X-Received: by 2002:a05:6402:42c6:b0:6bb:1279:5758 with SMTP id
 4fb4d7f45d1cf-6bcd91bc719mr2241a12.2.1796409117533; Fri, 04 Dec 2026 10:31:57
 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796329894.git.tavip@google.com> <41de63c5230452217a068a60a554a4d50b6ce616.1796329894.git.tavip@google.com>
In-Reply-To: <41de63c5230452217a068a60a554a4d50b6ce616.1796329894.git.tavip@google.com>
From: Mina Almasry <almasrymina@google.com>
Date: Fri, 4 Dec 2026 10:31:45 -0800
X-Gm-Features: Aa3M54pOmonjaVeAiLCHMYRdWm2PT0TwfU7LWj2oJFBSqsRmwbigNYVS0FNVges
Message-ID: <CAHS8izPfPD1y5Ngiaj2aroZM=POcVe2RY9UyJS9xaXteTojkww@mail.gmail.com>
Subject: Re: [PATCH net 01/10] net: gro: free skb on napi_frags_skb() header
 pull failure
To: Octavian Purdila <tavip@google.com>
Cc: netdev@vger.kernel.org, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, Neal Cardwell <ncardwell@google.com>, 
	Kuniyuki Iwashima <kuniyu@google.com>, David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>, 
	John Fastabend <john.fastabend@gmail.com>, Jakub Sitnicki <jakub@cloudflare.com>, 
	Jiayuan Chen <jiayuan.chen@linux.dev>, Sabrina Dubroca <sd@queasysnail.net>, 
	Shuah Khan <shuah@kernel.org>, Stanislav Fomichev <sdf@fomichev.me>, Kaiyuan Zhang <kaiyuanz@google.com>, 
	Ilias Apalodimas <ilias.apalodimas@linaro.org>, Jesper Dangaard Brouer <hawk@kernel.org>, 
	Matteo Croce <mcroce@microsoft.com>, Herbert Xu <herbert@gondor.apana.org.au>, 
	Edward Cree <ecree.xilinx@gmail.com>, bpf@vger.kernel.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 1:09=E2=80=AFPM Octavian Purdila <tavip@google.com> =
wrote:
>
> When skb_gro_header_slow() fails to pull the Ethernet header in
> napi_frags_skb() (for instance on an unreadable net_iov fragment without
> a linear header, or a short/malformed packet), the skb still has its
> attached fragments (nr_frags > 0, data_len > 0). Calling napi_reuse_skb()
> on this error path caches the dirty skb back onto napi->skb without
> releasing or clearing its fragments, leaking attached fragments and
> corrupting length metadata for the next napi_get_frags() call. In
> addition, napi_gro_frags() passes the resulting NULL skb straight into
> trace_napi_gro_frags_entry() and dev_gro_receive(), dereferencing a NULL
> pointer.
>
> Free the skb with kfree_skb() in napi_frags_skb() on header-pull failure
> so attached fragments are released cleanly with their original recycling
> state intact, and return GRO_CONSUMED in napi_gro_frags() when
> napi_frags_skb() returns NULL.
>
> This issue was found by code inspection while developing per-socket
> devmem RX and reproduced and verified with the accompanying net_test
> KUnit tests.
>
> Fixes: f55720680080 ("gro: Fix page ref count for skbs freed normally")
> Fixes: 1d11fa696733 ("net-gro: remove GRO_DROP")
> Assisted-by: LLM
> Signed-off-by: Octavian Purdila <tavip@google.com>

Reviewed-by: Mina Almasry <almasrymina@google.com>

--=20
Thanks,
Mina
