Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796939121;
	b=VKmivJsC1OduiNTQxtR+/MT+d3rT+a9TOnkNzZUQWKVR0VmPl3zrQ30zu0xFJIZd2oef
	 qcBvCSV7w6af0jthO0P9fTbE5pvK9UIVV/twWhT0+neTtm1WaVCfbF6UWgf9ePKo6oATW
	 Ho4rGpYk3AxPl2e/wTesofe9y55s2BWU8G4eL++w/aMreigXjZave/+E1H67nqjySFA94
	 VqXr9geLo9bhcEJKJJdn1HLT2ZupBqT3SZFSJxVrRfxFfqbeXRHEUMKPhHw8ZHesWFwD9
	 JdfCc5YTt4HJTwfNCQ4UfhLhFKLY3TVfHs5/iOYMjb0zZ61KuKqjYnOhBkW2KhxeHGQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796939121;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=iBlKgFN2OdNAvia1esOO2uPL3+NHZGr1AmXpaPNUpOA=;
	b=IXRVnnvuiX5z1WoVKkc6ttTgzDLjHqPvH1l5FJ19emqnuHAbI4NXW4+MuLV/RAQzqpyb
	 tI30MdEnLxE90cHWr3pSfHEscBrKmEiDbsNwXMK6eXCTwzHucerOVhW/n6miBYD1jEcms
	 ay3srZsXDUUKY7BkBVdOQ3Tc/QmpWOK/RWtr5ut0tNsStV/ZWjB6Ry4KMg3T6AAWW7lWd
	 p93GqSvlNfyL440A3Ch+NH3y5+Z4qSpdzgpSPDoYG7Ob7EIf6xZfrlEJLTwR6MCP1K8fJ
	 6T3ow4MFnu5wNcfkTYSO42XJ2aWdynETjWVM/ije89LJMxwLNqhQNw9cFXrMmwUx3tA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ewK56deb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22DEB606A31A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 21:45:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22DEB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ewK56deb
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6ba2bd43dd8so1181a12.1
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 13:45:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796939120; cv=none;
        d=google.com; s=arc-20260327;
        b=jseVFOH0UwvA8zGm212sqX14rb6O0YdB+rtq5YoH9GJmxuDqOO1oN/lidvkjOv1uZl
         /G84Dhihm/uti1ev/zBZ78Mbs3Qf5TEZqse4CXnqRKN3G07UKoiFFoLg04g647qnVRZ9
         YGip3Jmn4wk9otDmWsmX3ocnylkwofdbTKjTIIAx2kEU0NIPvo/HsvIE8Af5VVPnrfrp
         L0Aw5sNMhjJ3oTC8KaIPJq1/MhnB/Khnc52dI2ze+CLdenFOD8H97fYBGzC8dJ/99+PX
         4sAyFxLVbFlfn3oeiEFDCkEKtNHQ5poAEOHZOdPV79SWzJniLjoc+URQ7ayErtOcoBy4
         WabA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=iBlKgFN2OdNAvia1esOO2uPL3+NHZGr1AmXpaPNUpOA=;
        fh=bqNqghNJ5Q8EvOtr/tt9z1pkqJFhPhhlT/YETDVVwos=;
        b=BMkDHrox87L1KfwiAoeyYV6yAvjhDKpR/h+d250MsAuWFkcfBZiRyMyWx2+wDF8Th2
         qmDkxti5EOlSM5K6XUe7EYB6qxj1cR0a6nSUiU7fTH7UY9MnVX79XRWfCMxmHRitOlk8
         062XP+4Syv3eWegHTO6c0zJtW5NJmMaPFq1NQ6fahmRaY4MVwT9ibdhlsnJyD52PrUbn
         iUCWkWNW4kX1Nkz9sYYDYmb6H9oViKlKTjrXE+iPn+eItSwOUNONhZ0Zm1mNtAzG8ztq
         NgNhHRirmPeQB+c5vl8GpYQwNh/LF6mCH4JKEfE0plWj9P0adAmJ00NhqYjTh9I9VHL3
         xYqg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796939120; x=1797543920; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iBlKgFN2OdNAvia1esOO2uPL3+NHZGr1AmXpaPNUpOA=;
        b=ewK56debLJwoHloHpeGyLUwWNnKNUEmPS0UnO9d1NA6zrIRrp/WMEfz3AxEedi8rsS
         4SYHbdbA/TIftFDyUjoXxKtc747ywcy/BzKohWn+RD7SaEqEYgPsacyBW6N/+Z8DXCWx
         5YrdO0QtI+bqOie2ZDoAWRhyP1iZIng3rsEc/cOKF0H2RFlcO8DIp+Iy7v2sugdZtds5
         gFgAZiZykhErnE3Qb4/LpAlF4/rCF+ieusdO4AwAY6yEOwIz0vV9jI0OsWw15lGSyjN9
         07YcdgZjF83rUbA79kiBKQ6GRaRuU91UoOF9X6RyufeEkuecOJweFIlmpQz89FOaU4ho
         23Xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796939120; x=1797543920;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iBlKgFN2OdNAvia1esOO2uPL3+NHZGr1AmXpaPNUpOA=;
        b=SuRyWc8XHV6gKqWB+t+p3wnD0b5AK30ut0A7iOZJhnMTrenXOQ09G0nlzBaloMEdDm
         fD41F0tzwLQIUe68eNzek7u3Jnbf0WCJ59I6OTna7lJ2/uHOrubrrXTx7Jd2YLxEPFOe
         XWnGC2tZ1SoW+OE4SzWUBj1AD8RPFXYhfeOQcSY/H56AwXbR9OnBcG1plJx0olHNhx2H
         O4ZkI0UObY2O6GOJz1BucR/fvH9NO1yAHGiQ1eOZezlKZB+BuZwX3ekUVO3RVGDSawXj
         zumEWMa+pM9tWhY7CBkbLeQ4ZJyVfGoEniktY55AKy/4bZYvMZnQFGMu9GpEnJousumt
         mYUQ==
X-Forwarded-Encrypted: i=1; AL+hErEpg2Tbe9ZjX2X5TygaZn3P7eVOwpzFVjzYbI+8ak8gkKKn2K1LGPiwqGFXBRwlO76iYDKriiw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGMynMyWLj5CLQCw7hoXhc416sSyeog6dId5NW7RUHcFGr9ov9R
	6p5IytXuI9OYcElMHsEdzxKNV+zne0Ngi7atFM50RTyR5nWKkZZU9sVXWgnIxmmY+nCbmHxMb/L
	ryxiFlyyzicJvEptfUVfKEa/AtzfTTUM6enxcnGl1
X-Gm-Gg: AZFdTZcl+oHgzENjjhS/WkytPC1f53oRXoLXJxAqJzxk9BntbVMuTBwI0P9RzHff0aR
	Eq312zWU7Q75Ak0YMyntKh/aH3KnHVpF8vqpsqEXsCFlGZeRO0iX2GX9HTQK61gnmWS2xlxe5E3
	ed3hwcY/9wnf+BrwJR+o+noEm5nWQntGTSc9FQUxcY4f7UbVQzSfeNy1FyjoK/9am4B64uHZnRk
	Dgd366rf1xTUEx2SRsLLtfcpFqxUAIzYTGqAoCncd3eCKDxOv+HUJT2GsdpdVBtKPP6WNRraPQd
	r2SY/kiStM532Md6bkkV6sQsvr/LWg0GWjg2wjCzC/7nz1xzsBIVPJFUMTEISzp3vBCMJNd4i6q
	qI3SIFPRhKAScR4lAg5ypkmI9VEwIrC2xVgmecNlq57KAuTiBFDsyCE4G2gTZb6Jjk+aNG7wkhQ
	kkXjq7/csfoYO9tZiffx9wocLJ10cQ7v6qwGvyCnw+AviqWli0NsxvtS4yFDwXwFfut5UNF92JV
	q/NTKFx32P+0dt0W/U=
X-Received: by 2002:a05:6402:1a23:b0:6bb:1279:5758 with SMTP id
 4fb4d7f45d1cf-6c19e541c32mr5517a12.2.1796939119305; Thu, 10 Dec 2026 13:45:19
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
References: <20261208205520.309882-1-dimitri.daskalakis1@gmail.com> <20261208205520.309882-4-dimitri.daskalakis1@gmail.com>
In-Reply-To: <20261208205520.309882-4-dimitri.daskalakis1@gmail.com>
From: Mina Almasry <almasrymina@google.com>
Date: Thu, 10 Dec 2026 13:45:07 -0800
X-Gm-Features: Aa3M54qjgnTCrCSr1xBob-s9KUmSOez9UaOOIraHOc-FJipRgqyHBqnVkUqziQ8
Message-ID: <CAHS8izOEn0_Wqh2i1JVkKyURfoequmKWX-j3sL4XFmudioL19Q@mail.gmail.com>
Subject: Re: [PATCH net RESEND 3/4] eth: fbnic: wait for in-flight xmit in fbnic_queue_stop()
To: Dimitri Daskalakis <dimitri.daskalakis1@gmail.com>
Cc: "David S. Miller" <davem@davemloft.net>, netdev@vger.kernel.org, 
	Alexander Duyck <alexanderduyck@fb.com>, Jakub Kicinski <kuba@kernel.org>, kernel-team@meta.com, 
	Andrew Lunn <andrew+netdev@lunn.ch>, Eric Dumazet <edumazet@kernel.org>, 
	Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	=?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>, 
	Bobby Eshleman <bobbyeshleman@meta.com>, Dimitri Daskalakis <daskald@meta.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 12:55=E2=80=AFPM Dimitri Daskalakis
<dimitri.daskalakis1@gmail.com> wrote:
>
> From: Dimitri Daskalakis <daskald@meta.com>
>
> fbnic_queue_stop() stops the vector's Tx queues with netif_stop_subqueue(=
),
> which only sets the stop bit. This races with senders who are already in
> fbnic_xmit_frame().
>
> Use the new netif_disable_subqueue() helper prevent freeing rings
> while senders are still in xmit.
>
> This bug was found by AI and verified on HW.
>
> Forced by adding a 20ms delay in fbnic_tx_map() on Tx queue 5,
> binding devmem to rxq 5 under traffic:
>   before: BUG: kernel NULL pointer dereference, address: 000000000000002e
>           RIP: 0010:fbnic_clean_twq0+0xa8/0x290
>   after:  fbnic_queue_stop() waits for the in-flight xmit, no crash (10/1=
0)
>
> Fixes: da43127a8edc ("eth: fbnic: support queue ops / zero-copy Rx")
> Reviewed-by: Simon Horman <horms@kernel.org>
> Signed-off-by: Dimitri Daskalakis <daskald@meta.com>

Reviewed-by: Mina Almasry <almasrymina@google.com>
