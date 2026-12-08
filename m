Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.13.80.246
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796729531;
	b=KZWHgxNJM2GV2HiYA6ifOgClJXiFqv4pUvCgg/3IG7duXj+2/GLC+1mh4+goLfcEA6as
	 HpibuW1qNIb9Hi6b5arrmhYLzCVMfOD4xGgIlNUO3k/YoKWusCQUGvRqRyU30/s0PTfFc
	 37d5nWbXRpaGAmiEVomReHyIdyygFqg4uhR38Eu7/cEMPxgDWapw07kNqTJ85w5thQrHu
	 qL6J0qcwQ+dL8dnPzRINzDFcOd5vn9LScriiaEXAeB3CY894Q6G/tBoVczXLNIcJQWAQk
	 cQrjF1OFwW2CWblzXhq9NjelnIw1PODFHKNbN2rQYjE3YWxNznvOpCppLxIM+W2TH8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796729531;
	h=DMARC-Filter:Received:DKIM-Signature:MIME-Version:Date:From:To:Cc:
	 Subject:In-Reply-To:References:Message-ID:X-Sender:Content-Type:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=EL0RCnpq45bhnfKIJ+mcbFw1peLhYIrVZ0KlcV06tsc=;
	b=yOy4oReujzaz+JM9UQYhpPaDNTmsOgnuX9WX9KmQR8NPy8RNOe2Uh4pJogEYVA6gYRem
	 zC5ARTEX194rtQKh9Gex9AuI+9QlmWsNAR2zmykB1ATSN16UII20XsVrs7hBU6Sb++X1u
	 YBMakwse4Toyz7IO/i8QlT7IVC3kKm1RNeSOzjVZ2AEY6vCFtpTugubg3KFfbynYHrJWu
	 UgIqWkm/MAUctOT7PXuGiDKVNkXqZHOQMJRcEH3PqmSdklalUHwbCjXuo4yi3WjsNSER9
	 Lwx+7jAPLxfU7hfnJPzY8opj/yBQ+PONxO1qjjw33STusi22sDLICRHxDBVBltVQlrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tipi-net.de;
	spf=pass smtp.mailfrom=tipi-net.de;
	dkim=pass header.d=tipi-net.de header.i=@tipi-net.de header.a=rsa-sha256 header.s=dkim header.b=b1aQk942;
	arc=none smtp.remote-ip=194.13.80.246
Received: from mail.tipi-net.de (mail.tipi-net.de [194.13.80.246])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A026606A31D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 11:32:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A026606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tipi-net.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tipi-net.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tipi-net.de header.i=@tipi-net.de header.a=rsa-sha256 header.s=dkim header.b=b1aQk942
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 78788A15A1;
	Tue, 08 Dec 2026 12:31:58 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tipi-net.de; s=dkim;
	t=1796729521; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=EL0RCnpq45bhnfKIJ+mcbFw1peLhYIrVZ0KlcV06tsc=;
	b=b1aQk942Oyyq6kF3FFSgl4z5b1uCMea7VD2tAeEY6w6KHeVlQZBduSYvrrhpPJNBSoyBVz
	4ahzQp8ZP56BrK4YeNCPyAmhgg1QvvDFlkQIROL1P3amzaNnj3HHIlSVSFF7J5XKEx+XsX
	xgWOyiewpQhsYF5AqplhAJLYwMI0HjaWAana1imNIRrkduhMPebpsi2WX/M51Red/JRlLE
	g0KxEWRyVVJi+5mUO+RXGn4yUfp2uCYJ4gCkUqIWxgm3MZi7ks03mnfSFl+O0pAteQnstX
	tjnvAohDZTQqivyl0Pg+vWLYe1M2sEMKeZg2XcJNZl83T54zUnVJO8cDvAClAA==
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 12:31:58 +0100
From: Nicolai Buchwitz <nb@tipi-net.de>
To: Florian Fainelli <florian.fainelli@broadcom.com>
Cc: netdev@vger.kernel.org, Doug Berger <opendmb@gmail.com>, Broadcom
 internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, Andrew
 Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
 <pabeni@redhat.com>
Subject: Re: [PATCH net-next v2 2/2] net: bcmgenet: add support for
 NETIF_F_RXFCS
In-Reply-To: <20261207180003.1342136-3-florian.fainelli@broadcom.com>
References: <20261207180003.1342136-1-florian.fainelli@broadcom.com>
 <20261207180003.1342136-3-florian.fainelli@broadcom.com>
Message-ID: <cd9d48d311cebb4531502dbe7fa9f696@tipi-net.de>
X-Sender: nb@tipi-net.de
Content-Type: text/plain; charset=US-ASCII;
 format=flowed
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

On 7.12.2026 19:00, Florian Fainelli wrote:
> Allow the Ethernet FCS to be delivered to the network stack, which is
> useful for packet capture and for debugging link-level corruption.
> The feature is off by default and is toggled with "ethtool -K <dev>
> rx-fcs on|off".
> 
> bcmgenet_set_features() now programs CMD_CRC_FWD in UMAC_CMD according
> to NETIF_F_RXFCS, and keeps RBUF_SKIP_FCS in RBUF_CHK_CTRL in sync so
> the RX checksum block ignores the forwarded FCS. CMD_CRC_FWD now simply
> mirrors NETIF_F_RXFCS, so priv->crc_fwd_en and the FCS trimming in
> bcmgenet_desc_rx() are no longer needed and are removed.
> 
> The hardware checksum does not cover the FCS, so it cannot be reported
> as CHECKSUM_COMPLETE for frames that still carry it. Add an
> ndo_fix_features callback that clears NETIF_F_RXCSUM while
> NETIF_F_RXFCS is set, so that "ethtool -k" reports the real state.
> 
> Frames already queued in the RX rings were written with the previous
> setting and cannot be told apart from new ones, so ndo_fix_features
> also pins NETIF_F_RXFCS to its current value while the interface is
> running. Other feature changes are not affected. The request is kept in
> the device's wanted features, and bcmgenet_close() calls
> netdev_update_features() so that it takes effect once the interface is
> down. Changing the feature while the interface is down only needs the
> register update. The open and resume paths re-apply the current
> features and are not affected.
> 
> Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
> ---

> [...]

Reviewed-by: Nicolai Buchwitz <nb@tipi-net.de>

Thanks
Nicolai
