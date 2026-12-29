Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798542388;
	b=evY88muKU62wA24myPpb5mYwlflv8JP1DBzHcYqf4MIfRlE34t3D7zyIQ8ZPEijILM/L
	 J5t4DIZjJrnahDk2TgQAIOKgrGTSRtCnu+iby2lHFX9ZTdYIv1OdYeyiuNnIn8+53h0fm
	 dRCy7Bv/Xumnz2hlIPk+W0xKZ2Ih02ahr/y0+YLUsWd3g2TagwymJonhS+YnHT7Rs1vPj
	 UH3Ep0L7PsvGYmH8S2J+beAUal8Cw4nDmkzEf5rVEZu2PxpHlmhSLfyF1HpFjz3hUOlu2
	 vjDVCr546GVIvi0adqbLzR4R7fo5T5IwsGMR5mFrDuutFMK6RJQ3Rg95GFAUzmf8lUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798542388;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WktHvTFi/RXWOrikfyceJSbN/osAYuHAMCxCEKb1TxI=;
	b=xRJtibjk8nEE2pslVMAfR83UfaZm169eCrrAcGS6XcJ0LAHIBasXSjVMYi2+VzW/0hEg
	 CocXja18McDSLBYz/q+Croa4g/cJVj4HS2EezRbQr88SSesm3zRu36M/ZcE6Vd4BAt5Gv
	 7K8BE/YTEUOB7A21hle6M9EyvrTaRkjte+hd1DAw1bILXgCaH+Ajxf3Cnkwtg+gvOyS9D
	 5LcbdeK3S5yJjvfZXgjeVCacnlGVqCBo6K33ZF3lEdguq6eIzsCSsRxve0duQXtvm5ahv
	 lO1LcqAlI/gyi7XQJVVNmhxm0hab9Tg0HCAiuTxOJSf48m+ii2zDgXhJ+L10+O1ms5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sWF31A2p;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04652606A31F
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 11:06:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04652606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sWF31A2p
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c55ca0025c1so951407466b.0
        for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 03:06:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798542386; x=1799147186; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WktHvTFi/RXWOrikfyceJSbN/osAYuHAMCxCEKb1TxI=;
        b=sWF31A2p2vTJS7QrCnldbSet+G6C7vhq2qpCPS+R+W0tIMNq8PbbKiuqGxlCctnCwp
         rD9LGm6YEtLZA1Yb8j6NU/cwihoHnufVMNIa3hDQB6ssRHY/+2lW7mhlVvOTgTxcKVpW
         /MPdmfYJkwIjpLVhk4M9H1kF91L8rHfi04KXrC1/L2aNQOAYHsQjyvR6ll0DWBL1fWL5
         jVtEAooA71lXVIVW5wJFRd4ZAOCTaMnlAHe3/cNoTynHC8dJ7/nhVrxJ/2wW89EewyUT
         FwhOckdCNDByl3aD0V0nv/scdFq6tt/7RUT6QZLgAwz4fpDaruocDF1g+aeX/wFHCenJ
         9oYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798542386; x=1799147186;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WktHvTFi/RXWOrikfyceJSbN/osAYuHAMCxCEKb1TxI=;
        b=nlSpQLSiIhi0Q6wqVKFRCEkuKjuycNnORH9HzAGy+GsFP5LFDT1gLOqvBwAc3dE2tl
         ShQ9VAl4QnUKf52L0hs11CA/P3uxHPZ06jqCqQDikbqkJKlC0l26pANg1D6ELwP1HJiS
         /7KpKtTj/Qw247r3VRoenv2ulO30jCCvmOUfHwNPJ30ueYvaM9sJpEtt/zoupNeJPXGM
         L4g/LphDZaghmqnNteJhvd7+d8zeNOTAL0PBd/clQS7hiqETT69CnCJVifC4x6hHnfMY
         T1vil8MiDgNVyiHG7a8CEmEmRE8FJsL9y+sJsWRO3pjn1X33sEpWAvKaZavzuzBRGQNr
         OBeg==
X-Gm-Message-State: AB4q+uGD7QxzepdvXPq8xTIHeb/g4B5n7Ki5Lzl6akYcLvubM+4uUJo+
	67bELOyEKsOCB/2byM4rb8AinXmFMpDQjS+Ld1U6p+dWBplhmAZsQgsA
X-Gm-Gg: AZFdTZdEkwBTh/i5XyB5DE/eiEg91W3CLPFxaJ1ouDzJe+ToCxIk5DvoS9y5lq/z9HP
	fTNbb/UfMwCeMce/1eXeG0HlvNcRJdGsRZy0c9OGCXJnLLdS73+IGWqZnFrMfiLqdQWxboJSZG6
	hr7GSzObutIveCfrq17g+QOLVFpPLsczmqioF21Bva6ePXE9ALvU92Y+lz2jf4DI0LoXdXKYTVU
	iBdCxIK8gMnT/2HJ+gVM8kaAkuRyFvSTMALCsqwQw4y6FYDW9SXQzGMgBVDBeC1ONpYZEyv2Tff
	qmuhAjbY5F1G2Gm4NpkqigYZnm5fzZXEhRRpqAFNlBSiHI/zkyhCw2jmCBoNDL5+oJuJk2NYPh4
	sjG7a1RBolpmXWEb65aTX/cwY0Ew0HOFyX4pk3wb8JYGBoTRZZMKsvGQHko7Q2TIq5A2SeVrKGY
	Fewd7nAwiQd+n/aIcdgga6icfJRpbQ6c7488dpOmZwhMozyuHyRJsQ2om3b2WRvgu6ocrPRRH6/
	qZXN6nLpPIgs0p3u+0NbQVF1B5exnXowO4Z3pYg5e0hkYFbhpzBrYEJbEOv5bTkT4M4jSrumq+w
	DEJfp1NBElFKNpzSuccvcu88yw03oCS6XnJ8dF6onMbqBOwnGrMMPGHrD1iDdEbdEOmdbHp2SPW
	N
X-Received: by 2002:a17:906:c141:b0:c50:79a1:2a9f with SMTP id a640c23a62f3a-c59ea82c134mr1393857166b.38.1798542386141;
        Tue, 29 Dec 2026 03:06:26 -0800 (PST)
Received: from kordpc.lan ([80.248.138.39])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cc84csm852786366b.27.2026.12.29.03.06.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 03:06:25 -0800 (PST)
From: Kordian Chmielewski <kudzo51@gmail.com>
To: Jonas Gorski <jonas.gorski@gmail.com>
Cc: netdev@vger.kernel.org,
	Florian Fainelli <f.fainelli@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Russell King <linux@armlinux.org.uk>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v2] net: dsa: b53: enable assisted learning on the CPU port
Date: Tue, 29 Dec 2026 12:06:23 +0100
Message-ID: <20261229110623.660447-1-kudzo51@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <CAOiHx=ngwdu6G9fPw_t9ihsaT2q5fvC0tBTH0MQ3NJyW8500Hg@mail.gmail.com>
References: <CAOiHx=ngwdu6G9fPw_t9ihsaT2q5fvC0tBTH0MQ3NJyW8500Hg@mail.gmail.com>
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

> Nitpick: sending frames with opcode 1 is unrelated, as they only
> ingress on the CPU port, so the CPU port wouldn't be valid forwarding
> destination anyway.

Thanks for the review. I'll drop that part in v3. I meant learning
there, not forwarding: I had cleared the bit of the CPU port in the
Disable Learning register of the BCM4908 by hand, and it still flooded
the frames for a station behind the CPU port. Florian explained the
opcode in 2020:
https://lore.kernel.org/netdev/6a86a756-51c8-51a1-b782-5dee7baf9b77@gmail.com/

> It's not that the switch can't learn, but we explicitly disable
> learning when b53_setup_port() is called for the CPU port(s) (as you
> wrote in the commit message).

You're right, I'll fix the comment.

> Neither BCM5325 nor BCM5365 support disabling learning, so their CPU
> port is learning and thus they don't need this.

I'll leave both out in v3. I don't have either of them, though. If you
do, could you test v3 there, with a station that moves from a LAN port
to a bridge port outside the switch? I'd like to wait for your Tested-by
before the patch goes in.

b53_port_set_learning() and b53_br_flags_pre() skip only the BCM5325
today. Should they skip the BCM5365, too? I can send a separate patch
for that.

Kordian
