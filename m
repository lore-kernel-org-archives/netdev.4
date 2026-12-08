Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796755259;
	b=3ODn++OKmZ0r8e5mom+VcJ18gndg/8WeTUznSwc4r157eDzHFjUM6j8EG1TSPk91ELMo
	 FQ7/TgWXiAtuiaEooiwvaTiDy0BzrPVWMo4MSA+q/GCNRUNAG3udcD4HE+/hQ2PPzRhQu
	 6K/OzHRd9XQ7xnA147RzUXRdzKw5V7wEfFwxXTtonxOVeI/oZQ706Swn6SLIdH1Q/xPsJ
	 noB6In55eHyJCNcYWI3wP2KIQVUfwLLr+zvi/ycv0zoEg5WGcqyL2710F010Te2su5bOZ
	 3KonDCX1CzdHi1qJwTLZecib1G0YjK/U7CbWrEhvcM9Pu0yRN4X0BYQtjLu6x25ngxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796755259;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:Mail-Followup-To:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=+Wjn8kyvVoeUwaAVLbTDePkGvCVYbwBzL/KGXZZ018E=;
	b=tfgWghu4L0cHcZzF15Y4vLgjOzv0OKNAnylBnzNRPQeZyBeNkug8vCZ43n8LgeZKkoas
	 GUf9bheKc1AcJ//iQ5h7HP2ciSkNNd+6+zxkdboTnNjOksZzu14mPq0MmOjGG5aFMOuyM
	 Q5sneNh6tK4dMmagRxnzUDLMOzjUqO89Zo4EbYh9Vsr/BRafEkZUWJY1iMLtKg+LAU+7E
	 3YLE0QUgeOQ74tkI3EQ0wZ14mXdXwqeF+sqD1fzwcsYesGMEZdPJRIaCpUt3renjETlJS
	 ZByvbWmvprRXNydVtZ0oTDz1xZj02xq8pBzMspHh8n5KWRRYM1D3ds/4NL2P0BzEthQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dama.to;
	spf=none smtp.mailfrom=dama.to;
	dkim=pass header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=VfigXU09;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07527606A31D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 18:40:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07527606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dama.to
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=dama.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=VfigXU09
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b41188c8b9so92685a91.0
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 10:40:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dama-to.20260707.gappssmtp.com; s=20260707; t=1796755258; x=1797360058; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+Wjn8kyvVoeUwaAVLbTDePkGvCVYbwBzL/KGXZZ018E=;
        b=VfigXU09rLTATYzKK5nwNCl6+z4sr0XArfbgemATqZqi11H4k71yCPSzl0DkSx4NVP
         IAXuJIb/MaSM0DEWEeAWHiqFsUq7JbI+5Cly8RYo2C/GIbZPmg3LYGXy0VlChcCPbajI
         NgO9kVXnIU1rfy0+91F/uYsdU8rllxVHZyWF0U2BqO3IvnZLZnWr+VkiCnV8FiC7MwWT
         s6gmV1DBN40cNeeL7iddUu8UiArICErozwzLPT3y/JXiOBlUB9vLrQ6dNlVWBn4FduF5
         3VGPbEaOGGMGlB5BU8rMLIi2us0yMvjF82L+ablRyfkroiiX1EZAdErPZbRzyGGKmR6G
         kPlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796755258; x=1797360058;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=+Wjn8kyvVoeUwaAVLbTDePkGvCVYbwBzL/KGXZZ018E=;
        b=ygT16YaWVLctb3lO/r0PE6OUN2IFlJkByGpklw7YLtpEfCEJ9isTnHnfNzkc6bz6Pe
         3J+djtHARuc09RfYBVkpIpeBr1GjDq9e0Goh8YL/pYBY9KXXMWyg0XyEfLUpnlOKPTRZ
         AniWSnbnY3B6MjNlQ3vuso6SUazNf9KC7CdyycKoVkQEDC5cPjUhrer3CJrfXOVDLJ90
         qu7RxyMYWUPmlOQcB7sKg0mHuIDbU8aOH4dcH07UojtEnsISpJDprySaQDyBGIFcM2QL
         tQAT4FxtG0lDjXTmh3p6pf8AFo7ZwJcFfmppPhk+FWSOrabuwia+qQx2SMHKKiVlDelD
         hrpw==
X-Gm-Message-State: AB4q+uGX62jkc/qlSDPI1nVHxONupDojAbYTP87wHovh/+i3Le1Ck6Eu
	E7PWaw12eEz55QykUyOiPPMjhX+CtuIvhi3EwigTPgRfp0tl9aKzhzN5pD8gAhS2GN0=
X-Gm-Gg: AZFdTZcEZun759zlGABrjk7HO21LJsrY/VGpA6N/+t2Zt7+lO6k68F8/ghRFz3dO5DV
	qG+R23ly3CagrvuTTtLEyaQxntFuw4G1gg27rhM9vZer9ZgUSv0ibtig2f6FHQJLW/RUbqEoMRb
	zQlnfPYvbrSeKc4pg7CV7V7VqAbWpoRkg44NleGz0pOth5fHhaLIwXFXNrYJBh+kCmX5gR9OR3W
	/Cs2s5/lQL331KxmRcY6/Ii+dqo3quE+OpPwDq2pmc7x7gS8wOvnTBHQZGmbxYOggp3uF69aX/o
	nt004JJ7RMKtgJrlzSduPDaR//CfsS41vUUejiOMoA8N80PgjwMSjo+RU2OvFMtjV42kMu2s9uv
	pLsB8NjsX3XfCr2WOsc2IIC9BLXy8xQsfTqjyo94NqDhdPeOL5U4e/30zLC1ed+BfcFjJuoCdOz
	H362vOWK8pspTUzCHopftL6L13s3ngfV42oGqrgT4eVr4y6xfjlWzqzCgc7zX1EGZGMuVGpgr+X
	9oZ01XnFGU8FWJwMXA1u4+po1evqH27wz07pBN43hiPUdxrnVNhvGxPYzULqVIBJvCTS5C2x/sq
	jSxFW2XGfWYU9J3uMvRpKx0ohVnDpl1Zut+tD/wWWw==
X-Received: by 2002:a17:90b:4a91:b0:3b3:b417:607d with SMTP id 98e67ed59e1d1-3b86f3cca46mr422073a91.18.1796755258251;
        Tue, 08 Dec 2026 10:40:58 -0800 (PST)
Received: from localhost ([2a03:2880:2ff:46::])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd8c7c8sm5614467a91.6.2026.12.08.10.40.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 10:40:57 -0800 (PST)
Date: Tue, 8 Dec 2026 10:40:56 -0800
From: Joe Damato <joe@dama.to>
To: netdev-bot+sinfo@kernel.org
Cc: netdev@vger.kernel.org, Michael Chan <michael.chan@broadcom.com>,
	Pavan Chebbi <pavan.chebbi@broadcom.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	=?iso-8859-1?Q?Bj=F6rn_T=F6pel?= <bjorn@kernel.org>,
	Sashiko <netdev-bot+sashiko@kernel.org>
Subject: Re: [PATCH net] bnxt_en: Re-arm the NQ after a netpoll poll
Message-ID: <axhPOFcT6J0sK4eq@devvm20253.cco0.facebook.com>
Mail-Followup-To: Joe Damato <joe@dama.to>, netdev-bot+sinfo@kernel.org,
	netdev@vger.kernel.org, Michael Chan <michael.chan@broadcom.com>,
	Pavan Chebbi <pavan.chebbi@broadcom.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	=?iso-8859-1?Q?Bj=F6rn_T=F6pel?= <bjorn@kernel.org>,
	Sashiko <netdev-bot+sashiko@kernel.org>
References: <20261207223627.1713589-1-joe@dama.to>
 <179668338500.3307.16714228791984369910@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179668338500.3307.16714228791984369910@kernel.org>

On Mon, Dec 07, 2026 at 10:43:05PM +0000, netdev-bot+sinfo@kernel.org wrote:
> Hi!
> 
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
> 
>  - What hardware the change was tested on. For driver fixes please
>    mention the device (and if relevant firmware version) used for
>    testing, or say that the change was not tested on real hardware.

I tested the unpatched kernel on on a BCM57504 with FW 238.1.138.6 and was
unable to reproduce the bug that Sashiko pointed out; so everything worked as
expected.

That said, I applied this patch and re-tested on the same host (BCM57504 with
FW 238.1.138.6) and everything worked as expected.

Since I couldn't reproduce the bug on the unpatched kernel, I can't say for
sure that this patch fixes the issue. But, based on code inspection it seems
like the bug is real and that this should fix it.
