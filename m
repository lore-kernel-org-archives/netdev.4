Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796864877;
	b=ZKraO5q9OwjvD9JXzt+R2ITby81ig/RjmLUDFgi7FluP6sZKEz29NVf+RcWQzjj7wxDi
	 SDaxBshOcIdoYP0GAnfjT9k9BGsysVwPOwo77VPUSyYw7zGcaHVhkmtPwYCHhTUvSb+qX
	 QCNZzRzDo/VljG6CeIKDFc3lAmhwMd3UnU1zaX+1OrnS8jgNcA9FTospBNQFVBPuDqHdZ
	 DDqy/LYMrCQSQdadYcNwzT90dDSHnT9w1vaUrMB7W3KCSrOefH05D0fIyVYjA6PI/nWpl
	 fEanU30GsyTqKgh5uJGtbW/j6R/IRPgJKSFBDW9V0binvkVrhf4RKUEjZMXxh8SLRZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796864877;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TG5GZdjFI3iqPeNp88P3P8RqIWscZWhumofEX+LNZM8=;
	b=JTt8wb7trcKJLpKxO+rTZQcsUy0t+iKkY8IRUzOE9TCs/CPVTm22JSZ7FjWFi1ar1bp5
	 FDX2hY3iEDMp7MhvkC7VlrCjFdjdt3Y6T32bZapyFoNmsTJiD4BATKuevYRVoY2hRFBSG
	 HhPpFcTLGeOW9UIFCIZO4al0DbNLM1TGyM0qCqJPpizsY1O3MMug6GSG4tNGZn1c89AEg
	 IyQC+4ruEk4MGjYX1eFLkiYFd/lF2NoXWy8I/fyZm6cFVtDsJdapz2JIO1YtczPXnhvf3
	 PGbXHb8pRvYHQg/x75CF8CMrtxD9P0E1W+6FArT5vCIG0VUbSo8KlLsdV42XC+mnqmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iIoAeZDL;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB0A2606A31D
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 01:07:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB0A2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iIoAeZDL
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1b546061d58so3016232c88.1
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 17:07:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796864876; x=1797469676; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TG5GZdjFI3iqPeNp88P3P8RqIWscZWhumofEX+LNZM8=;
        b=iIoAeZDLpZcCnJSot/0PgyQDKjP3EJH0I6rFcyaaw9KAZ5M0C2wCDlTrem7qvaB3N3
         NQqzHDzg4ljjrO/BOHRELnaoGV3vtX+Cfi10wxy9AhrGsXv5wSDKrhOjdWrtlIfTpOrN
         kVuaj/bZehDt43HzBFfbR6/5byajcuC2Flw2GQ9lM+7kbB5j/MU5HvI+vVLUN6NwwS4F
         CS9h3MPL0odPYRDw4PkM7b8VlZL7RpIc+UuxfHCvayIRLZ7KM1H9Jxcn/RLiJwdADNUS
         U2Cwai5VLXGTArcLfmMh+/8fIFEkibxpMyZXfB82PDh7+bWroay4QggL1S0KgwRLYt6a
         AP8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796864876; x=1797469676;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TG5GZdjFI3iqPeNp88P3P8RqIWscZWhumofEX+LNZM8=;
        b=TLLX+wFJK/4EG7xzkDmQYn++IX3AFBE4bqj1Fakty4qrO0b580Gts4gAKkDk29SVwW
         4F4Y8FK8/0yHT+W/pavLWRlNawfVdk+zoSSmFKCvjMt6521qZcpAsPWO/TytikkgjbLl
         BIZwjl6Je2AVlH722yflknmEV0aAPLo117nWks8IjWSZC/vXvqNQfLV+943YGHg8CGzL
         o/r/x++ajpDP5Q7SIJExsBtBRJ8H455z+SIUpdZbrmpu9+AAK4RiAyINI3Qd7KOPNMGg
         MoyDKWNpQWAu1tm5T6ux2dvkdI/soMzjx+laiSjjVXLu1gRd9kq1+oHXeIxWNx+srShi
         /WzA==
X-Forwarded-Encrypted: i=1; AL+hErH2o+hSIwI5NUE2mVjamV3NzbR+Oe/76n1h/hbkDjelp+5fEJfu0+MkKVWlMbHScguUv6C6Fvw=@vger.kernel.org
X-Gm-Message-State: APuU4Z93rrGOL2ZKlJ8fCxymrQmbUgBu+2VW2PiXFQN7F8PkeQrPRI9v
	7nAzzr5Rw4u4MMETEUKnfCDM23biWxhSFM5tTgM8IUEjVeklbQVdOLIj
X-Gm-Gg: AZFdTZdQAfycjFQQhQt4e/hwXoZYsGfXIAC711R9lSo1xZ7pVlsXkV0CU9yoJjVgjJa
	n4Tf4z0mdNnhED+hUptfQcSR1IEiTxVxyOhTt22lno/WCB9dWFaTGElNrk+GLYsET5nOWYKMpUV
	uzl3I1mbks/DPZMRMzYDt1RYpacZ2bYOx7jQPvzyiJAfxntwb25eCEb218LfNcdOw/v+6CJcEZL
	ItshhtG9eAFQ4puNhsHIHADWq6WPKrMeckspjkVMPyl/K7bJCnUiRrWBjrac3QgdcmjeEgvz5iR
	CjBfLVP2iuwze0NJbJsKmC1flSY/mIJ1iGmRbT+rZ1u/LOu4TcBjjrPa04Qayz3aDyM//LjV5VN
	3UxdmRStg+fOaxP6e4oVMm14lny2JzgG+XR7dkpHlc+GGHvuhqwgUf+EyptSGtkaFNDTcZlewv9
	I5dxwr17gTFIocRIAMQPLEMKoKcOALCVryAT02DBRu2VILSDOsBLSxJAkEvVTeIJs7cme8AEyGj
	xUyEin/J9CnaYHvJyla81ir0RIFrI36h+3SaQ7SkTEszYdV75KMsjAubH+me2x0Bq00F3C0sUTs
	cTp2BU/iDe3TXDmZdoCSNNTfuShGqLhrUq9hxy5Qa+4Ym3HywgjziHyyMzbq2uy9OIsYAjwKxUg
	S
X-Received: by 2002:a05:7022:e889:b0:1b5:56d8:d596 with SMTP id a92af1059eb24-1b5fe821be8mr4164061c88.12.1796864875595;
        Wed, 09 Dec 2026 17:07:55 -0800 (PST)
Received: from samniyama.tailbcd61.ts.net ([76.20.4.3])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe6a2b5bsm11556695c88.12.2026.12.09.17.07.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 17:07:55 -0800 (PST)
From: Koral Ilgun <koralilgun@gmail.com>
To: koralilgun@gmail.com
Cc: jiri@resnulli.us,
	razor@blackwall.org,
	idosch@nvidia.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	vladimir.oltean@nxp.com,
	ioana.ciornei@nxp.com,
	andrew+netdev@lunn.ch,
	daniel.machon@microchip.com,
	bridge@lists.linux.dev,
	netdev@vger.kernel.org
Subject: Re: [PATCH net v3 2/3] net: bridge: switchdev: count an offload only after its hwdom is set
Date: Wed,  9 Dec 2026 17:07:53 -0800
Message-ID: <20261210010753.1595984-1-koralilgun@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179678566547.3148.6652381234081284837@kernel.org>
References: <20261205024943.3657727-1-koralilgun@gmail.com> <20261205024943.3657727-3-koralilgun@gmail.com> <179678566547.3148.6652381234081284837@kernel.org>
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

On Wed, Dec 09, 2026 at 03:07:45AM +0000, netdev-bot+sashiko@kernel.org wrote:
> When an offloaded ocelot LAG is added to a bridge,
> ocelot_netdevice_lag_changeupper() calls
> ocelot_netdevice_changeupper() for each lower. That function already
> returns notifier_from_errno(err), and the LAG path then wraps the
> result in notifier_from_errno() a second time:

Right, the error is lost. The same "if (err)" test also ends the loop
after the first lower port on success, because
ocelot_netdevice_changeupper() returns NOTIFY_OK. So only that port
joins the bridge, and the LAG gets one offload for two ports. v4 adds an
ocelot patch before this one that tests notifier_to_errno() of the
result; returning the value unchanged would keep the loop bug.

> Could the series also fix ocelot_netdevice_lag_changeupper() to
> return the value from ocelot_netdevice_changeupper() unchanged, ahead
> of this patch? And could the changelog's claim that drivers pass the
> error on be checked against the other callers, or reworded?

A read of the other callers of switchdev_bridge_port_offload() found
that, for a port that br_add_if() adds, each one passes the error on,
or names a device that is not a bridge port, so that the bridge ignores
the call (prestera for a LAG, icssg for each port). Where DSA drops an
error, in dsa_port_change_conduit() and for -EOPNOTSUPP in
dsa_user_changeupper(), it does not unoffload later. v4 names rocker and
ocelot as the two that did not pass the error on, and says this for the
others.

Claude Code (Anthropic) drafted this reply under my direction, and I
reviewed it.

pw-bot: cr
