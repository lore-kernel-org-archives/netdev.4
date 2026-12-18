Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797585706;
	b=3A5QxMsiVQsdxoewkqwbNVI8jmT2f6Lb8QEVlMrkWW+UjM15OrnBiaQlRJ7E9Ej9Ymaj
	 xXWH5y01yiCJWQrZWjdjNLJj71/1SDAt+mWVax28WZHE9yS2FtiVaMdu5xRO2XXZ59iH1
	 oCU83WkHxON6TUaiec2nKSmJMapJQihRk3qtsvm96SG6EUgCoQ2Y/KUs+5xPxSo1R45k5
	 sYd9/eRVJMK5Foum6CWJKSTxGL+P22kryxQ/hB6XNPGaMXbES/kyrQjwcS6ic2nll/dzb
	 13vbjtuwwwquhfUz9qo7UZ5GFtpA4bVsHOnhLmc/Mx1+R91KU3TSlP2FufKksW8ZGjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797585706;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=UbkCZyLb7uapFkHDbhsMGh8tQqSNXZB61ubPdOR1Nr0=;
	b=Zjn6Hb07+Nrh1Od21wyz3V+sUNhxwseIRC3FeMegDMOp95DVSoP20dPRSeauXdbhkczU
	 aCZZk97tfXz57rjkJvvK8r0YyDHe5MWOpx+8Ues+AznLEElVatPIrP3lhB1GNJQgqEjLO
	 UoHh0nJpaTCi15VCUbeeBl6koDX2FgSrWEvHm22ApZj0DOBWpqSU1eKNSzQ8C3/xQNLvK
	 8dgFQEKVIjkY0vvOhcjvEQuaKiZjG1qCPnd6yrxaOxxS1cPZ8nXXpVBPxv8CX8CXDvH6g
	 p2q86m97ANJ2cn+E16LBCLthm5VzqvRjvTw5iJOzIiKaK9rKomlrnF68PBE5JU6yQCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=oGy0q5rL;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCF0C606A32D
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 09:21:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCF0C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=oGy0q5rL
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c56ac34384bso226851566b.0
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 01:21:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797585704; x=1798190504; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UbkCZyLb7uapFkHDbhsMGh8tQqSNXZB61ubPdOR1Nr0=;
        b=oGy0q5rL4iHbDXW1H6cYa4xLklamS6Nbj/5MJvY6hou5bmO2JTL5u4k7ynyEbCXFOG
         lafKIxb/AmKW1lY8JJ71Q5FfZdYCmp+hePZxMGENw5MthF+NaZbPfXg3Y6RohcwULTK2
         7MXDHGN/QIze+i0gSrKpCk4XAjHRtqzbeCxKpWUUHLMvcFAX7Tx9lR+TfN5gL5nRTmtC
         Rp9QUQGkLLb/4pd7KiHVDU80l4+MjGF/NLLEnaYAa49CQGVvDUbKQomMa6VAb9L9TZBz
         vptnUK1gey/GKpFdz4lA0Q03U8gWQ0yltw7sWIGjfPiTStwbT1LNXSJKOY047+y8kKOI
         1ajw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797585704; x=1798190504;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UbkCZyLb7uapFkHDbhsMGh8tQqSNXZB61ubPdOR1Nr0=;
        b=NdncKJEi3D3nREdOZSqrQ6Czzi75ZKYxrAmLK/l/CRujJw0f1/fKG0s7rhLGhdG8Jk
         IP7oTUpgSEyDx4fIYkMl6zJ4QnCN6kY2E7D4ELfM3R9RurbaxvdLG3wYq26mPua5hdhj
         PDyeIxAM/09NCtOfwpQ+cdsHeXYHh1nob3tk/dQGxvfDqJ5ARASNTJGG3kKZ2ehCXxlK
         NfV09gDRfKZftiScTCx4MfJNkienGlUV8cDR3UoRXqlJVSe+0tLlNUYTQX2okZ6s9ymW
         U1uvHynsjTIqYFfIRGhl9lXm++KWPKYiX205kl5IkEZsV4PJJWYgkAXKg3SgvnA0xTn9
         Sevw==
X-Forwarded-Encrypted: i=1; AL+hErHZpvaIoRg5d9nxuONxukjDBMzoPVe7o7NWYOFa5+qLYxdUEZcKWk/ODsAxXcT4EA/tRY/GRv0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFNDzQTIoUrJD6+tOL9ulJ5ww0gA75Ayvg/Pyof/I7YXfUjrpNW
	/TeBFgptr4zfFfU2nHyfGtYc7FLvSDVRPwFynN0bPs5+D6sFCONM4TiSuyJDE4890Q==
X-Gm-Gg: AZFdTZcRn4XfIC6lNGVyjTtqp8ecNbprY+EpIOj1tzkj8mS1cnD/4cAcDnibJA+Jw5z
	Gk43OtrbBg1Y9iQpC5t/joj47r5sWBGahBzERLCq8QQ9lZiBGOd6dTqLFQ5Tvf1d2j5efa9T74L
	2IPuQbTrixGfPpxRgJKGWOIBP/RuoSJiR3a7mXsg7ZJlLJylSdoA+4TGsJFPBsKF4JfRKEEjGoj
	eiZVa2nuWK3IjczlEq3jLfwQ7TevLpi1ogr3tR6Ooboei0ukwzaXvFcrp6UoVgEYmET/yjCZuk0
	uBh1AA8VU+CmOdAGf5zTlWekqvLD3DQCTVINj/1LxT4LoyFyH9Df/UxbGMEF/U36fJOHhi3MBBW
	+RcqlH+DvHU2jhABpqSLTx4TlKiFYrrHfhy1iVfuE1+pBWCHkW+OvvOszU85PDLrjPN6GxNPZuu
	JPzlKVQ/pngsUluVF0xaY7TBXMKAMnL0Ce035ukTZLUPBkZmgyeAdbnZ2abNGx2wQJD/zglRe8h
	fqxB4HZaVwWEqbPdYIExkoJL0xE2Fh5gd56ourEBHbtTSDWAW8y2CEJZlwEnpxkWD+GnOcNoyGK
	kYwYWZNLA6U8BBttklWivUDyeItM+TGi9BFp/trCE5VSNdT//v96GmBX2h8oz4hrhyx/nJhFgJd
	4Pi4AU2HQb1ueln+1paOoTCaSMlI5/Edwoms6j9p3L5c12L5aREQ5Hf1Ng6PxD902VmX/V9CCW/
	0DdbasWdpWMJU2GohzkfUEbj24jm5iGNGxiDMdsfnU3ZjCbaFRug/V8AstDouQ6MNO0q7NUGS+R
	cMT/TxfquzfeNWp/xd7k0cB8mE5H3tDn7iJcDvuY5IyNz3jSpsxafy2cZACp1OPicdj6h3eC6jt
	efOqCOj013+DeTtEQqNGlLiEkbx1fkDWJi4y3XOwULqkuX6YQYRWhQL6GDSobwhY
X-Received: by 2002:a17:907:72d6:b0:c56:cc8e:ea46 with SMTP id a640c23a62f3a-c56cc8ef5bcmr83232366b.1.1797585704170;
        Fri, 18 Dec 2026 01:21:44 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff2fe.dip0.t-ipconnect.de. [84.175.242.254])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ef3db2sm246845566b.68.2026.12.18.01.21.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:21:43 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: willemb@google.com
Cc: netdev-bot+sashiko@kernel.org,
	toke@toke.dk,
	netdev@vger.kernel.org,
	jhs@mojatatu.com,
	jiri@resnulli.us,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org
Subject: Re: [PATCH net 2/2] net/sched: sch_cake: charge an SCTP GSO packet by its own segments
Date: Fri, 18 Dec 2026 10:21:44 +0100
Message-ID: <20261218092144.1668813-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <willemb.1a14a45cb6fdc@google.com>
References: <20261205151201.2705110-3-julius@bairaktaris.de> <179657318220.3148.12465726452993772879@kernel.org> <willemb.1a14a45cb6fdc@google.com>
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

Willem de Bruijn wrote:
> Please fix Patch 2/2 per Sashiko's Medium finding: handle
> !skb_has_frag_list(skb) inside the GSO_BY_FRAGS branch (returning
> cake_calc_overhead(q, skb->len, off) rather than 0, and guarding segs <=
> 1) so linearized or xen-netback frames cannot bypass shaper accounting.

v2 does both. A GSO_BY_FRAGS skb without a frag list, or with payload
pulled into its head, is charged as one packet of skb->len. The first
test is now segs <= 1, and an skb with gso_segs 0 is charged skb->len:
for it qdisc_pkt_len() is skb->len minus the headers, 0 for a
header-only frame, and the per-segment sum charged it 0 whatever its
gso_size, not only with GSO_BY_FRAGS.

> Given v7.4-rc6, please also retarget v2 to [PATCH net-next v2] keeping
> the Fixes tags.

v2 is on net-next, with the Fixes tags:
https://lore.kernel.org/all/20261218-cake-ackfilter-window-v2-0-julius@bairaktaris.de/

Julius
