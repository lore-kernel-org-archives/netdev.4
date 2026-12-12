Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797094839;
	b=2WwPhCllVoj74BlUdXeJAAZi4jMc5GHI4Y4N2sD+K3NvZ1aN4qwMizXFEa2jytON4I/c
	 ZjjQiwTENuFxV6cBxBgi9UD3xte21DQv1fza0Z0a1+PQYeZgbBfrwr3kieVvIMhBoHoz5
	 UHgOKsQ+H/DeDEevQTrx32j0yP4aJ6p83ZJJrrfGTAVMOruODkB1X0wwPMliTXeeI0lyv
	 RU4UsRh+eIMUbx3Prl5Jh7sMs7Fh9qsVzRWRTwZanc1EAqOpyL8+yctVr7R1smMgVpTCA
	 nO1xEbR2I+S0VUBCk3ls+Ggj0QTnmuY4TZ7DhtbqprtmcRIgtcgGSi8P2lcuJ/GtKOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797094839;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=I13Y5K0cWCyGWZVdaVsmS+4I87a42LL6Uu3FxSOQC1Y=;
	b=tiaNCddT0fFOddjgoIqAWiUpbt4Hu9yrdO7UlOyGXI9GHxp4m6mxoJLHds3tsGzEX0mF
	 aY0SCFIa85vjYLkW8rTYxb/OAALsSLXfOZh3GAY+Pr+IxAT6zw7KYjB9rXVcCy7srG8N3
	 sZxgT3BWudARLVbhJzEuBpawiSmRV5yrTFXS9mJJjQ/tpbq6PCfkaAA5Yp8eDVy363z3u
	 oMYv8c9rpJ0lkfQu3x/J35TE8BuIvu7IAh05qw85QX1MfC7/6fFlGgXXdEOwvEkLTQ4UJ
	 wQkyPaj84gsaq4JydE2w2fGHd2iE+Vfq6F3uMlDogj9fbxcfVGOyVTnTs23ZBG+BudA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ohKOmpBZ;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DD45606A31A
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 17:00:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DD45606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ohKOmpBZ
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c55995a9ca3so224761366b.1
        for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 09:00:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797094837; x=1797699637; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=I13Y5K0cWCyGWZVdaVsmS+4I87a42LL6Uu3FxSOQC1Y=;
        b=ohKOmpBZn71lsDg7z+HC8wK8nWpwEGivkXNCOEyxlN60PhGqaIj4yZQxTx4BL4jt4h
         dRXTY/8nZPEeZ12ixbGn10Rrc6y4e/Ux2mTvKxJr0j2VSp68Mo16z1ShgQsHXcvzyZQ6
         XSsJZ/tWCS/OIcqpg1Cxq8EhgoaGcrofzF272Dpf6topphORCdeJRC6VKJFLqHbe67Pa
         7pQXQV92Mt7p1WkCIRhEpd5q3iqTvIxbvjiSowmBoezTubwi5jmLGpQebOBAsbOMyLgK
         MLEeqpEn6z3HACmO8xdCjpNvb2GJsufpaLwDTPXSy9KKa/roDa+pfSsrNUAG7Zc3Od7U
         gD0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797094837; x=1797699637;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I13Y5K0cWCyGWZVdaVsmS+4I87a42LL6Uu3FxSOQC1Y=;
        b=qrxAdGHit9gSwZtNfhNBo6FDyhTfOMthYich9c5ZSUET8ZDMXSLoQ4Eh2vprUqJgCG
         BsOhpf/LQqOwqJlzK57m76Zk/zTOYs2+dnbmhr/MCvni6WbFOY9fLqO3V6KkCmeJnNws
         LqSD3IwEmeeuABN25vTArl6q1RwP54WdImr+KJ+UIh9Mtb4naHp2FHYyO1yWWGHSKoBs
         sTXfklLr0qUEJClgAjnx75oG5kNQNPy5mJxNu7qOoW46idXcOBogOAIzKuP1cfouYfCY
         tUGzuu2ndJK544bMQ3NfmfWTyKMDMS5nL89cRkZgdcmqDcwcgdE5JUG8B903bg+YEINQ
         9UPg==
X-Gm-Message-State: APuU4Z+tKiz6xRIixsDHBI71xd9Qcbf7B2bQD7bLjxbgfSyUAk5GAsrQ
	YvJKaodnfG6vHhEVoLr6REyHH7/3bCi3JfUifiN0ZtU69U2Hwu3cFGCRrUtcE9erxQ==
X-Gm-Gg: AZFdTZfkDUwyUsSUyLAlBv2rCdWz1h/6gcsyEOYPfq3aMrilFrhPmjSKuy+Jg7lxbWh
	GhvgAfmMfFq4PcRrxmfCk2FHwtNd3eypIrnCHnkKwh7wywEIppvnDnqoIYBZyTk7quTLdg7hwJw
	RA7G3j3BRY6Nc5pkkUdK1ByPeywvIsT7tAeOkzAzEbMT1lpV0qFkBTR/kuDCR2sJwe5IPM5Jl1H
	XpowZfIrLBPR6Wh1VaXCzspskGzu9b6YUj+R31+ssqER5GskJb8O1S/ZCCS255LFr1DbWYz/GY9
	yv+R0EwlUiYD8JiWrCN6zqrwGPq83rfs1FIKaq2Q6FVa+137VmeGvxfW0u/tJN+/OUhD5l1PIwI
	ZHyc4F+PeU0hgvIuuld1Sf0QTYchVXTTQ9vwr3d1YlFMt8hAPdwvlrhDqv5GjDYFBnyb8Kmh2hT
	BJPBX76ywXXwxksdwDxCIZ7e+iuR5shPZluT1iPxe6OE4IRtDxGg1GBnKysNih0zv5yQEVtYGoW
	J7SLP4EzsivjSUXGEhQn5HrhUrIdOuRXpBJyugRbR6L0kFJwb/RvEPt4YSpwiSwq4m5gVgk1Ii4
	/mxAG8ZZnK0AWaVhHcDqQ9MyNSf43p570cd0gc/VZVIGDlVTkDQnW2j3FUZnqLgNYi57dOMJYcF
	504LMTbd2xrA/upsgFz96Ox4PX0Id7fY2R9F/HsN6fRf+nMgy/ifCXQ6PM3ffKBbU/DPvKtVGxb
	9bvx56QQMMloR260+04iLtOuwlonuM0i+eA59KOyFNCuc4kjB4LWiCww/JKA6kk0miapBFafKdD
	yLtUifyFHXc9IeVwQ7HpWn0qKRWb142eyHNxoo08a5uMziLME4C/AqZ5ooBah08EbqfPGmQjeCr
	3t2kyN8kJv0=
X-Received: by 2002:a17:907:d2a:b0:c55:c418:4c30 with SMTP id a640c23a62f3a-c55f3998d44mr87115266b.32.1797094836965;
        Sat, 12 Dec 2026 09:00:36 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([202.71.146.25])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d098560bsm208374266b.43.2026.12.12.09.00.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 09:00:35 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: toke@toke.dk
Cc: netdev@vger.kernel.org,
	cake@lists.bufferbloat.net,
	jhs@mojatatu.com,
	jiri@resnulli.us,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	victor@mojatatu.com
Subject: Re: [PATCH net-next v2 3/4] net/sched: sch_cake: keep short GSO aggregates whole
Date: Sat, 12 Dec 2026 18:00:34 +0100
Message-ID: <20261212170034.4082182-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <87o6awucdw.fsf@toke.dk>
References: <20261205151156.2702805-1-julius@bairaktaris.de> <20261205151156.2702805-4-julius@bairaktaris.de> <87o6awucdw.fsf@toke.dk>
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

On Mon, 07 Dec 2026 20:19:39 +0100, Toke Høiland-Jørgensen wrote:
> Please drop this patch from the series. It's way too much complexity for
> a somewhat-marginal performance optimisation.

Dropped in v3: https://lore.kernel.org/all/20261212165936.4080290-1-julius@bairaktaris.de/

Julius
