Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429131;
	b=htB4YXgecTSfp4lyJYSbUSTDuOherL1X6dDfeiGV5McBePuM+uLtCAOQHr39BDn1khb1
	 yJ5VRlN7D0SurkizVjwLrwO+EOZQKWqYctlv4kiD4zXRR9ZAEdPMDTdEQWOyDDqPxK7rg
	 TBe8QO4q8xFfvUytXi1ZUsMyapdqCzi+OVE9Kaxy0Y5Hj4gA42wKXGBS3xkCXpJcG9ZiN
	 NMZokJMucEGEcqsE6CXS5qHdaZMcCbaXqP4nu3A2lsLumDGgBL1aUpOAniUK2cMb+0TY2
	 vXoHsdvY7SF6RTky4sc0vjK4wHang3J6cbgVLNBSygDSXxfqk68H88xScab2QT2IzBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429131;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=mDP4BILOfboo/TGOEg8IQKC/68rTRylKDKZS95E2hBE=;
	b=PI/BINwMOLlZegNo07wpesKyK2VYuXkN9kJwFek7SLNaeKzxZRA5uPDy5ZbCePTZYUDN
	 5IBcxWN5nN3luCPL8+7DDZu6tl/7Uk6PPw0bimnh/SyMglrsZ/+LEgK177BPud7srRM37
	 JzsaT0s4yJpo50pGCjvVe+PeuE2/dnYKXEz+fzNgVzCryLsCdp73pPDBNA0i5NUGmJdzU
	 PihdADgC8cgP3Oq7S1kr21mVO5+5cnK/ISZQdMqna1kj+QBulWowS9b69p+kuHN0IWcgP
	 309MqgbCP6eHSy6UmKAGJAuqKiS682YjcEZuGCyG5AgLuHCqi5vmnAuH6tVTHY8wEwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dmnk.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eilZnqqP;
	arc=none smtp.remote-ip=209.85.218.72
Received: from mail-ej1-f72.google.com (mail-ej1-f72.google.com [209.85.218.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B672606A324
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 13:52:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B672606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dmnk.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eilZnqqP
Received: by mail-ej1-f72.google.com with SMTP id a640c23a62f3a-c52763ecaa5so184653466b.3
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 05:52:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797429130; x=1798033930; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mDP4BILOfboo/TGOEg8IQKC/68rTRylKDKZS95E2hBE=;
        b=eilZnqqP0f3lngvnN5mnkCp6IiiiJDGcVOQ92w+IQbLq+0x6b4OonCMAxqh8q6jjTQ
         qg/Uf7Lx9RwZnWxkZve62nElla/z3btCbOYkFBC754mAE91evQok0DjSf1Es45//cATo
         Ajy5mhAigzNdPrmWl55p+Gr6F5mFa6EMq+E9jaDwoR+clWlo+hAfsOa7j7UH1Wjfa/G0
         OyJzy7FB/F+VLU2vMZsVupzKW9faFPrNjzi0WiZerHs7gyV8I4P2dVRK1pK7zYyxJK8z
         AJecyT5HsKTsq58G07AAU1stFhz3IepihiEjqbbN9+e2GdF4o6yGMiU6EovR8RaXc64O
         N+AA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797429130; x=1798033930;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mDP4BILOfboo/TGOEg8IQKC/68rTRylKDKZS95E2hBE=;
        b=eAxn9hci5DSJwSPHQABJUygNWzr4F23ttZwBQndj/rj5lEzS2aJXDs2ErTyreLqlWy
         Sf1eUi8/eA0Kk/bjHumMrUefg1Wtkfv2w6wKLgZaie5WOJZOQL628GR0RhPNP3d2IOR/
         ohltstlDwUcyXqlPaUNfRUI3s4eg4pGf3dutG6dB/E1LuCtvT5xCGbZkZBUjOle9lI3z
         EO/MxL1x4iSZm4+O6M2Cq6ZADC4MF3oHiNO0bAknElvF1jgM1/7NP24r9lVpz0M3DOHq
         56oBX4WJd5pyvJ2xT7/h9O47WYB1VMhWuDLBCI/DBULJQWUKUiNf72rzYmlv8OT6RQ3O
         WY5g==
X-Forwarded-Encrypted: i=1; AL+hErH4m24GmE0WkYbL5KX8JAzGcTA1wWN/Fqh12dEiJ90+/5vHuRsnGjVnou4Rr2UgBaWGmlp7jOY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFofTrYuM5F6IkTunLTAd6sisk4N4bVsXtN6Wb6ooBAJQlWdOXw
	jep3Flz7xKwiA6cmV4YWydyFxc6Q/DCPd6txqTB9aokIJKcAkLiTUfoMF1kaSXNn4e6QBvGaRQ=
	=
X-Received: from ejqy5.prod.google.com ([2002:a17:906:4705:b0:c4d:2eea:d319])
 (user=dmnk job=prod-delivery.src-stubby-dispatcher) by 2002:a17:906:e71b:b0:c52:4eb6:3a76
 with SMTP id a640c23a62f3a-c566e46efd0mr250513166b.24.1797429129537; Wed, 16
 Dec 2026 05:52:09 -0800 (PST)
Date: Wed, 16 Dec 2026 14:52:08 +0100
In-Reply-To: <axgeavkZtJSPQNHH@google.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261130160424.2650506-1-dmnk@google.com> <axgeavkZtJSPQNHH@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216135208.23978-1-dmnk@google.com>
Subject: Re: [PATCH net v3] inet: reject multicast and broadcast bind
 addresses on SOCK_STREAM
From: Dominik Maier <dmnk@google.com>
To: Kuniyuki Iwashima <kuniyu@google.com>
Cc: "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, David Ahern <dsahern@kernel.org>, 
	Ido Schimmel <idosch@nvidia.com>, Simon Horman <horms@kernel.org>, 
	Joanne Koong <joannelkoong@gmail.com>, netdev@vger.kernel.org, dmnk+artist@google.com
Content-Type: text/plain; charset="UTF-8"

On Wed, 9 Dec 2026 00:13:43 +0900, Kuniyuki Iwashima wrote:
> Why not do that in __inet_bhash2_update_saddr() ?

Checking conflicts there would need unwinding after unlinking the old
bhash2 bucket, and would reject SO_REUSEADDR INADDR_ANY connects when a
unicast listener shares the port. It also still silently rewrites a
SOCK_BINDADDR_LOCK address on an empty bucket.
