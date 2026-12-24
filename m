Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798093978;
	b=FTsH7q5tF+bY3JG9RfOrSUMg8mQ/0+CK3R/6M1OmWqSOnBT2jT39SsZG0HCOlVP/EVpH
	 Hex8ttmllOe5qt5Yw7tLJ1uL0lYMwF/jkxj0LLESOZwGSgWoLOezyQQN7AdaF6f/0BbFX
	 sT53c25O2t9VnYyUGTn7NiaPTyzjKgFuchjaxF+8rfs8piyBcqxjPz0gHMREffWiff6qf
	 V6jYKM7c0bTaMKkRwJOz8oPic8BbSRNugVSnU6OaN4y5dy9NjlW8Z3IR/vEMBIJ0NeHZD
	 09ZhQ8QBP5FrF75h5Z8VwIDoL3zij5sLa6qIeftCTv0Kaoyt7oSpssijZ3kO0qUuvzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798093978;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:In-Reply-To:References:Date:
	 Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=ajhSdbTWrN+t3fRP14ok6Ayyw/OZLfG4787PWnXvly4=;
	b=hfxWyynvMHX1qjgMLekmIZx/RYwBIpDUw2WDj4Ln8jOVIpXbQ4WlKSo9zGOpoB1rakwG
	 PElTYFS/NWwO/YgnlUFueR79Ga69OA0H6qOj43zuG6jytq76ql0uJo2L6+mG9zOU0hzjN
	 Cl7DV1Cc7s7pOCtlUZn4LF43TIZD9etsiIgwiODCwXO2pnlGBsbLs8PmxpmVL8aHGsA8E
	 9WS56rofMFbM8xxEwzFcLb+76q55iYMQ1TFIgav4Y5XISVBcSGAQcC5I04anURaZaXJbZ
	 /jWoTyUsaQxED6SzfZZZ8y+HZ7HtOtPdDisp40j6v1mllbjgb06TNbGkRzIBmn+zibA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iDCAXYBq;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1477606A33A
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 06:32:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1477606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iDCAXYBq
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-15ea896ddc8so3144949c88.0
        for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 22:32:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798093977; x=1798698777; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ajhSdbTWrN+t3fRP14ok6Ayyw/OZLfG4787PWnXvly4=;
        b=iDCAXYBqdl67diCfMMpkHOHuHyaZnBZGU3R8Z82RGugQqgmkSy2KOOCNQ12YH+js2H
         n1j2xwGylku3yu93Y/NkmI/Fr3JxQWBfOBEDnPp4cOBmMuIQ77dF6MUYwGlkEj5fWRRU
         VPfcOBBG5v4dtWkq1j8Vw/Oir0kj+FFe1F7FQj9dyIjIX5M77+fi0zdzSdLtn70f2eEe
         3DyMre12G1afew+tTWNDA3HfhB8tcqAV8ttjRvJzl5m3/EOUdPfYKVNdIJhiwSvbooxb
         6m/ULy6DA8YcbB/rRi16J3KuDP3yoCLMYhwHFR7XBDeJD+lNZCDFlIT5a/eRmI4Obgif
         2HvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798093977; x=1798698777;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ajhSdbTWrN+t3fRP14ok6Ayyw/OZLfG4787PWnXvly4=;
        b=DRM6UqF8n4BmVMQgBWXLTSvOjN1/PSVr8uhWcswt8wQDKS9P3jeMPo+rH/SHxFYxDh
         xCQvFl7SANoo4AQps3jJvB05cKTMUOdypHJKTepGoTjKQqlTi1pelaXtHgERsCnFHMFf
         yuN6Tw5LHrrbqu9+ipc7ckt+H8KKMzm++i2pCKKXmSZt0uLInvGotjx/8hfD5i8pIQz3
         O+R4sXZvoiWqbSVGBN6wuAx5XhOHeB9SesJJ2i16f/ikhxFg4UWgxUqv4hoyLEmdFzJh
         jpjjHeFwGv3vSFO+olZRAgwCzrFYjGyVKhxBlAqgZGFfCwNeGjjRcIM7lT7ZIKxUWrvi
         5JgQ==
X-Forwarded-Encrypted: i=1; AL+hErFClRqcW57CMzu4werOjRhGVkBTWb8kBXC7Biw2US6cCBR7VjJ0wToi7PomtRMM4DBnTYEDAJQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFK37XikcZbIgs5eihL+26kYvDRnpRJTh2peYNKqTbZMmsdGF2c
	+2Z/lwgmQoR9gaEK+RIekrRNPVnAjEOm60J4bNe+eyepBGjy2Ix/Uuyb
X-Gm-Gg: AZFdTZe1lNEyfg2f7xmI8df0MDETsNa7/madFlBXRQAnzhCPTAwoH6WCEmUCSi9O6TX
	PdcYk56t+6MQazyMqohd243P50rPzMnc9C5PaYTztfKSDv6ofvlxCke6PXVPolw8Rg2GMfRNxKC
	aa/qGWMQUk3VWR5V0hg02/RcV/mgQVgCnNrxHu/e6rWOizN62+v7zE+Lo2IdcS7o92xKp3K7KwW
	swpsvS7UloZlxCSMdwzBVM1Ilu2VngeAXvlXDVQFWqFtN/r5YgNIYKqcxUH3o0V/29jqPerqr/m
	AnmZCbN3zr9I5+usQy0fRuSItaDOQxnw02ITzN+B4tgV1UbtJNLPQkexUj9NQC4Z7lLrJJcIGGe
	UWzdpUtcWK6PH4+LOLnRuuEZDh4P/OAx4vIsrvMaE4mpQpK46JVkfGaAU/Ol4H1gqL7IS1uqQiX
	2U3yO+u2xTEPZwMYfHyO1djM7gyAVoZLWBSkEJ7pJM95Zd48UwimS36fq+nuu47BhSxw1FJTqTY
	BIqm4h3XoG/JZbeDp+IP/Wej2jKHPvVCkjradSFyO7QQ8QL/e4u8KMp7uFtvuCwhct4wSpV2weC
	e6H1pzQ3DW9K2zUPO4QE517nGdWVae2Joeaaf/MMNvod0KqpF038xmWWIGxpWpCUWTML+j4HhX9
	z5j/BbHklygTMHXD6ZxWs9q/fL4dGCleRoT4s+uadIVxAGB7LLenm1l2af0UugG1qE8+g4gTrfW
	LRKMDfxss=
X-Received: by 2002:a05:7023:c9e2:20b0:1a7:7160:ffc8 with SMTP id a92af1059eb24-1c9b6883eedmr7124144c88.10.1798093976706;
        Wed, 23 Dec 2026 22:32:56 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa ([128.14.31.132])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c452cdfcaesm37302386c88.2.2026.12.23.22.32.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 22:32:56 -0800 (PST)
From: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
X-Google-Original-From: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
To: Mahanta Jambigi <mjambigi@linux.ibm.com>
Cc: D. Wythe <alibuda@linux.alibaba.com>, Dust Li <dust.li@linux.alibaba.com>,
 Sidraya Jayagond <sidraya@linux.ibm.com>, Tony Lu <tonylu@linux.alibaba.com>,
 Wen Gu <guwen@linux.alibaba.com>, linux-rdma@vger.kernel.org,
 linux-s390@vger.kernel.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] net/smc: update link references in smc_cdc_msg_validate()
In-Reply-To: <20261224055825.5963-2-mjambigi@linux.ibm.com>
References: <20261223170145.74857-1-zhuruofan.zrf@alibaba-inc.com>
 <20261224055825.5963-2-mjambigi@linux.ibm.com>
Date: Thu, 24 Dec 2026 14:32:53 +0800
Message-ID: <179809397342.21664.6694236168616383509@alibaba-inc.com>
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

Hi Mahanta,

Thanks for the detailed review and for catching both concurrency issues.

On Thu, Dec 24, 2026 at 11:28:26AM +0530, Mahanta Jambigi wrote:
> Nit: the received sequence number is not stale. diff < 0 means the
> peer's seqno is ahead of ours, i.e. we missed CDC messages.

Agreed, fixed the commit description in v2.

> Please add a Fixes tag. The ref imbalance comes from 20c9398d3309
> ("net/smc: Resolve the race between SMC-R link access and clear"),
> which added the per-connection link ref/put, not from b286a0651e44.
> And since this is a fix, please target net.

Added Fixes: 20c9398d3309 ("net/smc: Resolve the race between SMC-R link
access and clear") and targeted [PATCH net v2].

> smc_lgr_register_conn() publishes the alert token before
> smc_conn_create() takes the link reference. A failover-validation CDC
> arriving in that window reaches this path with the socket still in
> SMC_INIT, and the smcr_link_put() drops a reference the connection does
> not own. smc_switch_conns() skips SMC_INIT connections for the same
> reason. Please guard this path too, or take the link reference before
> the token becomes visible.

Good catch. In v2, smc_cdc_msg_validate() checks the socket state with
smp_load_acquire(&smc->sk.sk_state) and skips SMC_INIT (and SMC_CLOSED),
pairing with smp_store_release(&sk->sk_state, SMC_ACTIVE) at the end of
handshake in smc_connect_rdma() and smc_listen_out_connected(). Guarding
SMC_INIT directly also avoids racing with smc_conn_create() before
abort_work is initialized and with smc_connect_rdma()'s unlocked
smc_switch_link_and_count() during client handshake.

> Also, the RX handler only holds a socket reference after the lookup. A
> concurrent smc_conn_free() can drop the connection's link reference
> between the lookup and smc_cdc_msg_validate(), making this a double
> put. What serializes these?

Nothing serialized them in v1 -- that was a real race with both
smc_conn_free() and an earlier smc_conn_kill() unregistering the
connection and decrementing conn_cnt.

In v2, smc_cdc_rx_handler() keeps read_lock_bh(&lgr->conns_lock) held
across smc_cdc_msg_validate(), and queues conn->abort_work only after
dropping conns_lock (taking sock_hold() before unlock when aborting).
Because smc_conn_free() cannot reach smcr_link_put(conn->lnk) until
smc_lgr_unregister_conn() has acquired write_lock_bh(&lgr->conns_lock),
erased conn from lgr->conns_all, and decremented conn->lnk->conn_cnt:
- if the RX handler wins conns_lock, unregister blocks until
  smc_cdc_msg_validate() finishes switching conn->lnk, and then
  unregister/free drop conn_cnt and the link reference on the new link;
- if unregister wins conns_lock, smc_lgr_find_conn() returns NULL and
  smc_cdc_msg_validate() is not called.

Inside smc_cdc_msg_validate(), conn->send_lock nests under
lgr->conns_lock (the same lock order already used by smc_switch_conns()),
serializing conn->lnk and conn->out_of_sync updates against
smc_switch_conns(), TX paths, and concurrent RX tasklets on other links,
and smc_link_usable(link) prevents switching onto a link that has already
become inactive.

I have just posted [PATCH net v2] with these fixes.

Best regards,
Ruofan
