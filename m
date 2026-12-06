Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796579876;
	b=cFa26Rnt+a8aGwwfbldQUo5yytpjE+JY7dhI13330Pvpk482raBHjPaIz0VULxbgbtF1
	 irun0I77wgPEttbjAWjHQSBW0ZAI+fzb2UJCyaoQNe5U7CReZrfWWt+KJx2zQU1Zb7csI
	 z61mnHEYoBoNbibF04U4yJ6ra0xUXnyg6K6/JHzKtPjHdBAqvTk5mvQtGqSnKF6Qg17I0
	 v4AHMdVSPBL6EyqWu6DN9fsRwoxTPqzq2uOMsixdTBrqFVZ5Gq/8p81PQ4uJNy+5F1eSK
	 IatZdLaixZ475lwHjkE/f1cXHP8aMfOmxfSdkye0M1+OMTlAX4exLNmzYXX7QmTTPrw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796579876;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=aQW7DblZaiYCg3p5cbhWk54xI8M9W1yUXMzArG8T7IM=;
	b=xu6JdExIi/f0B7VBp3bONO2lGtNtcSHndMihn5jdeYHXkQAzf74F6I3ocIebOhkclt/c
	 RV8gXqoano8vEmhF9Yo5rIh9Pd9RnbwDQqVDNfTTB+KKJWR/lqSgnyQMpSum4oPN5A9T4
	 /ppEYy4a8XjVjFR7ugMjff7DD4TIXOlN2mqfRJB2n/wnikxDAglslsd3tOygsGbuZ7NDR
	 ySmC3FSF+PggxrQXQZQ/akUHQbdBs2AjfayMhG0NOoKXu3YZhfVxY18fZcVXUFOpvlznR
	 f4ar1l47ZfLsVOwHSPACdVq3nR5lLTpToHte3JVpd6bdaNzED62tsajwJ5Kq65UGlVQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="qN/u/2KA";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.178
Received: from mail-lj1-f178.google.com (mail-lj1-f178.google.com [209.85.208.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A8E2606A321
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 17:57:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A8E2606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qN/u/2KA
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3b016e664e2so6682451fa.2
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 09:57:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796579874; cv=none;
        d=google.com; s=arc-20260327;
        b=e6jvscTv9MVLX/YxbtJUBfOzzzhfkmgvxG/dhPpLhGNaUZJ7UcPVBzXYMWHwc3CcNo
         dOc3Hz9Gq8Y52vKNWUYT1IqToxjouF7yM1bGoUaZJlQL3Pq5GrAWi0QPW+60rgofd6Na
         G0eaUhAFrKzA9yZ7co2XNRGe2AKivGtBNPUiekZAwCyJw3QiVmt5FJeT9Wkcf2U8Os8p
         k7Yye2BJTGhnqMczQX4fLGdduMdHi4HWnFS9ixayKDv1F7YfGaEK6rNFYLDiwEmuftgn
         2PBQr7ZNXSu6cDKDF9u8uMDjP703vdQzZupddGGhiBqoZw9lIlzVOUBMN6KTdqEXlba5
         yyrA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=aQW7DblZaiYCg3p5cbhWk54xI8M9W1yUXMzArG8T7IM=;
        fh=6HId4AvJ+Em0FO1foxH3M7GCS0DQfI0WX4RS4LFoRj0=;
        b=Wepzxu4TAe4Yd0rdfz5u8hC9nLbEUWHPYN1P8gDOapa3O7loIeDuTQtbNt3SnMWhSK
         zcGr/4g0txGrWxBNzsttApg//hiSQ/17XD51Yp5bItC/TOOM27h6flBo0HwG8kEwEMGF
         K2robIiG51aS5ZcJSq3ivDMLKlRkr8ztwLTiMNQ5/SBS2uqr1chlogJLvkECBXU7gvKD
         f5wzMdnoHyI4xF6gDi2zPKy2IcCDTp852RFUeCU/EgLpuBvjReMDFKuHwNE97K0ryOfL
         waeiyIcgGCH1DjYXWdLy0T2nobMUIIPcDeHPuP2RoepaXAXg/SI8EMkoY8FnfMI9EnNz
         l0Mg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796579874; x=1797184674; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aQW7DblZaiYCg3p5cbhWk54xI8M9W1yUXMzArG8T7IM=;
        b=qN/u/2KAe6Sk48023DhLrQsiuMCap0gC7dZ7sk6X0EJ0l7nQ3sY5wgp1bQW3oohXxr
         PQnYfJ0F5rROl9qlc0b1vXu71HYzICeS6uKSM+Dao7o6AGX9pHQpfIwXBzn0zysX51u8
         dTXIufjrQJWbetZ0YWmDrg+Mi+PcqeO0w9MISnX2vIG5EJJcJwG52j3c9b1jdvN70xW5
         m116zrldfioFbfGquL5P3sF3o98sdbPHGYFKlsf79Gwo+yZXuocFYN78QPEj02yr1nAe
         J2WIEh76OC/62GPh6HVkKQdRKT1rGX0M1brjQSZ0WjvL1Bu3Gtlb3I+m4EKrFOrWoL65
         mQGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796579874; x=1797184674;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aQW7DblZaiYCg3p5cbhWk54xI8M9W1yUXMzArG8T7IM=;
        b=lzkJYdRi9IZA/r/rooI1jF7BSvnjCVyMfVRzS6d4kJANPLyT86KNW9ZUcWmtbURswC
         gMf1w/sL/rBDN1m6Ud29feoAi7l+Tt0YzFhGk0GvB1Et/T9I6PVWAOnRDgR1lqQumcQG
         DQJNyhth9LUCQCP7K0xoVWKX4Q5pxWJBPmhhPqk2Bciwi7ofYd+inzmN7dlyubQzMjxV
         BB4H6GFuJm/Fpwum5AWkwTfcfbpj8Z1zejd/77RP7HaXGVuUJSa30ybsM+PJcHNN7GBu
         ga9BlGCM3vQHBVaQRuen+TfS3AsoK/JjFIK1gM2qLaTOjnmzAOkSkrPnYfdOsI15w1wu
         X6Zg==
X-Gm-Message-State: AB4q+uGz4S8/KjXVJL1WyQbMikSi+WrbUjbBNid09XRl8RGYUAzRhoh+
	V2V3sQwrXOYg/UZ651OidSbyOEJ+mwzzgEHUFTzsc3Ul5KdUH3Su97I+T8Wv67PpdYPr4PRbDt9
	qQdnC26YIwkR5RYFj+IePwhJod7n4ZujkPA==
X-Gm-Gg: AZFdTZegxr0uqLxwStvDqR2sUiIzBT2+qC1zPzqlwjIoH9gbG1c/cDAIqIEJwzfUixV
	3gOJzl1delC6867L9ZC0M24YTnW/L5hfkp8DQBQC8V/wZOgPptrO9L0xNmRg2jDqSZspKajCWhK
	369wDCEnEQ/83JGhuLRHcViA3S9CBv0Spx2A+brVp3URs01UhRZq9k099vdRUH2oHcA75oGwEvU
	ieJbhd8ECx9oDDNfcMd9q6QU6fs0NOBKxzkG1pMCrJ9e7ddKi5+2dP7v+bdsWDvYSxlRlaj7bGf
	K0W3UDR4siTpRuifpRoJokRNungq/KExHD4iPXrx38x5BbXX+1z/egV7KoOLqOAmCFwp3hDMrbY
	3MymAwJetZGVPvreeN6V3iQ64LG/ATILX5RWEcWbaVjNKQ0YGTIfKKz9f6A8i8NuZ2ee3pqf9Si
	9s8pa8odo62ZWVIlzyZdjVSEy4257hUUJZg/s8lvRj8n+FRGDTVrAx
X-Received: by 2002:a05:651c:1550:b0:3aa:e460:a1e with SMTP id
 38308e7fff4ca-3b0043a4123mr20873791fa.8.1796579873507; Sun, 06 Dec 2026
 09:57:53 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206174843.34371-1-tomasz.figa@gmail.com> <179657960712.3307.14196001563223534204@kernel.org>
In-Reply-To: <179657960712.3307.14196001563223534204@kernel.org>
From: Tomasz Figa <tomasz.figa@gmail.com>
Date: Mon, 7 Dec 2026 02:57:36 +0900
X-Gm-Features: Aa3M54pNu1rnBXbtS6yI3hoGot3gd-BehGDR0aT9vOUOaZBNMiD-Dafy-dvHOVY
Message-ID: <CA+Ln22GyeLNnuP6R4OoHoeUBWBvZmb5BZ9iq5DrNJf_KYJzj=w@mail.gmail.com>
Subject: Re: [PATCH] net: dsa: qca8k: Fix EEE_CTRL_LPI_EN bit definition
To: netdev-bot+sinfo@kernel.org
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Christian Marangi <ansuelsmth@gmail.com>, Andrew Lunn <andrew@lunn.ch>, 
	Vladimir Oltean <olteanv@gmail.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

2026=E5=B9=B412=E6=9C=887=E6=97=A5(=E6=9C=88) 2:53 <netdev-bot+sinfo@kernel=
.org>:
>
> Hi!
>
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
>
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.

I was investigating random link drops on my R7800 and stumbled upon
this (likely) typo. It wasn't critical for my problem in the end; in
my environment, EEE was just unstable, so I had to fully disable it.
However, for setups where EEE is desirable, this bug prevents the TX
LPI from being enabled/disabled properly.

Best,
Tomasz

>
> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
>
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.
> --
> The evaluation is done by an LLM so it may be wrong, if you think
> that is the case please reply and explain.
