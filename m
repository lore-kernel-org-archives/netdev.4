Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796736178;
	b=uz/xRxr3CQd0oTSX1hFZxqDypsuAyc0NzPlDD1jJeD3YeXqyf8O6Mfmg7BEGvRY/SyzF
	 QiRUMEr0pKfPvlo9ASwLxnQE7zPkti5HIXJuGo4IO51+zwHOEgp6l7eERpIJdIurIQBL2
	 KNRuSs5qtJIifxqz+MCLSDoDOAmGAPpT/Kal1Jn9Vyn7poErxNk9I1vEKFfuorn9u91/u
	 XU91+J4AA+5BLmnIXZzJ0d9dTOScXGrg9CZcfNr4dkh6pDs9vpczIqTV1YblbLawrg0bY
	 1ym1HFR/jKSIbsiT5dbLTmhmHynJYC90Wu6qeGTuj2L33819N/HUnmaHD2XhCSeexIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796736178;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=cS4R+tN6G48gGFoSMANHBBuPi5wHjOzn72DUSfm1sMk=;
	b=Oqdzri9FLq7AfOIJfrCdxlHO8yZZszzYyy3PFcpsMtnD6sXoPkOBf2Aa3SApNTBk5+Bb
	 BUZJfN1oaruTo7wTGGMNlKgl3YVBiwpyhteq8m/YN5ZKMs6zVgvORFYbdyUD2KzulGUeu
	 vqBQpxiWrCxEERIayEF7msuML8Xe9FLgqFXzMUXfnkzIxmD+G4csSrAnLbrkVvgHottlG
	 UHy44iYsfyJBxJK/dXB43Mi+s1y+jzDAHNImvF/zCE4TQ8+W6hcnKBvvMsDE13l6Vd7AP
	 MR5XbVaDGbjr88ONfHQPjOEbgVppc0tbXtSfZoErLnW/LNEZsxtoQMngZ1B8L90KiYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a9V9gF6X;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3F01606A32F
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 13:22:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3F01606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a9V9gF6X
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8e32ddf6faaso613883b3a.1
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 05:22:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796736177; x=1797340977; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cS4R+tN6G48gGFoSMANHBBuPi5wHjOzn72DUSfm1sMk=;
        b=a9V9gF6XvZz+pP2VTiImCwf8i31LmPSbdO8bJcl5ZMx28onbE0tNFftcF0OsPCtdTg
         gp/H2RfVAANbvdPO6jhZOYANRjEDmnQVpIyK0O2Lum98AFOL/Y0R41rDCzWdZqRM+7M0
         x868Ljyt1SW2XLS5Plx6qyquJxfO5sVP6cXQvLONq1XctZaPmvwrjU4cAIOtROY8eg+v
         8mvHTqAlazVrxn2Vdgi+XjHey5xPBGVKIqxpf8+GPis6DX3fRzlNjpUh/CBakcCzqd1f
         ygfT/TY7Wi2IkOHOmoBP0SkcuLacuKOh6FErTRvlxLxAZs1qcIuy98hgdKJr0zeVKSvf
         cd7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796736177; x=1797340977;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cS4R+tN6G48gGFoSMANHBBuPi5wHjOzn72DUSfm1sMk=;
        b=lZPTjokUqKGWG7NPz4iJYTwrFDCXsGE8yZO55iaUWXg8XaTtZUUjt2v/2No66MJnnl
         YzaxPVc2Kb/x+FeCu4kYcZvI0RJXMEBwtguD35xpvxNY+8Qu4yU/UvesYW12vV4c/Gft
         hT09oy5efQDTtvBW8J6pJb+ncowfRYE6i0Z2EKgRxFDAnrf5CphaLENPzYFsDge+FU9G
         tzOLMFoaPhKzFG3VY5xNiP8DWDwscbwOU+EhQRk6GhJ278cZ0EHQSxSwgyFfwkW5EmdG
         LWKKFZqFgPfDhkYP8iZdkDWJLXh5Pu80nmzqPwyIEWsc/BJvdNueWUS0zqi1NgSC7Bc9
         5fNQ==
X-Forwarded-Encrypted: i=1; AL+hErGw1BRIrRVQxH6SQI8kRcOh4JnJXKzhBf7blJD+O+CYPoIda5EEiBejmfZlENdp5GHmiapAA+w=@vger.kernel.org
X-Gm-Message-State: APuU4Z976kbnwg06MAsQ/ApuvnRrnrKU9A8dJauvfYwJqzodQNliaf2a
	L69C7r0OrS2nB6NkNWaHqVcOSi1KTYTPVue8qgMgyTSigqDDjDpNEPxq
X-Gm-Gg: AZFdTZf3nfQR9oEFF1xEQxC0MoFbCpikJ3Z8CCQhJZadmFoqZEGNowYCjq1p6I4HUVK
	8W4nYf+8rpoBUrlYbBLHCv1P6WdiVwXGPOxdIkVaUUgrBLa1+yNl47UFMver83L0JbBc+zTHr/x
	I+YEsjPDI1OnMk5oOBBMOIX9j32/q9Af+XGnfvMb27UstCNMy7asuHnUbyqm26yHimoSFccTmZr
	F6PIJQmz1C/c7MDMQSlNkRrUn2nj5DB3UtVuIvvrjtD/nN2+4K4cZgLU2k0sWgsagEdItC4tijo
	hAa/x33fnLF09Lap2EHDrvY//PxVHjuXI+hK866FQ9VCyOVars1zbacPjWprF2k3A/8IYcIutMy
	4o4sZmE4fSvS+hE5Qda8sRA5BSY6pxk7EXFkMI0govuwuI0RRi0DWQDcywVm9H7oBXZk90amg5l
	xGvgKjTKXnLdMe6kPdrJb5U/VjKDEqvuSRgAZrWHTL++YDH9sUrbaCHvc8ybAo65H/jE+xXZFqq
	ig+mq2L7ccjjNv/7QcPyO5zve+TS+jJdfy12/tnQOdMlvjnKC2Y6+W9wkWKdO+RuMg82ngDfOpV
	W5opQK91n9dtVeveLcgMBoKSQM8AfiEvoTwpCA==
X-Received: by 2002:a05:6a00:4fce:b0:8e2:9e84:be17 with SMTP id d2e1a72fcca58-8e39f4453a9mr2039720b3a.19.1796736177182;
        Tue, 08 Dec 2026 05:22:57 -0800 (PST)
Received: from m3pro ([36.110.14.169])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de12abdcbdsm7987716b3a.31.2026.12.08.05.22.53
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 08 Dec 2026 05:22:56 -0800 (PST)
From: Harry Bit <idleassetsd@gmail.com>
To: theo.lebrun@bootlin.com
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	conor.dooley@microchip.com,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] net: macb: subtract TX ring DMA base when computing TBQP index
Date: Tue,  8 Dec 2026 21:22:47 +0800
Message-ID: <20261208132247.52684-1-idleassetsd@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <DNFDBQOO6W8Q.6R9P78TV2YHW@bootlin.com>
References: <20261207155916.60538-1-idleassetsd@gmail.com> <DNF9OEO3JZFT.2XAXAWLHF2SR1@bootlin.com> <20261208113742.39658-1-idleassetsd@gmail.com> <DNFDBQOO6W8Q.6R9P78TV2YHW@bootlin.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Théo,

On Tue, Dec 08, 2026 at 01:59:47PM +0100, Théo Lebrun wrote:
> Actually my initial idea is ending up more complex than expected;
> do iterate on your fix which we should get merged.
>
> For the commit message, you could have sent a rework so we can review
> before V2. Or you send V2 and then I review again.

Thanks! Here is the reworked commit message I plan to use for v2:

  In macb_tx_restart(), TBQP holds the lower 32 bits of the current TX
  descriptor DMA address, not a ring offset. Dividing it directly by the
  descriptor size gives the wrong index unless the ring base is aligned
  to the ring byte size.

  Subtract lower_32_bits(txq->ring_dma) from TBQP before dividing.

  Found by code inspection while bringing up Phytium PE2204 GEM (not hit
  on hardware). Compile-tested on arm64.

If this looks good to you, I will send v2 later.

Best regards,
Harry
