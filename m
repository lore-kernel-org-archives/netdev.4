Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796613596;
	b=EWaYclN5D5cvtVrLrxUTESzT5xQq6h3raNMG3tLU2lMFgw8WeXzyci54aYcsfVmSeyhN
	 odj768/BECP3048Lukqg2zwpuLb5hfmjl9YThFG5wgCSZYnFKSx/dVLuX7hFSRqPXM+nz
	 yx0MAw19VUsBlMrgMgqXMzO0ulxtvBNYiin6lG9Vng50bpqC8wD0wWJPOftZ/Amch9Kx6
	 EI56jsZFQcXAMIMGU0jm9YtxaPj0sBZrmRF8uc/s/i81y4qsXNhpik8q0lyJxLoOyLRq3
	 K4F2hDPYNSHzgauttSXjZS2pHg2AwaJBvlWQwrxhouzbSWdM7H2SGnXE+pWLXW8XPlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796613596;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=b5AayyQ7d3t6rqHXDh9Z5PzmnjgDkhTbE4Eyr7gZRQo=;
	b=RX68uXKIbKFp4cUpCJ72FGZ4gahBOHcdp3aOrvWSbofr2tjcvzRdHgx89TDEEHTutKdn
	 cr3FTfnlvkA3cEmdhfDj4MCvK1HEhTSdxWbSeEl8uK0sDNnOTlIq/aoy3hWwvN8Oyo0Pi
	 LQ0imYCILpYnyQP1kOKtYVZIbPgZCCrikW+JexZ4FgSDJWBgaMbOmDzUGgs9BCwlNd0Fs
	 RRdM092KVdWobVp5Uf2loTvei9j9fVZ/Ovtfb6UOdkXexRjBBV6Q8ekDrpzkQOouSVTOs
	 2otmiANipiJQx0wMnG11GVw4BqRdmutC1vxjVbyiUPuiUFLjSV5WqoMUknJj8y8lLlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=andrii.net;
	spf=pass smtp.mailfrom=andrii.net;
	dkim=pass header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=bedIR8lZ;
	arc=none smtp.remote-ip=209.85.216.99
Received: from mail-pj1-f99.google.com (mail-pj1-f99.google.com [209.85.216.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E496F606A322
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 03:19:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E496F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=andrii.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=andrii.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=bedIR8lZ
Received: by mail-pj1-f99.google.com with SMTP id 98e67ed59e1d1-3b54096b2d0so1935312a91.1
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 19:19:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=andrii.net; s=gmail-2025; t=1796613595; x=1797218395; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b5AayyQ7d3t6rqHXDh9Z5PzmnjgDkhTbE4Eyr7gZRQo=;
        b=bedIR8lZf7R7r5bFnjmmYP+yZ+0TlTgabhrEDma1j+lik8s5T1vxda5qBuTjpKffDp
         GJCMCZSFd7jigh0dh+iqVdIRFmh6x9/0l7qdmIrvSYxzk4MsmSgY5KeRiPXLRBJ3jrJU
         FzoUo70nqSXeSd80luKAKXPF2q1mcIqwg9CVEw4sw8WlIzVoe4JpE7cd/7u0g15NUKQ9
         lcBa83pJfOMmjMwymN+H1U06kKikCXtbZalAx0dFEczeFQq81FsbPJGWqKRjBMO6mL/2
         CzeqIwOarDe1IK0hilTadWCE1kIG9bQCkzxrN4gBIXEkaa1HWl1XY3tElp8W8CiUDvct
         ojuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796613595; x=1797218395;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=b5AayyQ7d3t6rqHXDh9Z5PzmnjgDkhTbE4Eyr7gZRQo=;
        b=GJcGN4nKcKP9ng4OSC56qAwqbsbn92tp/z5m3Tp8tow8fBBUCSfPIg0XYlbhR4M+u8
         LxMzgXLax7q+r8rKv3Nz048/qaTs2jK95PaVZ1aMATbty7RUbyNZcjusCl6Jhyu44Tju
         yoaaN7IX4+31xrzrq5Tu2vSt08Fob2F/Yoie5SabyK/AqX0HMCeEeG1Vl3vso2BjZtMZ
         VFnafQILFrAIt2n3G4CUP9qMg32epSy/GxOsxEI30FhTULcG7/GauWWgnVZc89OClqmT
         0urVpHKbCkvu2j1L0lgUF1TFTA45j4HpBgLf4bkNMijIw723Oa2bicgWUCs92CpUTAVw
         BJyw==
X-Forwarded-Encrypted: i=1; AL+hErEePUBpnS+I40UN42bQMW86nNPB+1Faa09AodPakVtAUjbHSW0HtBfyGS2v4NGcfPM7yFpwdbk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEIGoKIfykWVEB5CIkotrtFcUXNmZNd9NqlznZy7q+d5gQxxANC
	6XqHKDEGvWRoGDvPNynU6dewsLG27jPb0+pRY9dmiIMoNMGPzhhZKkTSJTe0jS07q+DxdkbfAH6
	5JP9JznrtpIRnIOwwhHoSGCnT536SqFlH8NJ7tMDvL2JBKFQgBSKF
X-Gm-Gg: AZFdTZf/qet1dnt3CeP0iyZzIsAJBmwKb+VP3pU2/UcJXmEwlgKLAThFNvYzp3Om3kv
	Ti5bRryCpSDfsq4pA0NCRUztxzbxYl5uYQ8UKZjy8Q1a8Q8kQwDOf5ChXUM5GMpJinXeltrzpMX
	xTFm4NgZRPiMVxpqIT0oOA+PJjv6wYHT0e6Blcin+5AWA1ELUjzLNZsicF8LwItq1/ZADT7luC/
	xFUQnLanWPC1UNgcZ1vHDHdQkf7StGzXKR93ZqdMKK9J41GaTSDx16KlXHFtPGxh0omfDjXX8nZ
	DsNU538wSgb+xwzOYGJ14CdvpehiJ2qtNCZR5DSqO39fowQOA+QViTzmeOx3bMdhhKFwlwv6NpP
	zRXQxDPB3CqyZM+2YYE6mFNo+lbQ=
X-Received: by 2002:a17:90b:1d45:b0:3b3:ff66:4097 with SMTP id 98e67ed59e1d1-3b5e0652b31mr8285290a91.26.1796613595086;
        Sun, 06 Dec 2026 19:19:55 -0800 (PST)
Received: from andrii.ai (mac.hestia.andrii.net. [2602:f337:ed:4865:7374:6961:204d:6163])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b616610855sm2057858a91.1.2026.12.06.19.19.54
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 19:19:55 -0800 (PST)
X-Relaying-Domain: andrii.net
From: Andrii Tereshchenko <opensource@andrii.net>
To: netdev-bot+sashiko@kernel.org
Cc: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Christian Hopps <chopps@labn.net>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH ipsec 3/3] xfrm: iptfs: keep outer packets within pkt_size
Date: Sun,  6 Dec 2026 20:19:54 -0700
Message-ID: <0351b770-db21-4ad0-b06b-48dd6bb21fff@mid.andrii.net>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <179601434315.3146.14435933528551398228@kernel.org>
References: <d72476bc-56b1-4d0a-8e1b-e21107a51564@mid.andrii.net> <179601434315.3146.14435933528551398228@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Sashiko (netdev AI review) wrote:
> This check only runs when the SA is created, against the header_len the
> SA has at that point. Is it also needed on the migration path, given that
> the new comment in iptfs_get_cur_pmtu() says migration can change
> header_len?
[...]
> Take AES-GCM as an example. On IPv4 the overhead is 52 bytes with 4-byte
> alignment, so iptfs_user_init() accepts a pkt_size of 60 to 79. After
> migration to IPv6 the overhead becomes 72. __iptfs_get_inner_mtu(x,
> pkt_size) then returns 0, and iptfs_get_cur_pmtu() returns
> min(pmtu, 0) = 0. UDP encap adds 8 bytes and opens a similar window.
[...]
> Could the pkt_size check be repeated in the clone path of
> iptfs_init_state() after __iptfs_init_state() recomputes header_len, so
> that such a migration fails instead of creating an SA that drops all
> traffic?

Yes, it is needed there, and the example is right (from the code; I
have not run it yet). A migration clones the SA with its pkt_size and
sets header_len again for the new family and encapsulation, and
nothing checks the one against the other. When pkt_size then leaves no
room for data, iptfs_get_cur_pmtu() returns 0 and the migrated SA
sends no data: without dont-frag, iptfs_output_queued() drops every
packet, and with dont-frag iptfs_is_too_big() turns each one away and
reports an MTU of 0. Before this patch such an SA, without dont-frag,
kept sending, in outer packets larger than pkt_size.

It takes a pkt_size less than 20 bytes above the smallest one the SA
accepts, for a move from IPv4 to IPv6, so it is a corner case, but the
series should not add it. In v2 the clone path of iptfs_init_state()
repeats the check after __iptfs_init_state(), and such a migration
fails, as creating the SA with that pkt_size on the new family does.

Andrii Tereshchenko

pw-bot: changes-requested
