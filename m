Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798496481;
	b=buG9pZFtJVRiwH/f5cXyPW/SdrGnAcFX7aSFPltvsyGVbCi3WHQL6voaCRiBqFNP0Ma+
	 ytvsRe8NC3/nu+8XJ2OgNQ8GV6C+0a2l3Av8djBgR/E6vjHldSHOhhrihkTyNns/frBtG
	 JjS58kwA8RpNpb+w+q8kkP+s7rrG5R/BJbAFbyD9ieGGRVdVxedrlCAGYmELSiCON26R1
	 1obfRWubngia1TRZhsPFMFs1fCrjJzu3vsLn1i8G7wEcMx18QGa/W7HZ8bVRn2jGIkmnG
	 +JMXzWK99BDdLcau8WjdC6m9fOBvfrxt3QByGJ9I3XTzqVSdtxXH+TxCNolseDXsc1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798496481;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=iX6qmcLt+NHv0nD9R/ANMWkywkTGJ8ckwqgXE2wOv3I=;
	b=zuweHySG04bbsc+noIKhJOhGIAoJ6OFRBc4m5u1cjKJ0yEpLczZcHfieaHO9BBI6mb6Q
	 DtNOalmrydE51EoOelwyCmoDxUN1YSM0mqkmsMW4Dj4h798gudt2oua/Aqpgk6PXrhMqM
	 HQzAq68Qz7BLMa19LZXBmIFfdUMU61IGEE3wxg5yEF7wEensunX0v3wv9Quip3SNuNu82
	 s9ZX2wcoFIflXTQw84h2r86Jsgr3QPmo7TdLJQrnsAGVZVu7LfCvBttCN1mlRo/0nr8sm
	 LDCpkgAG4X5p55LfaOrr9PcFSqpNwc3o5lm0AI0IZDRD5XQnFKF5/nnLnncXHwi7vjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=qEgI35sm;
	arc=none smtp.remote-ip=209.85.160.199
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C611C606A683
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 22:21:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C611C606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=qEgI35sm
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-5607a298a75so62557371cf.2
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 14:21:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798496480; x=1799101280; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iX6qmcLt+NHv0nD9R/ANMWkywkTGJ8ckwqgXE2wOv3I=;
        b=qEgI35smBJ47hFBHKRzHRErBUkmKBal6e9PgMTWeNMlSfLx8KeKj81OVhJ2BcS8eXW
         PMmlPA40VJLc0WulNWqpVTY4PtMerFHgR0FpNc04OHeKxDugd3IxkAJpx5I8SPMdpvIR
         s/0GxwzmESza59QnwrgpuTKyXXmNZSuLIM8qmrPFbPBVxMSiLz4bEM99Jw+gz00gbzCG
         9HITl+4TzWprlQ3FfFSiXoH1OumvRfWss1KJvM21xl2x2m+Tro8vy1enRL/ZaStL+Mp1
         RbtRdtNLeFhBDvVm2XRaxB0LABRgIpMvucgoGR4fykseqZW/ArMaj/Z6qlZ7x+T6alqI
         D8wQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798496480; x=1799101280;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iX6qmcLt+NHv0nD9R/ANMWkywkTGJ8ckwqgXE2wOv3I=;
        b=2Qi2202jhkZsxAClj/YYaakl7HGwv148lx7T21kjhcDGe4AtsTCk4nn33mrtaThUB4
         YAgjSvjgtStsTmlLj1BWtJq/hXf0UpeojiYWQq9+5hU/DTF3YkrGVyVAdc5wN+mpUEhq
         I8YDjeYOiLlD9L7YYPCGMzoEAM12HV1jD++cVn+fkFsFqBcMtFcJFGZxgG+KIHGzPs7z
         zq/zsn4/JVBfuph1bahlKwGQHnmPcuX7QxpdyiVuXjM6Jy1WW9Ntg5NdEdWRUTK4lo/o
         YmbzBVU6OzxEAZGtzBEi8AGFTGjz9Ew+JUoeuf2FEo7Z4xKUVwpaLZ9F0LCyudbnzQTY
         JhAw==
X-Forwarded-Encrypted: i=1; AL+hErEUQ/uoa/oZ8KvJQPUsAAE2mvJgiUXZTMv0z0Ysgamamhv+nyMZsYWu4VZL988mMNdhGvdAy8A=@vger.kernel.org
X-Gm-Message-State: AB4q+uEB5TOPOVz/w9XXJMqvS1lhNv7B9YzIEPEsRehxeQdEoVFVPsoz
	GG0D4rQeZ6oqvSN1Ui+fd/IljRmmMMjZ655xdd6Eofr4o7WlTlTX3jAJsJdlgrHBuNm+5dnklT+
	OOR4QYC+8Dw==
X-Received: from qtqk24.prod.google.com ([2002:ac8:4798:0:b0:560:6faa:7e0e])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:622a:9010:b0:560:52f3:4892
 with SMTP id d75a77b69052e-5608f4c3dedmr292159421cf.26.1798496479395; Mon, 28
 Dec 2026 14:21:19 -0800 (PST)
Date: Mon, 28 Dec 2026 17:21:18 -0500
In-Reply-To: <20261225-auxclock_v3_netnext-v1-1-c90526c21bd4@intel.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261225-auxclock_v3_netnext-v1-0-c90526c21bd4@intel.com> <20261225-auxclock_v3_netnext-v1-1-c90526c21bd4@intel.com>
Message-ID: <willemb.270d08d528564@google.com>
Subject: Re: [PATCH RFC net-next 01/10] net: skbuff: Check skb_clone() result
 in __skb_tstamp_tx()
From: Willem de Bruijn <willemb@google.com>
To: Christopher S M Hall <christopher.s.hall@intel.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Kuniyuki Iwashima <kuniyu@google.com>, John Stultz <jstultz@google.com>, 
	Thomas Gleixner <tglx@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
	Miroslav Lichvar <mlichvar@redhat.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	Jason Xing <kerneljasonxing@gmail.com>, Andrew Lunn <andrew@lunn.ch>, 
	Matthieu Baerts <matttbe@kernel.org>, Mat Martineau <martineau@kernel.org>, 
	Geliang Tang <geliang@kernel.org>, Neal Cardwell <ncardwell@google.com>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Shuah Khan <shuah@kernel.org>, netdev@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, mptcp@lists.linux.dev, 
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	Christopher S M Hall <christopher.s.hall@intel.com>
Content-Type: text/plain; charset="utf-8"

Christopher S M Hall wrote:
> In __skb_tstamp_tx(), skb_clone(orig_skb, GFP_ATOMIC) can return NULL
> under memory pressure. Commit 50749f2dd685 ("tcp/udp: Fix memleaks of
> sk and zerocopy skbs with TX timestamp.") added a call to
> skb_orphan_frags_rx() immediately after skb_clone(), ahead of the
> existing NULL check. Because skb_orphan_frags_rx() dereferences skb via
> skb_zcopy(), a failed clone triggers a NULL pointer dereference.
> 
> Check that skb is non-NULL before calling skb_orphan_frags_rx().

Are you sure? skb_zcopy handles a NULL pointer correctly, after which
skb_orphan_frags_rx returns 0;

> Fixes: 50749f2dd685 ("tcp/udp: Fix memleaks of sk and zerocopy skbs with TX timestamp.")
> Signed-off-by: Christopher S M Hall <christopher.s.hall@intel.com>
> ---
>  net/core/skbuff.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/net/core/skbuff.c b/net/core/skbuff.c
> index 5562950060c8..d1fb82f80bc1 100644
> --- a/net/core/skbuff.c
> +++ b/net/core/skbuff.c
> @@ -6200,7 +6200,7 @@ void __skb_tstamp_tx(struct sk_buff *orig_skb,
>  	} else {
>  		skb = skb_clone(orig_skb, GFP_ATOMIC);
>  
> -		if (skb_orphan_frags_rx(skb, GFP_ATOMIC)) {
> +		if (skb && skb_orphan_frags_rx(skb, GFP_ATOMIC)) {
>  			kfree_skb(skb);
>  			return;
>  		}
> 
> -- 
> 2.34.1
> 


