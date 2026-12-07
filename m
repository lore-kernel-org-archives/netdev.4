Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796639369;
	b=z2jXxhXZdOqvRDyTYr756Kxn6xB04btgPVKlLjRExBxo0x0NKHVIHOsTo+pvVh2vT+r3
	 cPMNQEjcwSDewryiOkrjhjXp/glIKn+zMZ0CcclWUkF8DYFePIXVMaEq12vEm8c6Ux4gI
	 Nz8RNHbECu6xzWijmMrfPFxHEFKsq2/h+xBoccM7eRh5SSeeof0rpGYal1FHXhf4spOla
	 cBQGgE5PnK1NbUJCRoJCGUP6JbL9f+IWhfhrsh6cdvj+lnudSZRsszCXb/aXTC5Ik222s
	 lnS9e99zOGE6mzz2wwWk3bZpgbJMPGpjKMOrRSSlNkVD3dqOUhS9BJgMehe/pZgTekg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796639369;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=q6MqBXbUcC5iFPpkpQFirq7mMtLJDhG9TeK+C5x0r/A=;
	b=LqB9YAXPkUulf4YVG7YxylaXXpQV/aY4Z+7HKTy5IsHo8XmBVMsb5a/Tt/VspDLpl+OX
	 OmNAmnrcYwPY/JPXngNil8Caug0frtfz01Nvw3GQBnW4APNUoGOYe2Uz53aF4hMkQ3V7r
	 og3B4owvNciUS56F+nBheo6z10bOX+CqQHOfYtenTskBJt8diuDzlIfNApN8lYmncQuge
	 EhGNKHuUZGS/yvUdqj+/Z1EfdKQul55PtegX9rSolgIo8A+LyQDcN4bS8BY1pqGAILNsL
	 YFcJTG84xiwiEqVCSdV9hYEVkloWsedOn7tMG03VgTM/syAJ/OpvcZgj7KC4QUZF8mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=TtLg5KYF;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05CBA606A31F
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 10:29:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05CBA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=TtLg5KYF
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c52640e8b95so398978766b.1
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 02:29:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796639367; x=1797244167; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=q6MqBXbUcC5iFPpkpQFirq7mMtLJDhG9TeK+C5x0r/A=;
        b=TtLg5KYFaHS0VyCSIMOfH15SEn4uhZUllnZR1dCnH9dF4pIKJhmhkWmv/Qvxuq+0wC
         YYT8xo1oNHUB2kyJ3BbYUtx/hlYqONj8CBYnJ5sgf5+P1Bwa6EbMvdkclI0hrjW2F+J9
         jTD3JwG15/aDmk9vXtoJ5pTnjVLHAsXmxiZtU0Ln0HONDNxmbR8pXY0B5BqeFig2wKQV
         q1Us+xnPHup9zzf3cIjEDS1foAvLysO0d485v+wCYvqrpzDQ1l1av88Ivu8F16EODFq/
         Ubq6ulasJTVEkL+Bmuq7BnJ2pVeTwkW9iw6TpLQ71cjOGAutoE5XSyRK+PvBpl5iefbC
         Xg3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796639367; x=1797244167;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q6MqBXbUcC5iFPpkpQFirq7mMtLJDhG9TeK+C5x0r/A=;
        b=gB2lkWpVaS0vurJxerJ1IL2oG4WQuLha/fqbApZlC1ziB++pneXBTJwv3q03PvklXj
         wf75l2VgdRGvbx1iZOzJwEPISG9RB9G+8DG/RmiTDwnFdWhtTa09RRmOUyYjpp6rWbZH
         Q0b4OYa0NQzDY9Dln3sSs1DQOFMnLxUi9Gk2GXv09j46n0+Fd+YX1li4/qyaH+WOE+I4
         QVJ21s90Soxscu8dM3lBcg/rmo6k2ghK2zfTjsehvJOq/XpTYZmMDDIQ5WVq0TBiLzO2
         yIrEPoPUOYCB0hZ2Cy4KqVEsqJsfRjXNr3ocjK7GUZf2VHc9Mfuqcc+2dOc+ev7S7TqU
         clMA==
X-Forwarded-Encrypted: i=1; AL+hErH+QrjnLpU/6Ri9A7a5IsBhPkamqxgOnBpEdUivFV45hSZiSd1CPUx16mrE6ja6C/Wo2eByaBQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/zrakb26eiW7Gy/V0G8PA/N9kjIWoUHuSGKRVhnGYNS7o5yLTP
	cGAXtvntcy/eLmIJyFAlPV4Q/MP54pEDHgMNl5IW6Ok3OPva8kF7Pt78lNWdeOUERA==
X-Gm-Gg: AZFdTZfqlj9pqBOBrKe1VztMFy4UGN2MO4em7qrZ162nmgwjl4EShcXjJ9SrsqCGPBd
	Z8cyufASN3eDyr939u3VY0t3vBoxYuMtQ3vL+l9zRUdRyBTfUWENvUL3qlwe6YQr22ar315VTIt
	MTvQDy9yl0ylaOR0Dla4xqizcSSJ2ytzmf70ao8K/DnvLBs25OZseAdzb81Tky5qgORi9yKzEgF
	aIZxuZJcMuXT9HHE7OTL0DfB5ByuL4etqQ9NRD5xI5mkL4d6UCPw4Qq1APUg5QxsCHxUUjQ4Avm
	12dj8+N1J0Rn8swz9AR1EKsc2GQPpRYy/vLly5FN6DcspCAeizd9NIY7SY1N5lrUPi6wfmMcA0N
	OEI9OwwGVe+V1ItKDYcibLH7/QTyPOOvULxPr4kzw0rJ1R/8EQU+tBtQ3MwkZ6Dr7H1CYkd4V2V
	IJ0c2L/c1oAEYFSTrfX9mD4vYsFmm+RJR4m2xmHosuKny/e6rOBsoAPNIHwHQs0BULW7wFg5pfG
	SWEEpEpH1BUJqe0n6wHOTzY3yC8XS6PPegnCHdKR4NNkBKUvAnWW4yhknDXXVIIYJ4D7BS0N6Lc
	hLqMJSkvD6yZHEsMrB0aQ12evhNx0cXI9XlmeGCHhlpnWPu+cLVWGby7Ff29+PfunQoNydaqrpk
	jSDpdMlFDfcyjw+zW0IOXxCj5RqWkcB9m0GGl/+UdtO9aoUVHBA+GdMDb3TWyOGXoBZTH+49VkT
	Chpg7LZAb8fOtemIRja/nlKwW9w+OpS9I/gy+mt7wWBqy1weel1b2zJCqolh9/v5kzFde7p7o47
	Go7C2LbvWdrN0JWDSfXs51nYf9ebviWgaczIieAYBrjEzaasAQhrVUOq4f7IniUgSSdP4kxiAzG
	LDPS5rXLTQ8=
X-Received: by 2002:a17:907:2da5:b0:c52:76ec:9dde with SMTP id a640c23a62f3a-c5276ec9e81mr529600866b.34.1796639367258;
        Mon, 07 Dec 2026 02:29:27 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.220.22])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525afa332csm408867166b.0.2026.12.07.02.29.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 02:29:26 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: olteanv@gmail.com
Cc: andrew@lunn.ch,
	netdev@vger.kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	alvin.sipraga@analog.com,
	sdf.kernel@gmail.com,
	linusw@kernel.org,
	florian.fainelli@broadcom.com,
	f.fainelli@gmail.com,
	paweldembicki@gmail.com,
	tobias@waldekranz.com,
	daniel@makrotopia.org,
	linux@armlinux.org.uk,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v2 0/7] net: dsa: bridge numbers across switches
Date: Mon,  7 Dec 2026 11:29:27 +0100
Message-ID: <20261207102927.3755632-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <axZ3u564gg6VdjZN@skbuf>
References: <20261206100504.1409651-1-julius@bairaktaris.de> <axWZAlNxFFH4Vko6@skbuf> <20261206230910.647001-1-julius@bairaktaris.de> <axZ3u564gg6VdjZN@skbuf>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

On Mon, Dec 07, 2026 at 11:53:49AM +0200, Vladimir Oltean wrote:
> There are a gazillion problems in this world, but as a general rule of
> thumb, if it's an LLM that pointed you to them rather than they having
> real world impact, direct all such patches to net-next. dsa_loop is not
> a real world driver and may also be used non-real-world conditions.

Understood. None of these was hit on real hardware, so I am withdrawing
v2 from net. What the qca8k tag_8021q work needs will come to net-next.

> Also, the stable kernel (to which 'net' patches will be backported) is
> supposed to be stable, so changing the locking scheme of a framework is
> a major decision and the justification must be strong as well. Please
> consider updating Documentation/networking/dsa/dsa.rst with the locking
> rules you want to propose, explain why they're this way, and please
> hand-type that part.

I am dropping 7/7. If I come back to it, it will carry the dsa.rst
change, written by me.

pw-bot: cr

Julius
