Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797984200;
	b=e/jQcmLTSGgo/jEkwWKyvy7aLb9YzXrJAXHZL/KCRayrnxvHVsm3ImfW0N4P57+4glTG
	 uM68c49Lj1XzIjP5t7arvVYfY0ibTLFxO3P/z/2BOkI5OECKUXh0D3hDuo87Sy85Jf6yI
	 d8GAddpHpRXKS4AhmUTMSeMEYZomzexKiZbeTJa50gQn/kWEspUIi0NEJHMLWuJ0fTih6
	 KB7Crr95yaW2qa/QVS7+91mrdVS1WmpmmrVYRN8u2odAPtctgwF5CqWUjTnCPMnh5c+bV
	 E9YyucZ1d//ZGDr9qOeuTZkp/AeATZmaR5bqlmdeJyBpxB/q1SqDhxKDmV/6C1N9OCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797984200;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=mFNK9qd7n6czuiWQQmZm+Ocl2mN9kWPBzjx9HE9/QHg=;
	b=P0BSnPtComI+RsSVcCTTUu6PeRW+49DU+EeonRSH79IYVFnh14BZZWfolLtCLumkje+U
	 c74+adH4wvK+5l6h3YXXgiv1e8H7By68XHsot89rnPDLRHyhUKqR7j2qLg3JQUJt6yPyY
	 aB+4ovHFKWheWJ+/A72CJK5D+Sk+J64XDCYc3Wkyx7Sw7UcygP+KVwS7yHJJh6BTqh5cF
	 InPPJRbe1HRpX9A3M/vE7i5kL1XWEEMhZQL2LknVVUsTz+dT6vTcnE8TBeckPabn6lmtL
	 +1429y0mo5QrknMrSiomw9dIvvb5U8c/YArJ0yFgGGG41ST6RXeCHv+nlvpkeizwbpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=Q1jY+Vo4;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42E20606A31A
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 00:03:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42E20606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=Q1jY+Vo4
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3bb719a2acdso788867a91.1
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 16:03:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797984199; x=1798588999; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mFNK9qd7n6czuiWQQmZm+Ocl2mN9kWPBzjx9HE9/QHg=;
        b=Q1jY+Vo4jyVDnvIglWbWCDbBuzUHHhARne7Zb39GIi5ac1M7NwV/iP0f90hXqGICwz
         Akv7pxi1Zj85nVbcwnwAmxex5VJEQ6MdOAP91qiM2yM7vFBpjdjKjnsXAQmBp1DRSyHv
         OUK7ZMKcsg3B3uYxLMrl2a0Vpwxo7ioJYdEA7ClAmO5uEibZC/I/CbRvklmclAEKwpHK
         OwoF5GL9xVyTmnz+gCmfSPdvC0EruaOyecHntXg4rJTwNXQ6l5yzQKvMeYlZxR6suORv
         svJ6O81pCXxPiRKqlzF0WzCUn1m1AsZviDUVrLHiLCP46bSjOIMYAx4mU0FLvq+Hor06
         ym8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797984199; x=1798588999;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mFNK9qd7n6czuiWQQmZm+Ocl2mN9kWPBzjx9HE9/QHg=;
        b=G6qoxtdZOHfzw1GRjx+gIoHONUYHaky1AO2BEjXvBxvmH60yvrBBnxfhJgWEAJ/Tmh
         OeJAPxsxE/zdYwDRuNqyWRqc2I2mB3nw1in6zdIWy6w7pqZuJWcliDHmgYecd/VyUOFf
         2pp74m7fA8zuUiMprKtzzj/pLZukvfzkv37ZB20/bfQG03YSibG3QGXZK9MsnpGbU/rV
         KkuuhLx+bfJZPgcRqP1uzop5x8ZJK2ZNHopc5SUR46YpjOSDYWIgYfwqHkgU+jX0eZHc
         UgjpaHsORDahc/bpKdN8v/zwEnaPLaHmJZOZ0qsqDUTgM4hbGCfrVsPLY1syVg7W1me0
         CZgg==
X-Forwarded-Encrypted: i=1; AL+hErG9voSe9Ndtauu/6awhp4Ou7ayEFG/2ERsTaouTF/PAe+UgZsDzAnxxVb3ba/PNJ1nBOQt6NmU=@vger.kernel.org
X-Gm-Message-State: AB4q+uElMUuBSPOpXueYAnRB0t9O6ncesSr31rfMyNdj3jrIwdepy6x9
	X+wTvDENvCRQq7cQffilblUkUSm9FhzOrrn+lb7YToQAlEr7oifq2Hw8y63rINAqMto=
X-Gm-Gg: AZFdTZfwlQzodGVemTrURSOOt1Gi8Obb7V2ViKUt9u9smdXJtBhBqw6jhl2LN8neETo
	2OH8H9K9YeR16WnjZnNoEoiGZpDwkzEHSxzSU2KOwxwvETj9bvU2nDrVuAYfgotkvFarqpLlacx
	2KTxxgXOCsYWhcT6Jk5UngPX8qV9AQXDOppRmSiOg5Q9RBrggDuY5o1siPEtA1DLrby7XV8ylh3
	B+lWmtDT3ETn4HX9K0ltMviHp/7+8vb8SZ3oqOTSQQwPdLxIA+vb2i5wMVE8mbVNLT9LlhCbouV
	cYqQoQBt2L8MjuKFzeDJ1Gdy6eBR/l6V0Fzr0327gPzfVejt+Se5VutMGDzlqQzv5Ctn/2JYOSI
	HY9anMQ49OAfQP3LY7yIkAHvdcnSfkQHXEWWaucmDkeav56wAT8jhkY0+rH8ejZqbFOTfKCmCud
	ouu1rDE1no4yEeOkO4Izeje+79sFhbkRmmzlLg54Jaezp+UUUsRh5h38O9Gv08ghfwmCJso0wea
	Cr0lMsTaN5zzjFfz2Rnl+kOg4WrPIEicFwwJ3/WgntFHJ2EJ7TlU7XL1zghMGZksloC6BB79HMT
	a10uadCMU7EkrdKoy41Dk82/Y3TNHN7V/SOzAv8GuBBkNSQiMs/GVB7dx5wgBCu/9nnGNEsA8iV
	vSqcrSPVEKtB3hNCNO1Swm5PneSPo2zhlAkk=
X-Received: by 2002:a17:90b:3f8f:b0:3b9:9252:b42f with SMTP id 98e67ed59e1d1-3bbbaeb8431mr3367188a91.1.1797984199404;
        Tue, 22 Dec 2026 16:03:19 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6848067asm8535707a91.4.2026.12.22.16.03.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 16:03:19 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Jacky Chou <jacky_chou@aspeedtech.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Joel Stanley <joel@jms.id.au>,
	netdev@vger.kernel.org
Subject: Re: [PATCH] net: ftgmac100: Fix use-after-free of NC-SI device on remove
Date: Wed, 23 Dec 2026 00:03:17 +0000
Message-ID: <20261223000317.3962764-1-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <20261221-b4-fix-ftgmac100-ncsi-remove-uaf-v1-1-a69b2dd513b0@aspeedtech.com>
References: <20261221-b4-fix-ftgmac100-ncsi-remove-uaf-v1-1-a69b2dd513b0@aspeedtech.com>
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

On Mon, Dec 21, 2026 at 03:49:51PM +0800, Jacky Chou wrote:
> +	rtnl_lock();
> +	dev_close(netdev);
> +	rtnl_unlock();
> +
>  	if (priv->ndev)
>  		ncsi_unregister_dev(priv->ndev);
>  	unregister_netdev(netdev);

There is still a UAF window between rtnl_unlock() and
unregister_netdev() here. Because priv->ndev stays non-NULL after
rtnl_unlock(), a concurrent `ip link set up` can enter ftgmac100_open()
and call ncsi_start_dev(priv->ndev) while or after ncsi_unregister_dev()
frees it, and unregister_netdev() will then close the interface again
and call ncsi_stop_dev(priv->ndev) on the freed pointer.

To close that race, detach priv->ndev while still holding rtnl_lock():

	struct ncsi_dev *ndev;

	rtnl_lock();
	dev_close(netdev);
	ndev = priv->ndev;
	priv->ndev = NULL;
	rtnl_unlock();

	if (ndev)
		ncsi_unregister_dev(ndev);
	unregister_netdev(netdev);

Then reject ftgmac100_open() with -ENODEV if (priv->use_ncsi &&
!priv->ndev), and guard the ncsi_stop_dev() call in ftgmac100_stop()
with `if (priv->ndev)`.

I also have a patch for this same issue queued in my ftgmac100 RFC
series:
https://lore.kernel.org/netdev/20261220083900.1-1-william@wkennington.com/

If you send a v2 targeting net with the priv->ndev detach under
rtnl_lock() (and the discovery/testing context from the bot reply), I am
happy to drop mine and rebase on top of yours.
