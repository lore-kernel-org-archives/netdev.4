Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798637771;
	b=42jQaL0Ad3DVAq4S2Et4oM33a3uIBZEB8/7IRShrXRnZvGTBsIGq59jr1IZp9oKWnejg
	 /FcBSVZEV3bN4Uy0aBmT0XNIctA0Q7wylJAif70qgPuvBPSF0kZI19/tEZ4wbfvqZYram
	 cuokceSIRZCsclMffLoSqW+ibdk2Ys4ML9tKUxB7x5ifRhJAvgpYbazwYhTzEVodIMgrl
	 cpV6ZdP90lQb8aOuZak7Bqz/BGOBQOr1vxTn4YPMvKr4XSeoFggZ2STN4n3jpbsOVZw79
	 Q4yCj6PoSYItmIAdwe3pR//AL+5yvWB04R6iSI2cPtcUpoFJIjQmBAXOigGYlS+tG2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798637771;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=DzXvPkUolhZBOHQyw5XD2RTAeJyXXzUnOfo6VnU40sU=;
	b=3+extP9HfS1qYPjMl7RsViPY4e59MK/oOl5N1huDOPu4KjN+glKWj8A16PJumUttV/hR
	 +ZKpgSQdHzZCxVwaGwJi/p7bl84mBtX7vpHpEfNBQJHRGWfQ13gEkBJ1xFUPCr83Mjj/8
	 Osm1UKyGLCn4hrQDoghtPIC8cRP1DrqMH3jrx5uHDFFwrHV4w4N5mwSzjiEWmInWdeOlq
	 wvReodDyWFQ6Hz82/La8/WIxi/CtLNh+JdNuFn36vaajPyGDjzqbYhRWX0tmx3LfvvBqY
	 s696/xLfJEEErxny0LSm8vFNlTi7fG0/HvKcTbH7rsEltxDXNcJtCeNW5tZ0tlyTS9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qUKLUnql;
	arc=none smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B88D2606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 13:36:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B88D2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qUKLUnql
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6b4bd3d98bfso7495853a12.1
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 05:36:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798637769; x=1799242569; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DzXvPkUolhZBOHQyw5XD2RTAeJyXXzUnOfo6VnU40sU=;
        b=qUKLUnqlPHRILEVQgZK07UEjCUs0MKbPUBNlPSb11VJO7SMZ2e5dL0kdNPYy3oX8Zg
         HbcqwI9mMyYSR5Kc5Meqk+GZmeP0oe5KMKdJwmKzsiw8575oO2AGh8FbMMX0i/ANxpi9
         YcaJLZSIxwTNVTljV5uFUiP3pdGHHL1Vz67EzOZAWU7JePlI3FQNa1DyrqtnV7Z6+vAQ
         3QEJPEVbQriLCHBI0467EgvF7Btpr3qerZ9p4UMo251RVnoyTdvJmsFuc/dIBKbWnpBi
         EYVPICzSl34oDhJo6oplAAZFivPY/w/MThq+zpQEXhLYtiJ1oUY96m6NXxx8diz27/SZ
         x8qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798637769; x=1799242569;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DzXvPkUolhZBOHQyw5XD2RTAeJyXXzUnOfo6VnU40sU=;
        b=J5vmx15MRLMfaMt48at2RePXjDTlltb12bfP1cZ1dRAzvY7s8/Epf56+0iIoWWwZV1
         S2vib/e+X5gjiQ+FND6PsJZd67A36k+5gdaOcejpXW6WWPDKs1QfzInFu+KMbvT9OOjj
         PyEQvTDuqD03/UEYHK8rfwQRKGaA4RQQzWxkiIMivSgWdYyYc8X8k7R/ZNOqb28eX/Fc
         rwRuTaVtO/YyKMX0HS4Kyon/Fla8ebJa3CdgzrSq6aaKNFQeevh3+aiuO4Hj3GrKCzLH
         AKRceMK21c52UzgxKL0SaOIFLtwJGRtpawubNHJf8Bi7vlTQbLMNYcIEkROFmVDPukk1
         7L/w==
X-Gm-Message-State: AB4q+uG88ATnp3l5btum6LdJiJ3VOc876Ezh7lTaxwZoKRvy2JwJPb4u
	C6Q4FbaBKEXxqpDCrdO2PXggeJsxe/DJhqPmj2bqTvIWls7bkFXawnmX
X-Gm-Gg: AZFdTZdeTUGF6iNjCqQ1SxnlKWVK20g6BuJgde9xbxSqaznHVfIv5phlqqedG0cFmK4
	pSUH/5v5PJrpSlMK4uy1YbsCd6/BUL/mc41mrKxwOFa5CQB1SLFN8saX6+W1Ll3LjGXANvLac+Y
	gk6L9rWSs6bGPy6JXYfZto6JrLydsPyFn/ZWWv5+eICtkJcIva8DJPOswRh6cyVWd/e4TK2QlKM
	CmJicb2wpEEewLxRPayCw/5V1Z5iza/eIB3FWU/BVPFeKQGao/Ed4pWMVq+vZnaaM/g4RoD1qZv
	VrTVb4CsuLbrqtmrMHMDjVazvSzTKCLOs6ZF1quyLQ6x7Frp9o0rFIbIV5Yy2o/gaU/aDG/JoRI
	TQasdzSwt9bVyA9N7h5tTxuP3fR5AC53h9uh0H165NH7h62+CDcP2zg/IoPtgIzxaOlUV1xdyH3
	RyhA2RAHRR/1HmBL9RQDMnj+Q1rgbrjAElEkdRKpGfTpV1FrsLxfQUPP+8G+ruzR2pRExdLKmpv
	kY14EkTWKGB49ac8FebS4HYrXubrkOD9AMDqy3maLXVVPTK5BaHTGF3KyV4Az3QSGNGCKYdrWYt
	3XfU4gX5HqQ7xtXBXqzUifs0cetVwgEMH7tdQG8tSiIbN55Ai4R+35OicJDyHKbDaxjrgmQvMAQ
	M
X-Received: by 2002:a05:6402:1ed6:b0:6d2:a41f:d080 with SMTP id 4fb4d7f45d1cf-6d2fff8efccmr13995600a12.25.1798637768728;
        Wed, 30 Dec 2026 05:36:08 -0800 (PST)
Received: from kordpc.lan ([80.248.138.39])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d36dba61c4sm7272221a12.10.2026.12.30.05.36.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 05:36:08 -0800 (PST)
From: Kordian Chmielewski <kudzo51@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org,
	f.fainelli@gmail.com,
	florian.fainelli@broadcom.com,
	jonas.gorski@gmail.com,
	andrew@lunn.ch,
	olteanv@gmail.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	linux@armlinux.org.uk,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v3] net: dsa: b53: enable assisted learning on the CPU port
Date: Wed, 30 Dec 2026 14:36:03 +0100
Message-ID: <20261230133603.402089-1-kudzo51@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <179862879263.2435140.7388729602025454213@kernel.org>
References: <179862879263.2435140.7388729602025454213@kernel.org>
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

> - [High] b53 and bcm_sf2 do not isolate FDBs between bridges, so the new
>   static CPU-port entries apply to every bridge on the switch that uses…

True. I tried it on the BCM4908 with two VLAN-unaware bridges. While the
second one has an address on a TAP interface, a station with this address
behind a LAN port of the first one answers none of 10 pings from another
LAN port. It is back as soon as the TAP interface is gone.

b53 has one address table for all bridges. mt7530, ksz9477, lan937x and
yt921x set the flag without FDB isolation, too. It takes the same address
in two bridges of one switch, so I would accept it and describe it in v4.

> - [High] The stale-entry bug remains when the station moves from a b53
>   LAN port to a user port of another DSA switch tree in the same bridge.

True. DSA does not pass the move on to the first tree, so the flag cannot
help there. v4 says so.

> - [Medium] The exclusion for switches without Broadcom tags exists only
>   in b53_setup(), which bcm_sf2 never calls.

True. v4 sets the flag in the setup function of both drivers, depending
on the tag protocol.

> - [Medium] b53_setup() turns assisted learning off for the BCM5325 and
>   BCM5365 because their CPU port "should" learn by itself.

This is still open. On the BCM4908, learning on the CPU port did not
help: the frames from the CPU name their egress port, as Florian
explained in 2020. The tagger of the BCM5325 and the BCM5365 does that,
too. Jonas, do you know if they learn from such frames? v4 leaves both as
they are, only because I could not test them.

> - [Medium] A peer behind a foreign bridge port can now fill the switch
>   address table by using many source MACs.

That is how assisted learning works with every driver that sets the flag.
A station behind a LAN port can fill the table as well. The bridge has
fdb_max_learned for this.

> - [Medium] The fix does not cover 802.1Q-tagged traffic through a VLAN-
>   unaware bridge.

Nothing goes stale there on the BCM4908, as it does not learn the address
from frames with VLAN 100. After the move to a TAP interface, all 10
pings with VLAN 100 from another LAN port were answered. Between two LAN
ports such frames did not get through (0 of 10), which is a separate
problem.

> - [Low] The new comment in b53_setup() says the BCM5325 and the BCM5365
>   cannot turn learning off, but the driver treats only the BCM5325 that…

That comment is gone in v4.

The older problems are in the DSA and bridge core or in other parts of
the two drivers. They need patches of their own.

Kordian

pw-bot: cr
