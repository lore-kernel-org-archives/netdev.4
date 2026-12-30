Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622932;
	b=1gqsqkIqqw6hM8oskQ83ut77w8OnyqewqwDaWtQjIyjp0YaAZvRKg4jfyOQYWQfVFFAL
	 OgsYaCKYTnw0O837AS8qQM90O7RRdBt8DO4/J6+8QnijHgXkNOZcVaE+GFPvK5KXr81ZG
	 6WNeQH2IvklrbxCo5vF8A9qzTGZOnIZ2xSmk36Lz0pjUHcNKfWm3CllKHyIzDyrppiB4P
	 2KFfRba0JryPj26gzcre2jJr5XhBN/iVF3pxxaEvItMD81AJI1sCI16cImdrqmSJBQF9t
	 5eZpExzCaabLAEG6gJ20zjqVO550SIDHpL/mNOj5NgqbOvtSSWOrxN6TXQ4AsOaphZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622932;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HJ4bhaA9XUycm1x15iYSW7l2rjDSTdoLZR1SprFmPjA=;
	b=xCmius0t3FUZDgkjhYUitxORnfDwQ6a1EiVjeYSxpTmqrs5tfHnrmL8VOgsSeaHOw4B5
	 aHj3yTTWp+JKjpvMBisE0+uxaQT67XCBn9pa8nCdCodp6POB4C4HnYs2LYY25LHKfSA/l
	 lZTPhBIrqBj6xjrx2YqVFwnOIY5iRmp4vHf6HaBS9BqCk5GvhjJPLCdugFm+t+Zubge6a
	 dywNRe4nTE/TMLz9btPnkLd2A/3PoTZlcZYsIv2a2Wf9OSIANMVLlN/WmByCnTGI3oWMn
	 a2XD+o7Aux0qFFRzipO32Gdz+UHQuI139YDClKNiyDY9CfTsFHKhJySEvnw9UbCu9tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mkcbwrt5;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EBE7606A335
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 09:28:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EBE7606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mkcbwrt5
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3bcb13eb3a3so986092a91.0
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 01:28:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798622931; x=1799227731; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HJ4bhaA9XUycm1x15iYSW7l2rjDSTdoLZR1SprFmPjA=;
        b=mkcbwrt5ppupfgOmJhNeomKpMFwLkyoe5g22Zvr1uXiS3jdHV15ZwuoRJyzkMladJ+
         ISD11V2f2aHKfALRmkN1ZS5NlapZeVpk1ykrkLhwo+gBfNoujBEKgy6gDkSYTEOV5QIb
         O/1C9CAKRGwt5Fp5+k1/dWK5wWMRA4Bb+rqBCcn3SzaHhuKqQGwcgiubv51kcAEzrU8O
         qgSxpPuegyTf7e3BNpL3EWDhwA69nPbFtej7azG2WubBO1BacSDomNF8cuTLM60QiUL3
         wRWB1BurhQpcHfegfHlKaaOWAaIVSMbArQIsQUusEz0jtAz5vZ1T2nKb1FlGIHHQ+Fju
         et4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798622931; x=1799227731;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HJ4bhaA9XUycm1x15iYSW7l2rjDSTdoLZR1SprFmPjA=;
        b=hc7y5tHw+aFqKVTRmSxyvrNiZLotMcnZFWIjgXQf5AYoUrF+LjcpKCox88qCnkynba
         EKjcU56azD8dMMFx4X5/IO+n8lfgqNzmbvRPoM6WK9dPxTDtm79dVvEnQ1QkR0bgWOOC
         Z15lR01SxyuRRYrL/1LVAj/cPM5a3yY4mZsh6KGRdyVCs9/2FywQuX6EJxLDxIdZjv5V
         ZW/Shk8pQYmxPin6y46THDuHXqvrmn6c6yokkSSixY0veiCZl8BV4DeCTYFY78Hss7EM
         SpdN7TkL8G1RAJT3Sq6weWUY1Paojsd8OJMpy3EpUFmebkBMGjWhQlAOP0qF4A3ynej5
         db8w==
X-Forwarded-Encrypted: i=1; AL+hErFHLdX2HiUyJaleDwj98xDiCtMmyg7TKxWVxiyEGXEnNgMC1kDd1zG4624wX2d8JBHTyn7x0/s=@vger.kernel.org
X-Gm-Message-State: AB4q+uHvQ9aKxvIG7mfdQ9GLoO7izWOSG4RZjI1sSmB2v1p6h3nxUwNf
	xEuchyqLdwX/P5dVhBQJbblSAT4G+OrCKQCJgYfncNPhaRB2lECmO60L
X-Gm-Gg: AZFdTZdLJ0wrBhfoaCI3/N0ChtrKqIh2uIGTrn2kq7IeGOqElTIMIAqiq1XSH5IYnnj
	TqfaRSe3Ek/AMghtxEfnGfYlo7hwOgVw35pAFfRouCy9vOV5Jyak7RYM7asH8bZU6cSfvBeG0dM
	Jp7hqXMmuXV8DCRrGrOT+zh9DiHEuyKGugEsv0jKpHYWUR18habmOdZCCCPSkYJZJHJ99FgEOvi
	DClj5XlAXJ0iiJykBK2RTJWiVo7Q31kdSSt3C2s3T3XJWmCrr3I/wk7sCqOSMe0xSNTQqLzYbJi
	bQyLwu29hc6hLl7OIwVBJgz9zoCFGZaD/QAel2J1uqiYWwAlc7S1xv+mJ2dgAGpAdhY1/88ffJ0
	Ycr5ukTxEkTLSMpt077ii+2mlBrLArGyNOsZC34EBetJ6MtanS3ldg06g/T43bVSligmjvTKfzb
	T33slTNCoWSzDOMu6gVa6thlftONnb37OJpVO5awkm/3Atcj8W4OMpoLpbEjtY1DaDV0ZASr5pp
	9hL5/vvCX4NtJ+qx/WyHz/kJTFzwZGLTiXsDCWu5S/6FpCCI83vzCfpoI8vfsjuFAmqzElDtrLc
	dr2qVMdhrnHE8fRi4UYqNWovGNOVYuAXdTQ=
X-Received: by 2002:a17:90a:6c97:b0:3bb:bc7d:417 with SMTP id 98e67ed59e1d1-3bbbc7d06ffmr13426507a91.32.1798622930971;
        Wed, 30 Dec 2026 01:28:50 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7c841951sm51904752a91.14.2026.12.30.01.28.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 01:28:50 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org
Subject: Re: [PATCH net v2 3/3] wan: wanxl: disable and free IRQ before unregistering netdevs
Date: Wed, 30 Dec 2026 17:28:45 +0800
Message-ID: <20261230092845.1505761-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179861457042.2435140.3930766359364393605@kernel.org>
References: <20261228072203.1944073-1-0xbeac@gmail.com> <179861457042.2435140.3930766359364393605@kernel.org>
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

Hi,

Thanks for the review. Both new findings on patch 3/3 are valid:

> - [Medium] wanxl_pci_remove_one() in drivers/net/wan/wanxl.c now calls
>   free_irq() (line 506) before unregister_hdlc_device() (line 509).
>   Does this ordering leak the in-flight skbs in port->tx_skbs[], along
>   with their DMA mappings, when a port is up and transmitting at removal?

Agreed. Once free_irq() stops wanxl_tx_intr(), and detach_hdlc_protocol()
inside unregister_hdlc_device() clears IFF_UP before unregister_netdevice()
so wanxl_close() is skipped, any in-flight port->tx_skbs[] and their
DMA_TO_DEVICE mappings would leak. In v3 I unmap and clear port->tx_skbs[]
entries before releasing each TX descriptor (ordered with smp_wmb()) in
wanxl_tx_intr(), guard and clear them in wanxl_close(), and drain any
remaining non-NULL port->tx_skbs[] (unmapping DMA and freeing the skbs) in
wanxl_pci_remove_one() after wanxl_reset() has stopped the card.

> - [High] The RX hdlc->proto NULL dereference named in the commit message
>   is only partly fixed.
>   free_irq() waits for hard IRQ handlers, not for softirqs or the per-CPU
>   backlog.

Agreed. Moving free_irq() before unregister_hdlc_device() closes the
hard-IRQ hdlc_type_trans() NULL dereference window, but any ETH_P_HDLC
frames already queued via netif_rx() before free_irq() can still reach
hdlc_rcv() in NET_RX softirq after detach_hdlc_protocol() clears
hdlc->proto and before unregister_netdevice() runs flush_all_backlogs()
and synchronize_net().

Because flush_all_backlogs() is internal to net/core/dev.c, a driver
calling unregister_hdlc_device() cannot flush the per-CPU RX backlog
before detach_hdlc_protocol() runs. Reordering unregister_hdlc_device() in
drivers/net/wan/hdlc.c affects all HDLC drivers and protocols (including
ndo_stop and NETDEV_PRE_TYPE_CHANGE behavior), so I am keeping this series
scoped to wanxl, clarifying the v3 commit message so it only claims the
hard-IRQ hdlc_type_trans() window is closed here, and leaving the core
hdlc.c teardown ordering issue for a separate patch.

I will send v3 shortly (already requested respin via pw-bot: cr on 2/3).

Thanks,
Yuansheng
