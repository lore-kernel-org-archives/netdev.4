Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.13.80.246
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796940275;
	b=Kp+Do6hzdhympKPNd8DzDbC4+rIFx5nWvESo3zUVfp39ZoXjA1XrHdiYtB0e5oyoznZI
	 GhIwMCQZokpBf1yjTR4E9sWL0UdXUK92ute6FRyL9tqARsOZiQKCfkhTdXDUa43Z7Zfl+
	 9dDuDW+oHKE60gbk7XXVD1uJmfGypB8JwBJ5kccKtccgvke5u1RFTRdGcIhaIBUU7xaUC
	 UPs6DWw2aQv1Ja5m6lHvdPPYk0/kRPvZNxx6FQ697pB9enOduzWTDweaYLfHF1Uckki4g
	 LgvO/of6+cvlmz9VijAD6MJBI7uM5m4FOkdYKs0Kh0/TgLfApxnhNkzKqWXfsBidZhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796940275;
	h=DMARC-Filter:Received:DKIM-Signature:MIME-Version:Date:From:To:Cc:
	 Subject:In-Reply-To:References:Message-ID:X-Sender:Content-Type:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=CxCOwfW1VfjX0HCnHf5DwEOx9+C++buFeEb/UiMnc8U=;
	b=vJYAtJGKaOERQTSs5w4i5vTmRzPS3n0BwEMcvdmPMtP6smrsqsDwEjrWpqQVWMFGNfMN
	 ee1JMZlx8hEvBLalvjCSsLSy5Ln8Nzp37PvziYp7DSK9EiMh0whzfPAxV6CJX/h/2D3vk
	 t8vZaHzBrRHqnz7cRdXgt440p5B+89uTYFllrHEV1Vzxmx/W2QfCouFQcum3vCh35L/Up
	 0lpJRjaS5yp5gQyAXMxijw3OllwTFIE8BQn+ggkBv9MTdqElRGx3q3+9hpsBZDxKHWzbx
	 pM0ZSGFqVa086oKFg1MT1aRljj1EExC4ptFB7z3AO8XLO0wAVMPKHgOeuyxMst0PE4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tipi-net.de;
	spf=pass smtp.mailfrom=tipi-net.de;
	dkim=pass header.d=tipi-net.de header.i=@tipi-net.de header.a=rsa-sha256 header.s=dkim header.b=GMVT9J7t;
	arc=none smtp.remote-ip=194.13.80.246
Received: from mail.tipi-net.de (mail.tipi-net.de [194.13.80.246])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41F20606A31A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 22:04:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41F20606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tipi-net.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tipi-net.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tipi-net.de header.i=@tipi-net.de header.a=rsa-sha256 header.s=dkim header.b=GMVT9J7t
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 45738A08C5;
	Thu, 10 Dec 2026 23:04:23 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tipi-net.de; s=dkim;
	t=1796940265; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=CxCOwfW1VfjX0HCnHf5DwEOx9+C++buFeEb/UiMnc8U=;
	b=GMVT9J7t1bGkv4n3eBitAffWOZ/eDIO7YLBIBslSgCcqCxC3QFAt2DGUYzXCZT9X6DwgOD
	3vKm9KbFohYvrvrlTLw1uWV7UhatV1qaBz3KdcH6HkRQYv8FN1fzjPK+0Y2NzAKbxSaCqX
	Zzml6kLWHI7qggPn+sj4DMdtA1OZZPpXBlhyab/OZFxb4pj7m2q60QLHnTm6Y3uSQQBrCz
	jiEc+4TR/dHKM/eXVxjlaDum/2+anQG7UxLl9bmieqZv9Ti+iYNKwdxxAuGrhnYCaWPmWZ
	Isnoapc1Q30dg9sYv2Prew5X/acZiYCOdvTHnUYRcytpzMHNbJKRGk8oQ2Wilw==
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 23:04:23 +0100
From: Nicolai Buchwitz <nb@tipi-net.de>
To: Florian Fainelli <florian.fainelli@broadcom.com>
Cc: netdev@vger.kernel.org, Doug Berger <opendmb@gmail.com>, Broadcom
 internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, Andrew
 Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
 <pabeni@redhat.com>
Subject: Re: [PATCH net-next v3 0/2] net: bcmgenet: Support for NETIF_F_RXFCS
In-Reply-To: <20261210181657.923745-1-florian.fainelli@broadcom.com>
References: <20261210181657.923745-1-florian.fainelli@broadcom.com>
Message-ID: <96948d879c66a40fb44fdec50be13c2c@tipi-net.de>
X-Sender: nb@tipi-net.de
Content-Type: text/plain; charset=US-ASCII;
 format=flowed
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

Hi Florian

On 10.12.2026 19:16, Florian Fainelli wrote:
> This patch series adds support for passing the FCS up the networking
> stack which is a feature that the GENET controller has always had but 
> we
> did not wire it up to NETIF_F_RXFCS.
> 
> To simplify the implementation, we mandate that the interface be
> administratively brought down in order to toggle the 'rx-fcs' ethtool
> feature bit. Doing this live would require draining the entire RX path.
> 
> This was tested on a GENETv5 board using a BCM972610DV reference board
> using runtime tests as well as across Suspend-to-DRAM (S3) to ensure 
> FCS
> on/off survives properly.
> 
> Changes in v3:
> - Patch 1: unchanged
> - Patch 2:
>   - do not account for the forwarded FCS in rx_bytes and in the DIM 
> byte
>     count, since rx_bytes excludes the FCS (Sashiko)
>   - reword the commit message to describe the successful Wake-on-LAN
>     resume path accurately and note the dependency on patch 1 (Sashiko)

> [...]

> v2: <lore link to v2 here>

Placeholder still in here.

> [...]

v3 looks identical to v2? Did you send a version with uncommited 
changes?

Regards
Nicolai
