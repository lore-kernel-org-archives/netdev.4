Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796858269;
	b=xCAhFGedby1Sp8Je9CbMvNcmKYGnEMIpETQbScdFNpIH89sYVTpSUgrFwqVMvbchJuhp
	 YCyAFRKLUYJvMWGy6vKsoZD2pl3Qda1iqz1JHnQ18UDsLzzit+w1daNGqXp0U42g7Q3KA
	 pvg5pi+MAIXALf7yg9y4t8+/XeZPvrW0a/KcugiDb7F/xGyS/QU1ItI5E73JzF+JJDMWO
	 K90tCryQHywBj2c77yZWJ/72FiV+PQoEdzInH1cYTiIy609laNCPSFV1rwKBkz9lkq/HI
	 XIYsyAbFHHK/Uvgos64ePXDH51QGhDlcc+0idgeSqOcm8oYW0FsPf1By78r5c/QfuSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796858269;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=3/7SU64olSSvFGCuGF4OORClGcyaJ1axJt3kr6+Fo1U=;
	b=I/+tql6C2qBiLRzcfx6RgX2AEtPG1QGirmQMoOH+6DDa2coPZgaYCxMMnowBFYUukPf4
	 eyec26GVKrg7f+337qXwjzbHBl1XjmEqEUys3JeombxbtIK/V9xjaHX22yKAlWyXyGT4f
	 DtfoO1saQaY7oad7g4nRR2LRb5eTI6MFtNTYE7WJx9EYenpI3NfkIQbrl/kx0c/WbwL+q
	 zaPHZQvgOI9TsBSFgJGrhqTi3IGvS5IzjbBUc+BVmw5h6IHfLF+2k573sOPR2eADyD4jd
	 ao02ekXffYKDwfJkgyS/xKr54Gh5tj464+++VmQF2eOcmsALHhDF3kC9xsd2lXmxybQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LiOCLzmj;
	arc=none smtp.remote-ip=209.85.219.70
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6176606A31A
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 23:17:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6176606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LiOCLzmj
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-91c6c1e082bso6805046d6.0
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 15:17:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796858268; x=1797463068; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3/7SU64olSSvFGCuGF4OORClGcyaJ1axJt3kr6+Fo1U=;
        b=LiOCLzmjCbwse0rBPA46Wm487pBqrlMiPknSjoqJkLmUTlATntYIdrfqmqn5+A+TTj
         3V/9fh08W7QOeOsTNVCNE5THMoTNr1ZvtsfK7gKwv1Ii800YdFqYlS/uEzd9im0CEZZ/
         GkXd924jI+EPpPeC0QtlIX4DyKLh0HMxclJikw07jQye5S+pbCnEBm7nHfAh5Q8pfT8Q
         G+kPj6lbxdtKObJgKuMsjwauqPq2ND6H3C0W25KK7lu4UeQkMubt/bwWG4V1Ja2waXsn
         bKOrsxholdr83Vo60+Nl3pJ2dh6N7NALchh0nVs5zbnlgFQZH8ZGPjWYQMpCaM3yDF1h
         gj9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796858268; x=1797463068;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3/7SU64olSSvFGCuGF4OORClGcyaJ1axJt3kr6+Fo1U=;
        b=fkieMK2Uh8LvUjuhsgBboAlZwvFUuIRFtOAAwXbuN+7NCnE4GkSIcFtKHduy0XASPb
         SVsdBiAQY9Y9AaiZxZEh20IS2uSODlvdMhAWhZFZVBR9npQvw2NUbmvEFXsQrHkRU/Bz
         Bz57XimnCPgK8pNyTbd6EIznkLvAJ3nRJ58g4koXKWEzIjjpm/jzD3OpVKRN5a6EZphV
         osFhMP5rZoEa/6wiqeFW/h4GQUwpkhwNO9vlT2+9ZH2IHShGL5iof0BVtwlzOL2ouGNz
         cS9AD/jMTxBWse9FJfFSWFbI4Zzr+cPvqTi2TCXZIX3LbzA28zCGPevgU9jZZUE98cB8
         INYg==
X-Forwarded-Encrypted: i=1; AL+hErGb5F8kz3QU2MFXfxvFsl0a1sijmXTX0I6OlU7mgSyZBLlkaEmffR2o93ua7dLB8k45UyXYyWs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGELjEK5dqj2ZxXIUpyAD2ninfkybe2KWRtuAttm/v3z0EDpYjd
	xaTI+TU/pu3VzIjaFc2WT8CDkAkbA67qTLHOv0VaZOMWU4zK1XUhEDokceGkczhaaTxf7pNkSqO
	RcCXFv47jhQ==
X-Received: from qvoi3.prod.google.com ([2002:a0c:f943:0:b0:921:375e:249b])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6214:5bca:b0:921:37ed:5c6
 with SMTP id 6a1803df08f44-923d26b951dmr18525956d6.22.1796858267490; Wed, 09
 Dec 2026 15:17:47 -0800 (PST)
Date: Wed, 09 Dec 2026 18:17:46 -0500
In-Reply-To: <20261201-s2p-lpr-net-v1-0-6d9279b0f3f1@mbzuai.ac.ae>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261201-s2p-lpr-net-v1-0-6d9279b0f3f1@mbzuai.ac.ae>
Message-ID: <willemb.2963c41dc0d14@google.com>
Subject: Re: [PATCH net 0/5] net: free per-open allocations and interrupts
From: Willem de Bruijn <willemb@google.com>
To: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Michal Simek <michal.simek@amd.com>, Esben Haabendal <esben@geanix.com>, 
	David Heidelberg <david@ixit.cz>, Jialu Xu <xujialu@vimux.org>, Linus Walleij <linusw@kernel.org>, 
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, Byungho An <bh74.an@samsung.com>, 
	"=?UTF-8?B?TmlrbGFzIFPDtmRlcmx1bmQ=?=" <niklas.soderlund@ragnatech.se>
Cc: "=?UTF-8?B?TmlrbGFzIFPDtmRlcmx1bmQ=?=" <niklas.soderlund+renesas@ragnatech.se>, Andrew Lunn <andrew@lunn.ch>, 
	netdev@vger.kernel.org, linux-renesas-soc@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, oe-linux-nfc@lists.linux.dev, 
	Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

Arina Kharlamova via B4 Relay wrote:
> These drivers allocate memory or request interrupts with devm in
> ndo_open or in the line discipline open, so every open leaves them
> behind until the device is unbound. In sxgbe every open after the
> first one then fails with -EBUSY.
>=20
> I found this with spec2patch. I model-checked the probe and remove paths
> of the driver with CBMC against formal specifications of the kernel APIs
> it calls. The specifications are checked against the kernel source, and
> some of them are proved in Rocq against a transcription of the kernel
> code. I also checked lock usage separately. With the help of an AI
> coding assistant (Claude); I reviewed the analysis and the fix.
> Compile-tested only, not tested on hardware.
>=20
> The other 2014 sxgbe authors' addresses are no longer valid, so they are
> not in Cc.
>=20
> To: Niklas S=C3=B6derlund <niklas.soderlund@ragnatech.se>
>=20
> ---
> Arina Kharlamova (5):
>       net: rtsn: fix irq name leak in rtsn_request_irq()
>       net: sxgbe: free the interrupts in sxgbe_release()
>       net: sxgbe: free the TX ring arrays in free_tx_ring()
>       net: ll_temac: fix rx_skb leak in temac_dma_bd_init()
>       nfc: nfcmrvl: do not use devres for the reset GPIO
>=20
>  drivers/net/ethernet/renesas/rtsn.c             | 13 +++---
>  drivers/net/ethernet/samsung/sxgbe/sxgbe_main.c | 60 +++++++++++++++++--=
------
>  drivers/net/ethernet/xilinx/ll_temac_main.c     |  8 ++--
>  drivers/nfc/nfcmrvl/main.c                      |  9 +++-
>  drivers/nfc/nfcmrvl/uart.c                      | 15 +++----
>  5 files changed, 67 insertions(+), 38 deletions(-)
> ---
> base-commit: c712df600d056cc35ef7621e43c8e12513bae886
> change-id: 20261201-s2p-lpr-net-fffd7804d1b3
>=20
> Best regards,
> -- =20
> Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
>=20
>=20

Please address the unanswered Sashiko finding on patch 2/5 (mask DMA
channel interrupts via disable_dma_irq() before stop_tx()/stop_rx() in
sxgbe_release() and clear pending status so TPS does not restart TX DMA
during teardown or on reopen). Because this series bundles four unrelated
drivers across Ethernet and NFC (which has its own subsystem tree) and
targets net past -rc4 with compile-tested-only fixes for non-v7.4 bugs,
please split it by driver/subsystem (rtsn, sxgbe 2+3, ll_temac, and
nfcmrvl to NFC) and repost the networking ones for net-next (adding Cc:
stable+noautosel@kernel.org # untested static-analysis fix where
appropriate, and noting NCIUARTSETDRIVER in patch 5/5's commit message).

pw-bot: cr

