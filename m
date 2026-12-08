Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796691644;
	b=Ux0+0KzvVqA6b1YNw3d/nrurJYCQKwzJclaxvBI+U1oxf/CivZ1IDvvbH7dI+sQ/TV7e
	 ntwAm7MbiAULHgUPFj1k0gPvv3mTmxNvXYvXAIW746yFzHeP/Mx5rXWZdEKrlFdcSuWKE
	 4fsUGU/jKu/Lde4/O9CglQR4kstC/eLFa+lMtDxNHbiuLLKmfUSFhkcomxiBKtDKbgpOw
	 9SIBc3/9ENmJ0yPzlKg/UDOsJh0XOM/01CXuwZ9NOKlY1/BBdecAUDuJwyVkCRJXbFwOM
	 rKbyOD9Jnj+iC5IuwG0HCa+ozWd8mU4y8F1/Jzepm2Hapcs8k0IAPKfhhwsREmPxfiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796691644;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=/K/IYdiRNy/37Ok9JRsGenl7UHDq2L88xRUrPB1ZaG0=;
	b=M8NvJxzQt2annhABga0XLiKAIeaoAZTozr/z6Y+U6uXQ3twtFnlDpWGZvc6EsCEYNEYw
	 2G225yRNjsyMxEJvqhkWYneIClCwHkKAOi3t9x27FQ4HJmZZklg0fwNliPdyaD7ibP8Lc
	 rV1fmUuv9JWR8XQDJWRrGF/m3mbeGHj/TB4UJSkw54Zw1J7r9esaX1Q6FeTDrPFbVMqJ8
	 AxkZOwlcXjUB/kfrQuoQV+Q8u/K0L1ppfCdZ74hAW6NGNepI2UZfF1BwAt2iJBudKeJwa
	 0SKXXY8Q2AhNfcDVENPA7jEGsP5rk//k7CpBPlBrW0ZytNIgwsl2Hz3DfUk1e7Aqs5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ohmnslhy;
	arc=none smtp.remote-ip=209.85.219.71
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1FE5606A32D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 01:00:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1FE5606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ohmnslhy
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-9212d968d19so76581476d6.3
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 17:00:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796691643; x=1797296443; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/K/IYdiRNy/37Ok9JRsGenl7UHDq2L88xRUrPB1ZaG0=;
        b=OhmnslhyyCTGz+0uKxBqkAWRRBmUClZeF+DgTxIfTH8NO8XANZbxxDSVnBnfffPs6y
         e79nU3qGXDaWmrQKQGKFd8R6o3We8TX1BMB4RyRbwIBscp74zs8XjAK9Kov9AiNKKA3y
         qmjF0SBsSKKW87ky4aURNSEQvP8WABMSiiEHM2BPR+v/YAtwiVhpMIf+vQOXX6WmEsA0
         IRgVnHsSOMQ5AgMXTS0lcDTa9msv8gV1XTP0rl8jfEXHeJ6XLgMrKEXFJ+9sSGhDydu7
         wWhhKcONHtyO0mK/pOfvwBvmIDiniiUajC6FpSJ6sI7EDlzQf05NezTPndmDtApVtHGf
         /NRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796691643; x=1797296443;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/K/IYdiRNy/37Ok9JRsGenl7UHDq2L88xRUrPB1ZaG0=;
        b=OO3oCMWHF3PeN68K1MuYrK/RAeo8KgTdihd5TghAqfG3GLrChAAsKHls4thB1jBXWm
         /j5BhwjNqwwVEb5Vun8s7I7f5dUEig6Zz+x08ZFKoC9BfiUaT8O8YM++ecUZXnm0tx+Z
         WTo+DdJfbtJMRyke9UzkQxjVayCZ0a4mhR3dgJP6MWY23h/Huc15Jp35lTXM3upQSHsh
         0O1IJYn9QQ9j62YpRhlNkPQ2teUVLPqxa2yN8Y4La0DTxEmm76BruvCw4b9R0q8Lj0nO
         WIBY3AIljGwHlFK1VgzQgmKiI/tyucoD47KMggH/tISswQfoR/2crdMNQb9YiBPOPg0R
         JbOg==
X-Forwarded-Encrypted: i=1; AL+hErH5bE/wf+AhpQxCYEZJI0V06fzOk7RQswTurKG5Sk8Rw2aVZLXHad9xZ44wN6DVbbrJYRqGUi8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEWlG/g9k6XgWecQurqre+rFvUy9j/QOwy5W6/gtbBw/cM06phE
	YB+8Uj7SUGaTe741xjPBpr6OkvI+nzRSsXaxlGISZ0U4AwM/qS4f3qMCNiVFHL9C1GiL6/rpwSM
	9ckkhG0hW5g==
X-Received: from qvbdu1.prod.google.com ([2002:a05:6214:9a1:b0:921:3d96:cbb9])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6214:c47:b0:91c:74be:97ad
 with SMTP id 6a1803df08f44-921e2684724mr191427096d6.44.1796691642659; Mon, 07
 Dec 2026 17:00:42 -0800 (PST)
Date: Mon, 07 Dec 2026 20:00:41 -0500
In-Reply-To: <axEqwoKBn16RFXBz@fedora>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261201-bond_broadcast_updelay-v2-2-969e1844f2c4@kylinos.cn>
 <179627939278.3146.9699110701797983880@kernel.org> <axEqwoKBn16RFXBz@fedora>
Message-ID: <willemb.39b81eba20335@google.com>
Subject: Re: [PATCH net v2 2/3] bonding: update slave array on link change for
 broadcast mode
From: Willem de Bruijn <willemb@google.com>
To: Hangbin Liu <hangbin.liu@linux.dev>, netdev-bot+sashiko@kernel.org
Cc: jv@jvosburgh.net, andrew+netdev@lunn.ch, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	tonghao@bamaicloud.com, razor@blackwall.org, shuah@kernel.org, 
	jiangjiehua1@huawei.com, netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

Hangbin Liu wrote:
> On Thu, Dec 03, 2026 at 06:29:52AM +0000, netdev-bot+sashiko@kernel.org w=
rote:
> > Thank you for your contribution! Sashiko AI review found 2 potential
> > issue(s) to consider.
> >=20
> > Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 2 (2) =C2=B7 Low: 0 (2)
> >=20
> > If you believe none of the issues are legitimate, please reply to each
> > issue of Medium severity or higher and explain why the AI is wrong.
> > If any of them are legitimate and you plan to respin, please let patchw=
ork
> > know by including "pw-bot: cr" as a separate line at the end of your re=
ply
> > (one such reply per series is enough).
> >=20
> > - [Medium] In balance-rr, updelay is ignored for good after the bond ha=
s
> >   been switched from broadcast mode.
>=20
> This issue has been noted in the commit description.
>=20
> > - [Medium] bonding: stale usable_slaves in bond_change_active_slave() o=
n
> >   LINK_BACK promotion
>=20
> This is a valid concern. I'm think maybe we should remove usable arrays
> for broadcast other than all these followup patches.

Is that sufficient. Notably, no need for the contentious revert patch 1?

Just keeping usable_slaves unused for broadcast and checking
curr_active_slave in bond_miimon_inspect()
