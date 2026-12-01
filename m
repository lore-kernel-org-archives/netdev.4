Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796093830;
	b=Z46JZ8XNUh5SK9v4Z0IT4NivNTBMvofG9hdZuoK6pFj8+oy86h20ZthBsdoaeLcgjBXN
	 FUULh7gtdKVTztpBkJnbInFy0Lf3kPD/szvQDPfnTmwIbmgFqTEWXFDJs3qJhYBctTsOf
	 njAutzeaeqle8ieb+6qkQuEWt5TQpm/+e1GKp43qDm8P48t3c32R1V6BQ/CsMfGadntGO
	 XKmQI60Gtm4TTW13zc4zgYXNJobBIjOZ6bfKgH7JbKlk/L/mArE1OJzmGwwAUX/pjDBqd
	 J4Kn3OjlIZuRMMAuA3yyXlVvosOpLq2lt37ALyna8uJhqETtwXmvrt1yfZKs0/txq4w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796093830;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=doR3v1aR8qdLcspSbr+mWAizDo7OWmoPaRZ+X7UkHLU=;
	b=TVMIWXmITd49NWF5psZfyBFqmGpKOjDfYEArtPX7T5RWV+WSe/UmKlxSSopIJV7z3m8M
	 hgRuEG+uN8la5ZNp2PS8HiuMaDn+UBlkmV6CX/1Y3SYxXE48TqoFpk1dRxEB9mUPRo508
	 IdXRUoVPbrqfWZR5Vaplpb8QD/N87+Qg/OfXWyKNnkbPkqr4QFDOmEm8X/I/HZeMzCiKr
	 UwlIHg6CMDjdJIDDWnRZhc1yLp/QmifaQvX7wJFQYl9qXIdMQe7i9M3dK70LRXc/JrWk/
	 5i5EATbrLE39vFCCuIHgWliGvSXPQWgtWooawXb06MQRq3CyActPK85x5e/ML+VccsA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wNphWPz2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.49
Received: from mail-lf1-f49.google.com (mail-lf1-f49.google.com [209.85.167.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46F09606A335
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 02:57:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46F09606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wNphWPz2
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5c14f3dab66so10772015e87.0
        for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 18:57:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796093828; cv=none;
        d=google.com; s=arc-20260327;
        b=qyFDZVeD0+F3QFFFL+Wo2Jt4uS5/VT3QpQFbJlC0M+4cBXRbspH/LmOVNjhl1y9akw
         4e96y2HgIOEJ7u32m5wbTOaw4U6Wtma+uJ8I6wl2HWFh2aHApxS2hmmds46sCNzlU0d/
         BA7oGw2Fgy4dOkIaQcpJ2vb549n9jqw1Wux41S8vn/ULRkaWUQneJPzI1/ApwW48+U9l
         xxmDzoOCfzPqX52WJG9AMy++GExvknPxOV40A/JGRxfptTBBkSkTU4n9MvLhupgiapoB
         xgpNqsss3daNQQSfCUsOWcdNpcT1KYQ/YRv6tDRS7ReulJnga/ab0iZPlsUAwIZEqPkc
         mNuw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=doR3v1aR8qdLcspSbr+mWAizDo7OWmoPaRZ+X7UkHLU=;
        fh=z5VLQvAn4UcEg+bwfp9zd+uRZvhiyv52O9waE58iixA=;
        b=XTMCxuEgzuSE5+ttH5+2pf+26Bj7EZa8om1MZWRXApmkc56P8rJLpw7PlVLerMOAK4
         V3IErnifb4boZpoptNA338vW7mAcXffAU4dnslKvhedn4AKrkVTETbGMIS+NCDqyt6TX
         fOaR4TXXHj0a9/31Tk2bovgB0LXGjm34PG9X2TKTGj9jFRlqE0lsveZp9Kyjw4yG1fGq
         meoh7iCA1M30QVo0RS5NHzPaLN1QOrw8nApSIgIr/6PVDq+5DQPL7HCA2xE0G2MXXqV4
         Us7BU0gaQXF72TeWi0v9WdYrNoJ3ZrBwxksE/0gr99UymH8woaFw+BuYWJCE3QN5Q15X
         yC+Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796093828; x=1796698628; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=doR3v1aR8qdLcspSbr+mWAizDo7OWmoPaRZ+X7UkHLU=;
        b=wNphWPz2XnUQqGH8jqSo/tXud0bU1sjTgemU9vylfL/TrD0dKxb9jxVT/aa/8h0M9c
         zwjHykebNgHwotyFxM11HmnfddfzspQFtfAyM20URSrWl8ls7txYdlvvJdkomH7qPey9
         6WBViEqi7dUOOVnH5J4YL7bJRr9+Ru0+DmFii1c1iw/+mwCZFwGDRFMLgbNIpEiqN8rM
         QwCHZpNhA8KBbdBVex7upDXooqux04rbCY0K7WzZ4dty9lMeEAwgKA2ZRDj9aM882dBA
         lEWr4om6Bo3jsc7nwFw6CkYeR701MVePrgnyx8ZDIO9J08D05G93AdObthxe5I2hMGp1
         /7Bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796093828; x=1796698628;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=doR3v1aR8qdLcspSbr+mWAizDo7OWmoPaRZ+X7UkHLU=;
        b=O5nzp7hJM0yVeKttMZfpIf6GDSBthgxFYVg8cHe+2nyC65RNGOjyLG2mI4PZDP2PMh
         HiO/My9GVNpN6gwuxv8DhL+4kWbafxK1DNP0yz7RqU5xGlnY4jlmyMS+WGXAXOOV5U2C
         E32j7vxNy+NpD/adQRWtLrsBm4SfPF76oNDhd/2CqsJwcehCwW1lhiTS+1ixu2KvE+eQ
         l3ODS/aqmsHMqzuJvaileC5O9A0Zrf00He8M2+o0s0a4nms9+aOflMTju8iRWj9ZTaSs
         vrhRaKs8BZbrO5WEPbzmk+B6iD8NNaleDqIrPZKFXld+hXMY5AAjtuJdPbbkkJAN7kY4
         BPew==
X-Forwarded-Encrypted: i=1; AL+hErFqEoDxTbRZzX3QzCZv1haFZOju2OatovzC5XwU4436ytHyK+OBvCdPf/dmG8/cTXN5GsXWSdM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/rEwVqwCZT2SrSs17Ev6k2E+b9kBLPBcXwKuwdFkKJ3PuJwSHt
	8vGYrSkT6KeshqmTNzf9t9uskUkkKDFm3U5Ttss8WkP/MSBi3nS8QChwNmDwxsD5WNLkUIs1mnu
	nWjE7z5zuFEdClVEcyUdeBv04FiEnJeI=
X-Gm-Gg: AZFdTZdn33Xef6qUCmvw5xZ+sZG9DqaWAvpLwrYdL+A8WB775kxKF1pwpF/hoOBaPL3
	4KB2WtinSFD0REa4lQkeVLkK/e38Xd8wJrKwa3KHQg8pfSwCIWgDD1aLkdoAYl4j0LqLVxUZwb5
	6BPezXcOMFjlZnmWgWj/276ihbVA1bNGKAU7xrSAwr01znyw5qCppTBtKMBuIdo0w5ORzyZj3gS
	QOUeoGch1WBqvlv+sVz3Tx61HmSxJqm4w+kPYB1Nx/zkBr482gMaoTWqlgLJ9Wt3DVK4Ep9elce
	iZD0oHIieF/LUc98mazhQZo2yAzf1rgbcB+xcWsruY6zLwUHQvj3hGu9TAGfBKjBLziJLzwPqX2
	M15SYqX/lvol15rJWBXDBTLPBC6pU5VtAjJ9WFYfbeIqA1BB8/sXkaIQlmqAxApSNYO9gTXCY+G
	I3T3GS9xZZdEXKNr5oXTyoldQkpeOW0vczoIh7Vy3/+usUUkE7gk4=
X-Received: by 2002:a05:6512:158b:b0:5c1:5b12:1f87 with SMTP id
 2adb3069b0e04-5c1bc8f4c81mr9211473e87.26.1796093828181; Mon, 30 Nov 2026
 18:57:08 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129111056.11124-1-kerneljasonxing@gmail.com>
 <20261129111056.11124-3-kerneljasonxing@gmail.com> <87tskyyu3b.fsf@all.your.base.are.belong.to.us>
In-Reply-To: <87tskyyu3b.fsf@all.your.base.are.belong.to.us>
From: Jason Xing <kerneljasonxing@gmail.com>
Date: Tue, 1 Dec 2026 10:56:30 +0800
X-Gm-Features: Aa3M54rDOen2bcR2ZqCHNOyOjXX7ps1WGDsKWIreZ51ziqr3q_Ugd1UFcUJ130w
Message-ID: <CAL+tcoDPcWeawPzgRpKepGLa5d8-CXtPRkKED4-yUXTzHKtvkw@mail.gmail.com>
Subject: Re: [PATCH net v3 2/2] xsk: fill in header offsets for TX checksum offload
To: =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
Cc: willemb@google.com, magnus.karlsson@intel.com, 
	maciej.fijalkowski@intel.com, sdf@fomichev.me, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, 
	netdev@vger.kernel.org, bpf@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 3:53=E2=80=AFAM Bj=C3=B6rn T=C3=B6pel <bjorn@kernel.=
org> wrote:
...
> > +     skb->protocol =3D eth->h_proto;
> > +     skb_set_network_header(skb, nhoff);
> > +     skb_set_transport_header(skb, skb_checksum_start_offset(skb));
>
> I think you can drop skb_set_transport_header(). The core does it in
> validate_xmit_skb().

Actually, no. validate_xmit_skb() calls
netif_skb_features()->ice_features_check()->skb_network_header_len()
(which uses transport_header to compute) first, then
skb_set_transport_header(). So if we remove this one, ICE driver will
run into trouble.

While trying to fix this bug, I found the contract between the core
stack and drivers is a bit hard to read. There are so many cases to
consider carefully before getting my hands on it.

Thanks,
Jason
