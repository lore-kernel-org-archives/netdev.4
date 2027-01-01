Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798814272;
	b=ej4pTysXYf+PYX4yPx0Pvap8JDlM1ReENGhStOxqXCYxI+U1qgt7tAZQTquEgRwoHlGM
	 OneR9kpIwqVUCHRrPgI9Ke2n1IE/YdUy5aaqK/rsQsHtNjq6tBZy9+fgrLXhaEWpJiVQU
	 vPfv/H/fBtc4em5p3b3kzw4g309lUYGxwjGsqo5Mpb6dKeDr+Xrvj/a6oleqd0OvV/iVF
	 IOYrj+HYGY/pFVXAZcaZl3RsDtIYjhVz2myS9JFao98ydGArPItdkzdsI0WM3/0kmJhm9
	 lfOvRLsDvg15IgE8aqeAaNTFo0oXFmpdalywou5C5fYeB3G7rAb6orFuW6/hDifB87A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798814272;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oaLDaMm1CXWxvBpglgGjigqMIBxeVoajaMU8sjLSyqU=;
	b=0Dttg5sZqIfscdLDSjK3gqude/lD3OWd8Xi5vAMZobIyVFjGB+e7pw2mfNGOZ3bYhO0D
	 VU8yW9mmt5WFhpWCFdexAe+7GC7pxWj/VyAv8austIYnQbtmGuiDDiKFm5qJqSWWntmap
	 baH4DA5yNZ2xOFGjccnf65TTMZqeCEYMpUN+mPTAQi6+KRjhO2C12tC+TaVrJ7vFRLgVG
	 j+CmWgPILNIMK/vp0mpFO1uZJIskONzq4N2TSw545Y4xFvS0LcrvK9vzP+kTvVgYgb4m9
	 rUqEar5PkrAk2xATVecb5Otx3U5OQsq7Yx2GrCVxVkvwpeoE2BEyvEUjboSVW2315eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ibjYcxOj;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2DE6606A683
	for <netdev@vger.kernel.org>; Fri,  1 Jan 2027 14:37:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2DE6606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ibjYcxOj
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f74b3a1c2bso59466925ad.1
        for <netdev@vger.kernel.org>; Fri, 01 Jan 2027 06:37:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798814271; x=1799419071; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oaLDaMm1CXWxvBpglgGjigqMIBxeVoajaMU8sjLSyqU=;
        b=ibjYcxOjdcfQQgAx+kA1OF/3SLtQSkZRCzd+LN0EeLAlb4q5fxV77h76DYBh1LK14L
         agrQelbZipE/LIICm87+9Ujz7HhHqFdI5CVwT6KmyyXUYmjIC3ZimxXQEQ73nuUd8r7e
         Y2g+4Onz13HF8SDsRabGUy/t0TwyEtc+iq0ngJzJw3LrP9ymS1aY7neoiMKISfshDOSA
         FB1IUCrOL17EU4gUL1TMHbIQsjXmW7VhROTXAMO99oU3XyXg1C5oY/usT+YQr1oQaww+
         bxayJ+ytXLLFgmX6f8rPKa5CAvHWIebQTy1zuRYPhhB/OqGUXP9utFozvdMwYfKlN93d
         QdvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798814271; x=1799419071;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oaLDaMm1CXWxvBpglgGjigqMIBxeVoajaMU8sjLSyqU=;
        b=zy0zkJ5KZ4x7ow/dBmuiQ60KAsp18AWqdoSq9rrc+fT4Cf9tPvDu8nNEQ/3ODEkuR7
         q4l57W/R/y0MxkkikfU61cMxu9UCr8CX0i3wl+qf2LhEV/s0+JbOInTPKt3tgEE0DAHW
         RVmkAoEqi3QOqBP3XYedQWXco6SN9gm48sC9/sbgb9zNpwXDX01oHMcy/1d30+jpMDJ3
         wa3snJ/Pah8JQPragNcKoezkqqc65iwpVu9e/56cpyA3aD1VudYHM5RfnAdlMnzHns9c
         GFNuj9XYFi7bkviMIxgU1TnUwtIJmEZJa2cNV5JNfrybn7jfxAVfNYijp1pdB1y3PljV
         B9eQ==
X-Forwarded-Encrypted: i=1; AL+hErGhw2FKLLvKLz0g67l0UjDq8eNc62AF6FidVn8XRa7pHJL9FToCPJKQnQbjmcx+ZP5xXrFBNN4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFaoyGhhhRGafCAXUs7MiI+Lm36B3Z6bA2MKw1v0IHADqxYFOaB
	nRsz/m5yZE7G+UQK/lg9tFL4L6tXupKla9BG5K8d3Nfgy1cg/xla9HhoslN0SuPv
X-Gm-Gg: AZFdTZf65q/vH115XmwkULNRcjgGQewUE5SumwSCv0/K2z07x4qB35Pv8c8E0uCL2PC
	0fivP7v5kOLIv3GkSSVyem/rnDvUZRM9/TXqKc1AAYhgVaBdfKB7D0IfudsW+MPX+FVG8drJf6O
	rRKZqdumU90DMcKC4jKaFcFty4eJ6IS0NSjzHQ42PlsErTWOYixkkbp7qE4Rdc4H8xJuXzkjeq9
	rVIIFQo2E5sGYoOBBsJrXQ+vByrhD7pNoeCyXFLoFU4DrxdhQj2LfMOcelnqtyFU4kHwdNIcHMG
	6kK+8JX8PZDNTB/obCQhr1k5M30heVNpI8Apze4pVM9/G0YPb/gXCPjAfkdPTRBl96cWPisht8q
	9bAdzEmXxfCRCSAtnkKzyZF5GBcwSdYxfYBWo5BPG+8VtSJRv4XyyyRzEl02jVF/b1TAJw8sxy6
	0Dt2M5S2OM94It2YjSMGJ31RsLn5iFLV5A/061WHVIaAUPKf6Vm5kRO+5qXS4tDt+plzzB79WoZ
	3E4VIjRwpsGk2B5XfmcrXzbIT6Xo+rTy0qtXVk3RItKVEUV0Ib+39qO6+klsNVBYU5SFnTl/htU
	JLiPL2HUUQwfj/Xwc7I6zvWFdCq+Ns+oh2oyyYbf1LUBmXy7UbgVotRCzQqVKMje
X-Received: by 2002:a17:90b:4b89:b0:3bb:aac9:f8ad with SMTP id 98e67ed59e1d1-3bbbaf8e6admr26181309a91.7.1798814271163;
        Fri, 01 Jan 2027 06:37:51 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbe762eb75sm23664530a91.3.2027.01.01.06.37.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 06:37:50 -0800 (PST)
From: Minjun Choi <sbfmt06@gmail.com>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>
Cc: Sabrina Dubroca <sd@queasysnail.net>,
	Bruno Produit <bruno.produit@trailofbits.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev
Subject: Re: [PATCH ipsec] xfrm: espintcp: fix use-after-free of pages in espintcp_sendmsg()
Date: Fri,  1 Jan 2027 23:37:43 +0900
Message-ID: <20270101143743.496-1-sbfmt06@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <20261229015114.84-1-sbfmt06@gmail.com>
References: <20261229015114.84-1-sbfmt06@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Tue, Dec 29, 2026 at 10:51:14AM +0900, Minjun Choi wrote:
> xfrm: espintcp: fix use-after-free of pages in espintcp_sendmsg()

Please ignore this patch. It is for the same bug as Bruno Produit's patch
"xfrm: espintcp: reserve partial message during allocation", which was
posted first:
https://lore.kernel.org/netdev/20261002102447.148835-1-bruno.produit@trailofbits.com/

That one is not in ipsec.git yet. Sorry for the noise, I had missed it.

Thanks,
Minjun
