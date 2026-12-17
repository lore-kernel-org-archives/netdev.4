Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797529620;
	b=fQRxQcwsDxJ1hmztXgRZaN3FYm2Kx+Ah6s6mjclFPSkIGESC1SgLs1TMrDg22ggeyIq8
	 L1M/I7zSizYhaUmS0dotfZy0EG4C4XUjLjf/PYj8/pfSrbSWJGzLN5/MWOkANMhvDbFD6
	 6+mIiByy83mQTuixnx4QzsWpJez2NqqyGfYv/TyhsW2qICoFW0Cr39/fp+LLnsBGDGphJ
	 RrCmCbh8Drrqyx76MeYGuxoUch/w24NgM20BfSFuEJ7Oc2kNQWTrh+CsuyfjlU1a53I/4
	 3yGn5W7d2pPLQRmf6T5JCxroaB8WsUCDKSp/kb6K7Kqbqgh6oSyM9MF+4wPi/5I6iJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797529620;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Date:
	 Subject:Message-ID:Content-Type:Content-Transfer-Encoding:
	 MIME-Version;
	bh=ohx8Uo2Y1YG2FUZMaVJDMy4Itnj/iskR9zVGfB1mPQo=;
	b=bTaU+PyUcM4K4dAwLkRmoLDsdIMsO3eHZX3VEWP5mBzONhY42ecuyRgpF54jnqEJQtTl
	 3eGOiuxq1ApXH7hlXbxDYJ+R1BU/j7QEiZ3FrCrhzTtCF3z0ZaGlYByuLagjqti+bxbbj
	 SGi7S8x7rXQX5Bc9oPgZQMdKfOmiRzgaZ46BcEEr9WHDoUtub5VphSeXklbG+VXUOyxs5
	 dIYC4OphWsfrw0EZWuAOAT/PJ68wCb3Lkv902dxhUgTB5gbMLXounkgnmKgCFjE+P3pye
	 yASJkLEfG1TVL70Y+HBfxxzEu6DppIS2fAwrtWJbnqbwhD5A9ogMfWoKPhyd7lqeeIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c3LlA8TP;
	arc=none smtp.remote-ip=74.125.227.131
Received: from mail-pj2-f3.google.com (mail-pj2-f3.google.com [74.125.227.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00D37606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 17:46:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00D37606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c3LlA8TP
Received: by mail-pj2-f3.google.com with SMTP id d9443c01a7336-2f03335ec43so4173225ad.0
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 09:46:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797529619; x=1798134419; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id
         :subject:date:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ohx8Uo2Y1YG2FUZMaVJDMy4Itnj/iskR9zVGfB1mPQo=;
        b=c3LlA8TPZMw4a/Be8jhPZU8oYF1rfQZ4w9bR77hHdkECDwidnjtnX4LkhOd6lVMKzo
         SlsS+sByN7fabSLDZ6YvfUe83Ey5SpEVJjHs3sh4Wp1Evx+eJd9YYqk86k+z+ILNyVQD
         jc9GK0zzUa/LPHfEO2tdoivqvhmKDcBewDr9EOjYWUf4czQUWLZNplIgMAnDSKRBtTtr
         AXTFWM+LcTVLc/SY0pvzbKHQDLXVFio271mbiqDBY5s94VO6njUx9gNsQQcK3/5mw1hv
         51tYTeT8htem32zAYu0iNF2bKu20UM66N5gZnfFNjW3eUprjL89C+5XT2nH6yK4ecEu3
         UG3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797529619; x=1798134419;
        h=mime-version:content-transfer-encoding:content-type:message-id
         :subject:date:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ohx8Uo2Y1YG2FUZMaVJDMy4Itnj/iskR9zVGfB1mPQo=;
        b=sx/7PCH8HdJvtV3lWjxWdQ2li2eetJ27BjqR4XHjHrCXEX/TMqYXdeIh4QSfntvmu0
         f9yHPmexRH0XaKmq+Rc/hqdHx7qihITfwcMPyuKgXIAu027njERbc3KVTnVGn5/yl1LW
         RH+vkLWUz+7zynKDM+ZeigcTeEpCkODNZcq41TlG/wNlYgp96lVZu0egAV95CCerfRKZ
         7rzKMg407U0XzLKNahfQZH8aiCZCgnKXKOZ2wHNVrXlBw3zKFCAdK/9FpZCsl60BTJpi
         65qp1XO67X2/BAhLQChDxlrwHkpAKY32UkdJHtsR7HWN6xRAn9o/kR6aRRHLYagVrhGb
         yvUA==
X-Gm-Message-State: AB4q+uEb6Y4OPbcqRaH8UC6NjUeSjjwLR5wgIoYlAIxddT8s6iuynDpE
	EvkzpUUI3BPHAHGuvKE5tQK1svc4vWqx85paMIyGvAK5/T0Vg1vMD5B/UsjbQpe5Oe0=
X-Gm-Gg: AZFdTZe/Nfv2GUiIdCuH99DbE+FnOl2i0pp7DLo/tVCbN4+Q0MjTQa99CE38dBTxHbo
	0x3piwrcBArAMdrSl+n6PEvkc1Dc/DWsCkWi0mCWhjFdLf2QK7XvFCnJgIOVwBAmzDH5AV3ULf4
	UHT13mJ2YRqU3vU2cLR1HPiMkI1wdsJ7qevfOAHDlUmqPRjQvy9CHGkKdvn/y34Tkr1pSgvtlzO
	IxWIQhZ1NYs2eCRJP8UlUB/RMkd+Ygj0L7TLqQt++lpcmFh920WIXjGakupBos35n2ROVR7jJJ6
	gpHrKkaI9CqW90iexJxq6umg3zsTsn9dS3oXMHVJjRnlBLeNRM8PkpZb300YxdrV9XFdqyUx+gs
	tJHAyUwcWpRi6Jlz+olnmneLqJ6SZA4ZSms2EOUcfVlwcEqsbyzNWK2RTNULdrC1O1tNeHfj37u
	lHOJZzzPN1KrWcVEqD1vGkXQwHjWxOqIsy6/3BBj4qSboMSZ2FvuPqcn9HPBIfgq7OapI7nZaFC
	bi32S7BRYr83vkMP+E0MKdtu8kwFN06lwYtjByO15EBcl5lTZrSjhtNqw0/wnaf1CDC2G9bgeF1
	e9X/Kym/13ByujdlvrjYSEgXBcp506YDMc9Io9AqR/LECZjrcgEDfmECZA==
X-Received: by 2002:a17:903:1b30:b0:2f5:1af0:36f5 with SMTP id d9443c01a7336-2f548b6c364mr26379235ad.15.1797529619130;
        Thu, 17 Dec 2026 09:46:59 -0800 (PST)
Received: from [169.254.153.211] ([131.143.181.212])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cf900esm80507435ad.69.2026.12.17.09.46.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:46:58 -0800 (PST)
From: Zhou Qiuyue <n0ps1edzz@gmail.com>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org, dsahern@kernel.org,
 idosch@nvidia.com, weiwan@google.com, kafai@fb.com, kuniyu@google.com,
 hangbin.liu@linux.dev
Date: Thu, 17 Dec 2026 14:10:18 +0000
Subject:
 [PATCH net v4 0/4] net: close dst device lifetime gaps during unregister
Message-ID: <20261217174653.2155100-1-n0ps1edzz@gmail.com>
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

Route teardown can replace dst->dev and drop the old device reference
while readers still use it.  Patch 1 adds the missing writer-side grace
period.  Patches 2-4 protect three readers with RCU.

Using the same test-only two-second delay before and after each reader
fix, KASAN reproduced all three use-after-frees before but none after.
The delays are not included.

This series does not change direct dst->dev readers in ip_setup_cork(),
__ip_append_data(), or raw_send_hdrinc(); they need separate analysis.

Zhou Qiuyue (4):
  net: core: wait for late dst device RCU readers
  ipv4: route: protect confirm_neigh device access
  ipv6: route: protect confirm_neigh device access
  ipv6: route: protect neighbour lookup device access

 net/core/dev.c   | 15 +++++++++++----
 net/ipv4/route.c | 12 +++++++++---
 net/ipv6/route.c | 23 +++++++++++++++++------
 3 files changed, 37 insertions(+), 13 deletions(-)

---
v3: https://lore.kernel.org/netdev/20261216135017.742-1-n0ps1edzz@gmail.com/

base-commit: 484e57d2728ce26614e362891e2567e84245eab3
-- 
2.56.1

