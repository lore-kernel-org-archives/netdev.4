Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796518563;
	b=B7eqbWGmmx4u3LUkDmo4QUTV/sD6DECk8yQTR3Ueq8MUdtwqKDWeykxhqGd3Zmzhhs/v
	 5Oba0CReTmXSg1at546897jAUSQ126BsrqiNW/mt1gwwbX4fZ8k0cngFYni/QY7od7Az5
	 07NxEjQ6ivogvyAVllmxpPEPSunFVWRQ4F4ilDQzXkmfhEzD7BlXDUo/kJlpZmoVe8QT8
	 w5if2u+LeusdWSz18aBg7UIv1R1GVBQpRcJGLj/ru21+VZFsum2l17ZTAaEd9pqtgfvbK
	 OE3Hy/6wYJSFZC3c1204R4806nMsuDgXMiuYk7tht6xQoolespaBPPxrB/ArvTQj3JQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796518563;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=8TarRWSsK81KYAiQfOpd+iHAMEiJhIETsR2qY1Fumog=;
	b=NSw8CXQ7a8tjwXIdu5WR0GKFZQ/vthjkHZIz0+vaYFdA+xHaTaGyBSaXWGQZIQ2+A2fs
	 8TKi/2lcaLmQ8HnLLRZIsSs3BZVm4C6e21K+bV8FJYLhr+BdYCOMl9pzMGfonluhxkGaP
	 nMDHa42Ca/5plxx/po7t0ZtoBg9lea9FZ5K8BOBLE5pCzgzH4Xa/tlr9Noh3JwX/G4EYS
	 m7iE2aNe/xhrVKA5+L0B9Mzt2sSgN8tIszhFt4Ec0tbt+Ap0wrOyvQnDaUr44RjN+uLdi
	 SOt00Xtt8+JuP3FUcMsY7krvxvcSPepmSdNPptbjB2rs5RJgJh9LccT6/o0cr9v438w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ISTvQvA6;
	arc=none smtp.remote-ip=209.85.161.48
Received: from mail-oo1-f48.google.com (mail-oo1-f48.google.com [209.85.161.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F38A606A321
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 00:56:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F38A606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ISTvQvA6
Received: by mail-oo1-f48.google.com with SMTP id 006d021491bc7-6e560e00a86so1115680eaf.1
        for <netdev@vger.kernel.org>; Sat, 05 Dec 2026 16:56:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796518562; x=1797123362; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8TarRWSsK81KYAiQfOpd+iHAMEiJhIETsR2qY1Fumog=;
        b=ISTvQvA64j2/a7mSkCIm/s+/YGlBYKuTMwoFPgD9EC6HIYnSbKvxKae51VS2Ht2W6J
         p/4PrSsKLmTMJMR8FULzyPes4qk17Jj8/7zh5jDLr3KA6Ilhf3wuKDcZ3MpuZZgPJm89
         aBEJEvmnMhzvNdf5ocsGyjgqC3cfBSNBgv/AVTjg1zcoaBYPhwvDSZeVXItW/Kc8SOJ4
         JVCGCv6WY9Xy2LultsNoH5MeJD4MWb4wMSVUehHu0oxM5TG3EYOCVM70wkZSMND0q9Vv
         LIjzH0S4rBQ28GBRvesP0nLPUIsfnF5EMPJNcDQf9VW2UxnRQH3Y8f5e4tjuI3FD5vJn
         oqmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796518562; x=1797123362;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8TarRWSsK81KYAiQfOpd+iHAMEiJhIETsR2qY1Fumog=;
        b=SQNDuSTe2pAQzKzHlI0vmq4KleVuv7pojptrslPQzM0/h17dmXRyr0VSiwzLxjejFR
         KE+s/rT4/VFdkorc9/U6rxyiOBSMxWz8i0DjX9Scgcg0Qa8sfwFm8dLacWzzY/Wbqa58
         9RymA4epVty7lkpMnpz1ukkswUk5Ske/5g0+DC5PusjntN9jMVmDA+vwm856nJ0LVj1h
         MZ2NLakn/7zbvX1lPtPCLSDHB76sKAsmzFLgPKeoY5ha8ot6Jofzucyt33YoGaR2U2oF
         UMbopZPeMaGCnIqmVA1nAWPfCcN2d80o1seMGIJ8oPEMDaNWNbvAtkPv7H34Xyx3+nqJ
         bs+A==
X-Forwarded-Encrypted: i=1; AL+hErGd8ze/aC0UTO3NPIdrIBBXRZUCgf/tqkPuAVhGJCyRnofseXo/pTiFO6cXMEjeeL0SQ2jy2tA=@vger.kernel.org
X-Gm-Message-State: APuU4Z8eKLoj9Nqc5afbRinwTQ6/3axG7VQdexU5XZReEFfOiM0EOfbV
	5ft6R0a+okY9aI2mpyE15qA9mUeOz0sQmiA8anOgaNG6aU8d4P/AvcC4
X-Gm-Gg: AZFdTZceF8af4GA3HC0C1Bz/C6AKRO1Wbxy3H7mdg9uarfdufedOENLTkJiUn8UYl6U
	ojWprfZdku303Le+32ZEht/VEtbHCBfyaU1RcLnAKgsk5M2ZeEFPaHOxhmD2zA7d7A5SkCpN2O0
	QsQoFFkPYvgoIHAVvK7JnZgWkCARy+5RncCzPoFRf/cG9jxiagDXesPT9hg3fbq5XMOy2wMtaXX
	LLQamL5fJfGNTiMKNgaFK1xBV1VsOeEI3+Oh6Cx3Z1xR9NNgTzkI89IAp3HaApgGDigLw40NAY/
	dXBH21e0oRDJ7DjU2qWbI1TyiOThoptRUKbZocUO8Zs7KA5ntCgjQYcbQSDsUFrSUKM0frxMfcj
	DyU84sStYR6W55pgWr/7AdymhGscQFUf4H6UX8yKFhFtiB+3PR2CWhgwfLwfDK3c7Qp7sPKe4MM
	e6l31ETL4rlmbGubSMNCe1sCW3z5sYwG4WAat2EtFNrwlWRvuQoluUc6BPlEIaMvy2Lq67CiYu2
	D1NZ4U+UasyM3lskXg3FNN//xhwkDUXRAVnCXibMHso7uaxaXUAx+zzDYyGrtg3SKy5D5V4ANuk
	5Y8lltf1IKBaEGrnKajg2UnfEfdziN0zqS0144UP5qxTem5TQ6BndJfC026lT1GcjW4ChxeiUcz
	bAMIvV2pjj/5iBee01EMVkg==
X-Received: by 2002:a05:6820:1354:b0:6d8:d121:a970 with SMTP id 006d021491bc7-71bf20b6a37mr5952453eaf.76.1796518562110;
        Sat, 05 Dec 2026 16:56:02 -0800 (PST)
Received: from runnervm5g69j.bijf4uddmdxu5kgpny0fkvq54f.gx.internal.cloudapp.net ([20.221.63.97])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4e39ef2b990sm4434467fac.0.2026.12.05.16.56.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 16:56:01 -0800 (PST)
From: TAKANO Mitsuhiro <takano32@gmail.com>
To: Willem de Bruijn <willemb@google.com>, Joe Damato <joe@dama.to>
Cc: Jesper Dangaard Brouer <hawk@kernel.org>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 David S. Miller <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 TAKANO Mitsuhiro <takano32@gmail.com>
Subject:
 Re: [PATCH] net: page_pool: Drop fast and slow from the params kernel-doc
Date: Sun, 06 Dec 2026 00:56:00 +0000
Message-Id: <179651856094.2056.13986224623372902619@gmail.com>
In-Reply-To:
 <179636042015.834438.17668997268021609083.git-patchwork-notify@kernel.org>
References: <20261125184640.2407270-1-takano32@gmail.com>
 <awdsddjX8STuJ4WR@devvm20253.cco0.facebook.com>
 <179565591347.2620653.10113500685531469666@gmail.com>
 <179636042015.834438.17668997268021609083.git-patchwork-notify@kernel.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Willem,

Sorry for the confusion, and thanks for picking this up -- however, as
discussed earlier in the thread with Joe Damato, this patch was
withdrawn because the right fix is in kernel-doc itself (Omokefe's
"docs: kdoc: fix struct_group_tagged() parsing regression", currently
at v4), which makes @fast and @slow valid tags again.

Could you please drop or revert commit e35fcde45de3 ("net: page_pool:
Drop fast and slow from the params kernel-doc") from net-next?

Thanks,
Mitsuhiro
