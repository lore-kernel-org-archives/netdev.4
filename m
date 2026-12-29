Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798579489;
	b=uEYieYClog2v6d9JP+nv8YvYHrZE7CKeHQwUNkWM2MpaElUurDARxaZSA1heUvTZYlgJ
	 KaafU2yAhJgUZTxnBNFwXIvXn5wFiLFFUIWoXSZBLkt4G+N5KrSPU8yAdkNhfx52zrqK3
	 QxqK4Dcv6B3KgEQgzRvhZ3BFE/BV69Fq+c4/CULesSw2Viu5Xaec5P9OWmmNuCuIU8fa8
	 8j65pRUXOJGRmNHuCoOmn9eF1VdXV8A+q5B6nlCq8IBjlQpg382Mvmg6D6iCFiRE+ZQHD
	 zr1PZgDdcXg/0idRoK7aCZPaeiyMiZ+z5RpTvjc4F1G5k7Cq9GGf2rBoOI/RZG1L05w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798579489;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=2fgwOiCQsO2F22kLKE7cdeOm2vyeKpWUW36ptRY5EPY=;
	b=aunOZjx9IHneRj6NaizV+ATR3EvwVV2De1Fkwgv3C3RvvB2uGb9wuiHoPd0oG+Bn0eBN
	 K1QzuswvflSCRCiB9vv4kioqBaZ/kdm88xnRgcUpI1B6xd5+cVvNCYeRntIiGMKSPOxVp
	 i69I2a7hQFTTHhlO+bgA2EFh2Brj48h4CSlVhIDAbag0GtQKNAfyT8VXnDObYaJoygGh0
	 j8V8TFbeY+UmztCx4qqFgtrwLFvQ+m/XZ8aGQG9OaUfE8SQVyfqLmQ1JFVCaXw5HZ0cIe
	 sZntDFH4MndcvzLgcaXBj2DlHg8TmiFqusUrwF7NQRQ5LSjkG0YpPziP5JBFEj/PFfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dNyqVZNb;
	arc=none smtp.remote-ip=209.85.219.72
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C256606A31F
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 21:24:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C256606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dNyqVZNb
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-9249fad1d57so117736436d6.3
        for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 13:24:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798579488; x=1799184288; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2fgwOiCQsO2F22kLKE7cdeOm2vyeKpWUW36ptRY5EPY=;
        b=dNyqVZNbAz617+T3au29mTinBO2UtQq+0m7d9bKm9xQB30mMssRiSnhgbjRhjtuDYI
         CI/S7I5EcDYhFEWaVAGiudGAZpdt/pSVRZde1ZtzTcwiwyxxmwOSsFFvSTeTPuIn37KV
         lorsxEvEocSms8PXWTv2q70jzRh8WHNnUR8+j8uEQd4pgJlfyV6MA4+tkhKRSBCN20Q1
         hSCYGeZu3I9tCmqK7hAt9snNbwalaQAiVVOu7njUHFM42aHXv20Br1o1BDh+69dlgCO/
         jKFIY4wc8ZeotF1USKTyy77SoE6ThGwcatLNgIMYKI6OwNx14XqkiHMOr/Doduw0p1mu
         /Qpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798579488; x=1799184288;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2fgwOiCQsO2F22kLKE7cdeOm2vyeKpWUW36ptRY5EPY=;
        b=jeEdaVu8FKwAsdCPTF9xzrmm/VAPV2I7Q00pdP05x32xzLGFqbawf6NyoV/PYaV6tQ
         f7wKauwbv1DKZfR+02f7o1oDOtJNa0OXnnVK4V5Zk80ZhAVqpTo51VBzoJ0xutNNxIKf
         GfJu+AliZe0QLSMcMDxLDxYxCCuaLutfWiQk/7XMQ4jiplfAvyQ+kZmJ2kq9jgK3r5J7
         hORNiT2RZTBVfcGe+NzclxDZ9ermiT1FTg/6F8CVOb9+sq+5ckbshCQWI47THrCl9lUW
         L0aCBHNekOigNUWryA36wqz/FMe2jiGEQvnJO3VQPFSFPwNJSy44REAnPU6+0FG0SM1V
         pG7A==
X-Forwarded-Encrypted: i=1; AL+hErH+2FLFtb3dUBfh07lNyczewu2iTby+nry1GPyUppJvULsejzHP7d7TBWhWiaRjcgGyeSelaOk=@vger.kernel.org
X-Gm-Message-State: AB4q+uG4JWeKgCmLW/2JdtVxNBS4/ttY+HBO2qouvGedMmesMAmk+L+F
	EG5PORMxUXJ7qeKFRXkPGw2HhydqOQMwGBvkRbiTDYvLXcX5/ir4UnZ1MI3k4qH8WYuK3MLLe8W
	emfKDuYZU+w==
X-Received: from qvbpz9.prod.google.com ([2002:ad4:5509:0:b0:926:8931:49e8])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6214:5a07:b0:926:5618:fde
 with SMTP id 6a1803df08f44-92656181376mr387048946d6.38.1798579488044; Tue, 29
 Dec 2026 13:24:48 -0800 (PST)
Date: Tue, 29 Dec 2026 16:24:47 -0500
In-Reply-To: <179798488711.179043.11383135053382852375@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261219-b4-disp-2c508754-v2-1-7895d7e943a4@proton.me> <179798488711.179043.11383135053382852375@kernel.org>
Message-ID: <willemb.1982c9244e0b2@google.com>
Subject: Re: [PATCH net v2] net/iucv: reconcile the socket state when
 connect() severs the path
From: Willem de Bruijn <willemb@google.com>
To: netdev-bot+sashiko@kernel.org, hexlabsecurity@proton.me
Cc: kuba@kernel.org, wintera@linux.ibm.com, edumazet@kernel.org, 
	pabeni@redhat.com, willemb@google.com, davem@davemloft.net, 
	hidayath@linux.ibm.com, netdev@vger.kernel.org, nagamani@linux.ibm.com, 
	linux-s390@vger.kernel.org, horms@kernel.org, twinkler@linux.ibm.com, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

netdev-bot+sashiko@ wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issue(s) to consider.
>=20
> Critical: 0 =C2=B7 High: 1 =C2=B7 Medium: 2 =C2=B7 Low: 0
>=20
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>=20
> - [High] The fix's correctness argument ("Once the sever has returned,
>   the iucv tasklet runs no callback for the path") assumes the socket=E2=
=80=A6
> - [Medium] The commit body understates what the bug does.
> - [Medium] The patch puts sk_state right only after iucv_sever_path() has
>   returned, so a CONNECTED-with-NULL-path window remains.

PTAL at these findings

pw-bot: cr
