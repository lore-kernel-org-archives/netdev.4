Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796576277;
	b=idqpX95zJZT351dS250HUn6/80fN2pQ0auldvFZKGq93AScZjWWIQBr4ADEL8B3ntrLV
	 C2mpTBiMHidwdRaNHHmzL02LsBOwMt9uTlHmUgk/TIQghg5UH+wFYkCbzdfoSjzE29AUS
	 3YEqQzybWmbVSbCFcbw4rQ3AAiX3ZXdsD2aE+cGISr8YhFyY3jpCyyI3dOey9GXla8z5t
	 xCrDGz1OkCN05tZsbgvSgNR0D9LqAIn+VQEwzEl/2trqXlbVBUxshTGwvC5n1M/fOPZqT
	 8wud9F3+vk3ZBl6gp02y23kYzRR8CnQS/gLocuksbE6lt8sIgfzOaKZy7pxQhnzQ44g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796576277;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CnO8XGrxDY//EVqV+ZfHb5OjTjcK958OFTVTe94+40o=;
	b=OJQEkJxibbtgbCwuPDszvG84PnpgTBr87UlZCRhFe8+OskNlsxftXmbDYmRgrBBoiPhV
	 LWAg4cBx77KxpqBWqFbLXTlooR+ID/CmmWYuAdDJROKK85aIDAl8SmGhflPgVmsGQ4Lf2
	 M+x27QkIVzUINuv0ZoGKeamurkngAoEmC/G3EPxoK/ovyFgyKAcREcChWtbOxrkcxL5Ct
	 XEJeldqeJNeIzXUUqLRJujJgSyqsNMJ7SJDMOyTSmrl17N+honnKrhtGKO5JxAIrEM1jt
	 VlxskjoR1XYLlqmDCfJylB0Fx3T77FNi1cjhjZbU+aCk5z6oeOgpAC5fpXIn2rNjfIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GIYXkD5A;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE8C6606A69C
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 16:57:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE8C6606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GIYXkD5A
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4ac109a8a12so1401374f8f.3
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 08:57:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796576275; x=1797181075; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CnO8XGrxDY//EVqV+ZfHb5OjTjcK958OFTVTe94+40o=;
        b=GIYXkD5AFN+t4I0k1UFlQJu410GZGMrNNLyvcrEWP4M7XiFwvOWsDrP7rQS6KfXbFN
         iBO+LQdSSj6pe7XZYKJSMalIiF8vCqMXpiOooxRafF7tNWNr/ckG9JAdmRepymK2c9vp
         5StO3N1M+t+cyzxhexbSJYhZjysXpOlOhbm51OojLX7Q4gyJcQhrawN0jSAKBxuW7cLr
         1G1TOERWZ8k3nAplwz7BRKcE2GZrBep+qXLG+jZBdW/vhEcRid1BYVUaGHuv/jYxsB8a
         Jm8sGcgR0+b8qBmFyv7gkCGR9kBVKsoq/DU5TqvKx08mr1ujDB26L0dbqzfidher4aFl
         Gsnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796576275; x=1797181075;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CnO8XGrxDY//EVqV+ZfHb5OjTjcK958OFTVTe94+40o=;
        b=0HFLvgY9bYrFYGPIGp7G5Uuw2b8Z5C/vY286wYKlmpaoXq/EnwpA0OkjhedSXhw6sd
         itNTcpPstYc1h2Hjdg0rrxVldhl2ChfMsQWL6L9JuyVmGw0yNgYJ7LcSUsZ22T3f/8B0
         4vOa0LRtLMCL89gkW0hx7GBuj2aJOvBeuGBu0TEGCMOe1U1Frt/3ZM/HGGz7GErJLH7c
         ZYliWDrq7aJNsohW0/uhSppfAh2UUDS8eiJMLaTTq/NepGMi7fauUVHWCiw+5ZALK8rH
         7dDimITA33RDxVjr+QUF8PQntprf/Se4vu3h/3Nfaos5xS5Yij8KvpQaF2tyrM+jN2Np
         cMbw==
X-Gm-Message-State: AB4q+uFQ/t3LNyWUZwaXClxeWI1Gg9/qGx3jbmVPdKwnCfqg/y0M7TMM
	e1VBymVz1ROB+7PAKBzgOWc4enlkUh4qEmD4COSu8utPO7Sfy52tOBvo
X-Gm-Gg: AZFdTZcnnzReJvjYhlTD2xgNWNegJd0NaGyVMGWnYMNmhOfNYu3XJyCCwBHKVO4Gnlg
	5aWd/IeDxzui8TsZ8hpHaUPPo+HBSKE0Zax3/8Z1Yr6cJ/KUk4RB1mTHXTWgxExb+yLvYQ7fS4f
	ElKcqx9DBDR6eB3Z5KEjZLyUXJKNbC+zBimYwCpKL/sYnUDdR3sd1wtpbiAK4758eyDb8tQ/thc
	DoZqEk19K4UhLZMWw2mPhSv3Hb64ET7d3XHiruZKyT/WZdmpCqa42YfoxrulgnxxLq47x/B4oVI
	u64pxUS6Ib5GsRIjzNrzhXNFSF98cRNJwZlpKjBeTF867n2UwU9bSUaQ3+owwW5zfgiFd0h0Q56
	gm82DkC0FAqyVb4Db0hZs6MFTlghZAzhhNij+XhDa8+EKefzMeoqiuUUEzvO0/BfyloAT0StAoT
	Ihdk3/zP31J8yHZ45B8JJW14nwl4utB068YLElnPq7A3N5XA7vP+wflKAzc6Oks/gOqBDUbMvNg
	Ce5pJXBElrs0eDksJuMAIYPEzd4ukiOvIx6nOWNqLYIe1A8caau0RKVo4Grta33Zq+tL0Va6WJK
	Oi+rSqp+CDDTs7RQQ1VcOdYEkg==
X-Received: by 2002:a05:6000:45c1:b0:4a7:518f:bec2 with SMTP id ffacd0b85a97d-4d1e909aff5mr9039529f8f.28.1796576275054;
        Sun, 06 Dec 2026 08:57:55 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:a7a0:969:aa02:c198:7d11])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d2f5494205sm12053226f8f.6.2026.12.06.08.57.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:57:54 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: Jie Feng <hjf3108@gmail.com>
Cc: netdev@vger.kernel.org,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?utf-8?b?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>,
	Russell King <linux@armlinux.org.uk>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH net-next 0/2] Add Broadcom BCMBCA SYSTEMPORT driver
Date: Sun,  6 Dec 2026 17:57:50 +0100
Message-ID: <20261206165752.71177-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CABOQOSVfr-ryxK4WW22Dpnj64DsoyxLeB5+=V1QMxsXLakwuZA@mail.gmail.com>
References: <20261204143652.386911-1-wafgo01@gmail.com> <CABOQOSVfr-ryxK4WW22Dpnj64DsoyxLeB5+=V1QMxsXLakwuZA@mail.gmail.com>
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

Hi Jie,

On Sun, 6 Dec 2026 at 15:26, Jie Feng <hjf3108@gmail.com> wrote:
> Vendor sources note this as systemport v2, but since there is no name
> collision with bcmsysport, I guess it can drop the v2 part and just
> use bcmbca_sysport.

Yes, I keep bcmbca_sysport.

> >   TOPCTRL flush instead. Is that acceptable for now?
> It might not be not fine with TX frames still in flight.

Right. In v2 the stop path first disables TX/RX in the UniMAC and pulses
the UniMAC reset, then waits until the TDMA is disabled and only after
this does the TOPCTRL flush. So there should be no frames in flight
anymore when we flush.

Thanks for the review,
Wadim
