Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798656219;
	b=WjbxSREb6MYutx8/fpXtrZkVITNnZveqh6Qx085a0qWy3qQpf/82srYO2tAEC6GDCvF3
	 nX+ETr/UqXL+uVXiEG9oSxxRydnptSXjZYotnN0ZhqUpo8FuSLR3sDsusvQkh1m1VB1n+
	 eGhyi9Gv1yHm626bPkVpZb7viRufGS2FUHaT4p1uw/L9qWuDerzBxlHQn1eyKumcCG/mp
	 D3dla/YId1zA9Z6KBHqqbbMAl5LogG/ogEqw8SoYctKXYLmg9lXICus0Dq2ri9ezutxiZ
	 jXGh3MPMRthNXaMqsPBolScc+gRKpQlfPBgBNfQN/iiSJ/yZOcQVMJfNOWPuCgPh25g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798656219;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=nKn7Hb+sDltPw2fgrkb8rx2T3Fn+zQu2cVpNTOpGJRA=;
	b=X0PzE+syy3eSdp1/N1rITho1cKk02/lcsI4rvTqFdeD0CAsNUdmnUKgh10FAgLKvqdPK
	 0TYv5A5tWNL27kZXJe0NSr3nLVse8yHtmYMOUsv1Edmv2rlK4w6mZVXrx4G40Nj7S6xhy
	 aXKyKYg0jy5uSGvAgE2dJTr6dewa+S5MCRNXn+8D8q8y7L5xo1M8JX4tiM1HZiC4xD1Xy
	 71b68yaWGybK3OQpe9HnKJyZmvJi0vfC5RrwW7FE0HVLbwgu7rgIWGXrZMl/JYLar69W+
	 yiU6RZ+lECbetxljYBC0W8KReJvLJ9AZUZkR97NPuXQxzfCynKViD+oj41/WNCQ179w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Z9dkLAWZ;
	arc=none smtp.remote-ip=209.85.160.198
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44FFD606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 18:43:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44FFD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Z9dkLAWZ
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-5607a298a75so86543761cf.2
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 10:43:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798656218; x=1799261018; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=nKn7Hb+sDltPw2fgrkb8rx2T3Fn+zQu2cVpNTOpGJRA=;
        b=Z9dkLAWZSEZARgyymJwmx+vkslKQCnj6iJMgE3hIQ8a3MDhtZRR1ViMXA1cblEPPVB
         HiidpdC3YXJKwDJ7X+yEgJA1sNnJqeWX+K6LY/LBIAu6RdoOeHRkSRvrhQ9zWdQP2HfD
         Cb4Ji/3g5cxfT5JTW61bi+AenqCIOJ8NFCRJeuto9yOw46ZDDs2GRcgLCRr+mR4ugKOg
         Su7kYuuGBx/tVeWRisBO2ERzZ76kaaNzFnd+Usr+bouOHJFqefQFGJyI5SdxtTFsfhWS
         9mLW70at0i1YDVMuX/Rx6A70jmHNrmJCuxrEwiMUBQLLu3XpyIVORFLhWypfLdSlu9mZ
         taww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798656218; x=1799261018;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nKn7Hb+sDltPw2fgrkb8rx2T3Fn+zQu2cVpNTOpGJRA=;
        b=D8DS/XckTx4g8b68mHtCCM/dqx+KR3y+c0rTC7H1aF83oEHzFE2QYkeMmEA0aoYM8L
         1krfOS43TImbgRzoNy+0JfGLCzKJPwTY3e7LewTJVSImOVZhCshXLVccjCbcgzHbQ6AR
         Tx67iGxVCLysic0RSSjDwRRU+Jph3Eln3agGv7k2wEYDkakLZ+9LujqT/ff8UKz3rriQ
         VywWqGXSlSfnXHlz44lo8EjUMxphqh8QyOymowwyO7ZCBpxTg3Qj1tG1LG0bni4l7fx/
         hiKdVj0Ap4l9m+A0zK8sxRFNhXBeCXE2vsXRFhPpphE4ltTilUcxPr8kaTtM6ftTWqu3
         fPaw==
X-Forwarded-Encrypted: i=1; AL+hErECtn6VDmtu+PZ90JiKPGFhIC3agt5Vyz//fxsZY2iuEK+6h/tQNbdewlFc2X/pfPvAOwtfQOw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHYyPit5QFMoAHNAsN7sXVptJd/vXLPFQoxWhjfbvY2liweQ/6k
	xIBQh0U8uoZmpzKHzZVafH64bXqbX1dfltYSF3cgPQSXIQPp82XqjEsHm2C9kQLw0aH3fQBZGJ1
	Anm8os+IhRA==
X-Received: from qtpd1.prod.google.com ([2002:ac8:6681:0:b0:538:3ce0:ecd2])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:ac8:5992:0:b0:560:465b:8a7e
 with SMTP id d75a77b69052e-5608f42f248mr442762111cf.5.1798656217925; Wed, 30
 Dec 2026 10:43:37 -0800 (PST)
Date: Wed, 30 Dec 2026 13:43:37 -0500
In-Reply-To: <179833607844.179043.18280164425399343473@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261223012403.3843534-1-zhenwenliang@google.com> <179833607844.179043.18280164425399343473@kernel.org>
Message-ID: <willemb.10e81cb3fdb4@google.com>
Subject: Re: [PATCH net] sctp: wake all asoc waiters when the association is freed
From: Willem de Bruijn <willemb@google.com>
To: netdev-bot+sashiko@kernel.org, zhenwenliang@google.com
Cc: linux-sctp@vger.kernel.org, netdev@vger.kernel.org, 
	marcelo.leitner@gmail.com, lucien.xin@gmail.com, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com, 
	horms@kernel.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

netdev-bot+sashiko@ wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
>=20
> Critical: 0 =C2=B7 High: 1 (1) =C2=B7 Medium: 0 (1) =C2=B7 Low: 0 (1)
>=20
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>=20
> - [High] The fix does not cover a peer abort when the association is not
>   freed.

I suspect that the issue is real, but also pre-existing and as such
not a blocker.

Also, the Sashiko mitigation itself is likely faulty.

> Pre-existing issues:
> - [High] This problem wasn't introduced by this patch, but a sender
>   blocked in sctp_wait_for_sndbuf() on a newly created association is=E2=
=80=A6
> - [Medium] This problem wasn't introduced by this patch, but
>   sctp_wait_for_sndbuf() (net/sctp/socket.c:9353-9381) can consume an=E2=
=80=A6
> - [Low] This problem wasn't introduced by this patch, but the comment in
>   sctp_cmd_new_state() (net/sctp/sm_sideeffect.c:895-899) no longer=E2=80=
=A6
>=20
