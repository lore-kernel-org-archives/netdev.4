Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796350838;
	b=DAgNAB3OFr+6O6ho0jJKuSrTrY+h/cN+vGeFe8iLLAAwREk2BgANI/oMa96RLLjkQdow
	 H9UmpjIcOGmcCKxhAC3g+SO8tDqWcrtWIqyeFAdWVi35x3DneIbkpzMek885HhG8lXhmf
	 JPC4DmwfULqJtBd9pfqs7UxO5XhoBJ862gI00/8HIERn1zqDIENrsquVmR9Ww8hqUZhGq
	 5RB1By3qusmIWWZpNLpJfX776A/sLmhkUXH/ku/CnDGYyb/ePb9wKB3ZIyBQgKuVpb6HW
	 FhX+IRI60+7qY1UlvHZjC7MpPwAa7XW/j/mcJs/eMGhsEIqEJPbYvmWaPIs7mvamJCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796350838;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=TihbNCo8o9w4zVlKUSx6B6vmXT6MmlJRaBpbT3DNvD8=;
	b=qgryWBXNBAZS2SowLA53tw+mA/vRQfC8P+l8Ap1yx1HLo1TBXWo5e2CCeibQLKep86ru
	 EacDEJzkV2EOgh5//6M1qn2jffNQ47XXYapIsDQ7oZvHZHBowcFX6Vb//56chEdJluIjh
	 EWD+4WXxBX2/AIP5PtRs9l2A3oX6YieeKcWUxo1tgOeZoiHNR3/cmsBSaVfmxpcGKVhps
	 BnyfuXQ5j+7185gmMpRJg+tIKqJLTvA1jeKrdp6ZMQWCWGW+vMaR/7JQtB7yibPCywd8A
	 TglNCqSsMpU2STm0WWn+/xatAkxeNYboLQBiPCjEjk21hvClqe8yHzpvTdVQVH7h0Jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=telaak.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.179
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDDA4606A32C
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 02:20:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDDA4606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=telaak.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b5f67966adso4082747b3.3
        for <netdev@vger.kernel.org>; Thu, 03 Dec 2026 18:20:37 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796350837; x=1796955637;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TihbNCo8o9w4zVlKUSx6B6vmXT6MmlJRaBpbT3DNvD8=;
        b=nQXuP55US6P8wX4HT5WGWXcuOqhcz6A+4G+kP2nOUGPaa1Wq8th9SrJUVSEuhRGW0R
         BpqDIHHfCoGGm6fYa/nNNtSSI/FNoezhuMcqLulnrY1+WOEUUYiWGm5b47MJeXEaI7e5
         1tJKHZvQwZxS8VFagJ1JCj+sqJDpZnGzZICG3AmAnVso1oj7kyj1/KR9A/LNJ1HBK+Lk
         4ljZUxPH3aB9ZEDV3Vpt7neQzu3rmM+b5zGRU67HLsgDDP0E///IadSKjDYz97iZKLtr
         3ELqGdib4P7Fojm6YSL8RRMI5ND71D/8JLotCnI+sbikRNjpCVakfc3vTZibeJ3dx6Au
         r7LA==
X-Forwarded-Encrypted: i=1; AL+hErGBeyGGafVmx6726fWL9IwAf6mmGyu8JlRkPgFSqYTxBaIvkaZ/rvpHuLRndaLCNOskcWqSXVY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9ef/8TF3s3cH8yaiC9VKRJb6hZU6cLXh/90Cw6oT0ZzZ7SsqxV
	m/fSL97uGSxNRTi6yO93933dqhQ3aqGr211bt3ANc/ibQfqNAoXAUum3
X-Gm-Gg: AZFdTZf8QrJSkHO7QlQfAI+4+qNfGBWTgFqVQ8Z1JqUtr1AQQfBAORttfTmOemXnJI2
	4TU5UcGK2zCsR3Ry0pJqQrWvBCwV+cJ8p+ztVik3bNuPfD/ftMyGBZdop88k6RExAuDVVEjscSM
	Bg6nrNA35wj5QCvTh7aVGkbfOetpWD2WDSm7Zl4BlpPfGRNKrbZgMJWL0bOIKP04pbMYVYJhRHP
	09EtegOISy4mOR/giZqvgd1HOyssLya6FCLfrr/mpWDDXXbj+4ciPRYtnV/nJtWoQ3ISt3ON+Nc
	6m0+fPwJWg/a1NnPmeEPvJWQ1Gbe36TAJwhW8JngZpUWj2Lb7XEdCCHRGLHNuyncpLkePX/o/R/
	eOkvuDaWPzgwALMbnzbp9FJGczc4yDiL+nes3zBHgE47HYJzNypM5e/plHrbchPOZeUMx9aPC3D
	S4I/+vMHX1forVyxVt9PSXkTleaULS1ZUAhMVHZYOedJszKdWTdLcTnhGXJGM4E4NQxBalaBefE
	FjaepeuWrj/3jQILSzUV1/tPgYtm5gqLh2yqJBabweb5eVKiv3/ty816p2Cv1eJgWEd3EyEIJBs
	qmRR/C4bmQAiAuvQYATiHu9JSC0HHNL74UdjR60TgHj6BgpFzpY0e+mGyXJR8A2aULBi+EOcGC8
	qCx/BaGf2WEZHXJuLEYqf9QKSIz2J51k=
X-Received: by 2002:a05:690c:4d46:b0:8ac:6e11:3dde with SMTP id 00721157ae682-8b660dd8662mr4837907b3.60.1796350836748;
        Thu, 03 Dec 2026 18:20:36 -0800 (PST)
Received: from localhost.localdomain ([71.68.170.161])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660d93133sm3840947b3.28.2026.12.03.18.20.34
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 18:20:35 -0800 (PST)
From: Joseph Telaak <joseph@telaak.dev>
To: netdev-bot+sashiko@kernel.org
Cc: florian.fainelli@broadcom.com,
	jonas.gorski@gmail.com,
	andrew@lunn.ch,
	olteanv@gmail.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	f.fainelli@gmail.com,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v3] net: dsa: b53: mirror CPU-bound frames to port 5 when port 8 is unused
Date: Thu,  3 Dec 2026 21:20:33 -0500
Message-ID: <20261204022033.92258-1-joseph@telaak.dev>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <179630004040.3146.11125368359194350098@kernel.org>
References: <20261130-b53-bpdu-mirror-v3-1-3d82c0e0571f@telaak.dev> <179630004040.3146.11125368359194350098@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

On Thu, Dec 03, 2026 at 07:14AM, netdev-bot+sashiko@kernel.org wrote:
> This check covers every 531x5 part (BCM53101, 53115, 53125, 53128,
> 53134) whenever port 5 is the CPU port, tags are on and port 8 is not in
> DT. Does "unused in DT" reliably mean that port 8 is physically
> unconnected and can transmit with a forced link?

Not reliably. Port 8's interface comes from the IMP_MODE straps, which
select RGMII, MII, RvMII or GMII. In RGMII, GMII and RvMII the switch
drives its own transmit clock, so port 8 sends with nothing attached.
In MII mode the clock comes from the other side, so with nothing there
the mirror would get nothing. I only tested a BCM53125 strapped to
RGMII.

A MAC that is wired to port 8 but left out of the DT would get the
mirrored copies. With Rx disabled on port 8 (below), it can't send
anything into the switch.

Florian, Jonas: the public BCM53125 datasheet documents the IMP_MODE
straps but no register that reports them, and b53 only defines
B53_STRAP_VALUE (page 01h, 0x70) for the 53115. Is there one on the
531x5 parts? If so, v4 can skip the mirror when port 8 is strapped to
MII. If not, would you rather v4 enable it only on the BCM53125, which
is what I tested?

> Would it be enough for the egress mirror to keep PORT_CTRL_RX_DISABLE
> set here along with PORT_CTRL_DIS_STATE?

Yes. The mirror only needs port 8 to transmit, so v4 will keep Rx
disabled on it.

pw-bot: cr

Thanks,
Joseph
