Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798922627;
	b=rsw0UjPrNvHCSPUJYrSQ56n9UFJOhYCn49l0smJoAgKMbvoOkomm7VNKv6yks0RBWDCU
	 lwyoq7pSh8iOUSKxHGbfaTXOO2dvjaC5vRgC7gXj20aYqJnMfSkPgxH+IOjDGkQzI+41Q
	 UMCvgKsXRV9XyMnJX0YrcZ0VxSo8dkRVbmAqb06RkgRA8Px1pKWjjs9iQicSDqC9Sbj3g
	 DaXMj7nc7BfwLga6RqDU3PJaUPgYrU52WTw9cBAflRhqWwcYh5lAFze8TZ2e29bvDRANg
	 BnBpdc91ezCBaD/0GYCg0doQ+O7aUX4LAc7SzpojkRpkSEEvT3yrKLtK5z1b4mRgpxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798922627;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=0BEuUeDfvVt526ZgbbgLbbmMSJ+K5dN2vpmx5DGGT1k=;
	b=CTnl+USnizkHCDdXyW+SLh99mkZpGR48OrkixZ8r+guelVpMoDaWrqeYiPWiNUEqSuQI
	 6JY0c/5dtAhnFvwh6oqPYBcEEWMjRf+hhL5mn4eg7HBmMvYSoQUQx5N0qNG/Ter1z4eiU
	 NQmqTGQyp3i+OYgp78gEhJjCUEg/H1oLuRV9XX/siDzUWXoIkj530hDaa8TNrbeqV/2Ky
	 i8D6IjguJwEZyxX+Q9ia85hEPPB6EBw0YEQq15QN3o7vi4SeFCRx/XkKKK6pgXWBxEhWQ
	 VSZbujOVtSicikIlmb/oc125Tp607koSy0SNReR2Bv7VmN5C1okNaJLVDxwB6b7rEaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=hWsG9cZu;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91E5E606A31F
	for <netdev@vger.kernel.org>; Sat,  2 Jan 2027 20:43:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91E5E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=hWsG9cZu
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c5a7fbba3ecso483624966b.3
        for <netdev@vger.kernel.org>; Sat, 02 Jan 2027 12:43:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798922625; x=1799527425; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0BEuUeDfvVt526ZgbbgLbbmMSJ+K5dN2vpmx5DGGT1k=;
        b=hWsG9cZud1ZZ6DaPHG1+KVUkH53BvZxXuRxFrC8Ezu3qQkMpeKQutoIDtzJZ302oP1
         fjplI2donXOuoFEOKFIe3V36bchb7aWj7H5R1iM1sIAbEcUXP8Af25jw2EjLRMt/sxA0
         bYoxdaGamGs0ImvNtyZnjLWvAhS8ZavEeK0EffANBp5EKVF8x4v8XLeibPuOrreCcM0k
         eEMJEdRW3KXoqLVZ1h3337XR+9TXInkzOhKLFz+Bp3g0HiblON1PoGumuh+7rqMYcqcH
         +LkT3ZrOpwtv3aa99yQnXXpvnt9lWt5vtUcZJnoANEf54bm2LrMOwaYvH+IkVrYiopph
         Tc6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798922625; x=1799527425;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0BEuUeDfvVt526ZgbbgLbbmMSJ+K5dN2vpmx5DGGT1k=;
        b=QJ8BKEMh2Npc5JxSiv6x8xKWLkUlqVNN7PzUJ2ywrlhUIgMFlKwE0tW5WWND4y6iyD
         nCdzr6t8I1r8nlyLIUSFyVRiAI9zZw0pP5T3ZYAHBxnpq9zqtdjqsYlaYXwdBJig5oaq
         pbIEGwXlUcBnz47byCSN2yBXlDLid0oGn25Mw6+jdE/OIAC1aK9iCdOqK7S0ewmxxztA
         4WootllCSbj2tZ7Xdp9amZX8eWbkogvab5u8gj/zbkloAo2EfIaEBScrg5NwLy9ehTIk
         oh+XG4uefPQSO6OBGGsa9NHZnOGQ1DHnjMntEY5a/IfzWFHgYWTiSfilke5UdGDYdTvX
         0grQ==
X-Forwarded-Encrypted: i=1; AL+hErEhT/+s8o+FdfBr4sPJFIQCUCPR8/AhGaDKuFEN19wb8jZCC4HM8G7ux1FqAtxbQUfSEsU1qbc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFapl+1I5xf55IcbetqSZ+2dF3a/Y0TpzxVl81Yxd8h3Z9LXXOh
	3s+yfLUNFHHY/vw+r1nw2tqZcVI+7XQE0CYM9CfkxsjNAlqpfmv3D5G1YDTdpsi4sw==
X-Gm-Gg: AZFdTZep/Smx9W7480+0TIij9MGXynrtFIGGs3Qppq5rSwkWBTGDzpxQUFfkVjEc4cw
	81WAEXukJ4dPoc8v1kZBsyRF2y4Qz6u1P2WoqV7fUx9qlidABtDDHhxxqhrV61VY17DXVtLUwqB
	MJaR5nftkPZ05RJpA1KVz+5BPvqdUoPHRLJGeodzBMOieME0DjSamA7BdLRya7AxWFGpDxn3Jlm
	FNUHkR/84/G00j0uPwM6W11HQjRGZmkMB3YhxuIq663I6ehmva5vdwmXf3l3QwFdgbhKNo/1fFi
	ClbX/yUzZkxGvHpEdtO9SQO4qvhslskbhJRkNIP+VWRbqUGHU0xHQkG5jQy5MXM20hsnQN/Fm72
	Vq7V/EX4VwLkcCmDuuAyoXBdjynnABokTgiq7aHi8w3h1WDTXn8Hie2yDyX1DHbNQ2jXU36DeI6
	rG+cIl37MhWoCFjRh2GF/9EpY+hN+zxml+GTNqsQVPMPuD1tY1S7wOaHr+NHNehB3172FRnLmWL
	Q8A56unpKK3QXPIKr5cX1sod32eNl9046pfQ4e/ls4bwRNOu5CPEGfHJv3zEPQUcgyvp362XDFU
	b0MDCzXMM3lBvdOpeu1pxVstpNV4BvT6nYkLq9+Kxv3vEPwpLFGxvXV3csIcx6X0Fn7OOR5u3tK
	aa/NHDYWt8/x4V4yAnZtAqBoqud3IpLcVWkOD5/T9Qn/VQ4k3jZwqFB3A9DC4jM2+yRzdeBSFUO
	4tcUnoX+SNyPsIRGkPNU5qSW+Wvq8VNS3ZvPgCkINihi4zmK8WM/vZKQRvZKpzGuTa+MbXMIoUt
	dtW+A8gKX9EjC6MOrw8+Gdkg1oeBBMy1dqYrVhBrduf943t+va0INWpKwFwunN6mM7CXgIVv2wb
	vYw8ABzC3L0n7srZvT5TWoF8hkFXCtbETshXA4JtJWNDxz34iwNYQVGw+vFlK5Bz
X-Received: by 2002:a17:907:7b82:b0:c55:a0c8:f8fb with SMTP id a640c23a62f3a-c59ea5fdd48mr2104141866b.7.1798922624673;
        Sat, 02 Jan 2027 12:43:44 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff9f3.dip0.t-ipconnect.de. [84.175.249.243])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5c9b6asm1312022566b.24.2027.01.02.12.43.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 12:43:44 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: ansuelsmth@gmail.com
Cc: linux@armlinux.org.uk,
	andrew@lunn.ch,
	hkallweit1@gmail.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	maxime.chevallier@bootlin.com,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v27 03/15] net: phylink: introduce internal phylink PCS handling
Date: Sat,  2 Jan 2027 21:43:41 +0100
Message-ID: <20270102204341.1900963-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222-phylink-generic-pcs-v27-3-b8ad23a7bcc1@gmail.com>
References: <20261222-phylink-generic-pcs-v27-0-b8ad23a7bcc1@gmail.com> <20261222-phylink-generic-pcs-v27-3-b8ad23a7bcc1@gmail.com>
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

On Tue, 22 Dec 2026 17:17:59 +0100, Christian Marangi wrote:
> +	list_for_each_entry_safe(pcs, tmp, &pl->pcs_list, list) {
> +		phylink_pcs_clear_phylink(pl, pl->pcs);
> +		list_del(&pcs->list);
> +	}

sashiko-bot is right here. This clears the PCS in use and leaves
pcs->phylink of the others pointing at the phylink that is freed next.
KUnit under KASAN shows, after a port that was never up is destroyed:

  BUG: KASAN: slab-use-after-free in phylink_pcs_change+0x25a/0x290

With the switchdev driver I'm preparing for OpenWrt, an IPQ8074 router
loses all four ports when the MAC is unbound and bound twice:

  phylink_add_pcs: PCS already attached to a phylink instance
  error -EINVAL: port 2: no PHY

Its finding on phylink_del_pcs() in 8/15 is real too: pcs_rcu_state isn't
armed, and a reader can still be in its RCU section when the provider goes.

The diff below fixes both; the ports come back each time. Its first hunk
belongs to 8/15, the second to this patch.

I used Claude (Anthropic) to help write this patch.

Julius

--- a/drivers/net/phy/phylink.c
+++ b/drivers/net/phy/phylink.c
@@ -2623,7 +2623,7 @@ static void phylink_del_pcs(struct phylink *pl, struct phylink_pcs *pcs)
 	}
 
 	mutex_lock(&phylink_pcs_ownership_mutex);
-	rcu_assign_pointer(pcs->phylink, NULL);
+	phylink_pcs_clear_phylink(pl, pcs);
 	list_del(&pcs->list);
 	mutex_unlock(&phylink_pcs_ownership_mutex);
 }
@@ -2977,7 +2977,7 @@ static void phylink_detach_pcss(struct phylink *pl)
 	mutex_lock(&phylink_pcs_ownership_mutex);
 	/* Remove every PCS from phylink PCS list */
 	list_for_each_entry_safe(pcs, tmp, &pl->pcs_list, list) {
-		phylink_pcs_clear_phylink(pl, pl->pcs);
+		phylink_pcs_clear_phylink(pl, pcs);
 		list_del(&pcs->list);
 	}
 
