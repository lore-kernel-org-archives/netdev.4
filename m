Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797607713;
	b=nscFScDIcnq2GranyKBq0jaW8d9PY1uDGYJyFdpxJFquz+zmdLs4jDn/suqU4FJYtvtT
	 mgo8pBT+Et16oVZYfFrB4XJP8PXI9O7fts/J3Y/9KHKVCCG4bXNAgu1StEP6khQWwvdgs
	 DfcyfiyVBybm+YvaOhgd2JDAr7fCV0CCewAiZkYVP+95qRUYEtwGldZuD0ntxGtCX7Jpb
	 HAxjYCs3tA4h/C5udJIqCc3+9u0pF/67NbYr+NV7foTkfMU6U0crx+rWE++79nsnpQeoA
	 frtomwq1QjlVhNNezTABeZNrdBhaMKB1dZg4LshBas2bqZYxBcXPVxZKDDXgrbKS4YQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607713;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:Received:In-Reply-To:References:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=ZLsXfFQCE+8br1SA9iUfaMUoBdWY42sKIMz9nGkv+hs=;
	b=Z1+ypzulHw33FK5+98CrYVpvXihMYHenyQmmveF2JITm4zQKgTrdXLvm5hTGDXm6AYKc
	 /pke4jBAxVzB4xSk2FnFMJb++80BXaql9UQZRkh81JeIbr+lLT5DV0QonMc1SVywvhyAo
	 nNWZqIiALhldhCmwGFKGCflw/WcUH/i1nsuhKTaY+3wTBhuN6HJh2vLEFV0inanpYQou3
	 cqJL0HTSqiHU15z2TRy9+yGO54Wza8yotHQejzzYx5y2gXuMYbakXzRrDPW9sY2V7aQ07
	 bmbjXGLkXcoG5nz0bTa6AIE7zOiwv2g5lvj5IAkGNp9EJHEsPehFpWmm31IdRZL7aGQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VbXdFgm2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.50
Received: from mail-qv1-f50.google.com (mail-qv1-f50.google.com [209.85.219.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 604EC606A691
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 15:28:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 604EC606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VbXdFgm2
Received: by mail-qv1-f50.google.com with SMTP id 6a1803df08f44-921e7e4b493so25382106d6.1
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 07:28:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797607712; cv=none;
        d=google.com; s=arc-20260327;
        b=UomB2hw7r9EzokrhzioqtoJjikaQ+2vD5+TnNw2c1yj5XwTrcTZNvQSM5qfqnIPAtm
         IvaYZba8UCVSfHqki9m4MhRyVX53YoDUjnFww3QipNhWC/rI4CVxxg8SEFXckZfjZ0Wn
         il4ajaNhbMxsSaKnFEwgS25HqtcKeEkbOIuMomzTxFkOTia9fcWf9P0Iesn236QgPsKw
         dsQeQVBOhOaqtURX/zmxqxdUAWLC44VD3dn7iQ4a1sGLskibjgJWYmdaAEh5166Ji93Z
         eqHSuVXNSvoSrAJCJlhp0WkXwbIVUKlVDQ7yVEVZ1bE3ulhUcF8v+krnqz8vy8t2+hfv
         5+tg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=ZLsXfFQCE+8br1SA9iUfaMUoBdWY42sKIMz9nGkv+hs=;
        fh=YvBMxg5niaIcXBgYaVSlOPNfBeJOTbbcJ/ZqL7wQMdE=;
        b=DVUZ92TrYJ2/pvA682Y9AeRoAJ6NeE341akQuGLQHUHh7iSh4y3DL/f+fEkvTioNaM
         ILm2/TkbKS1ve1c2dW+Omuj6KcOklZldOHUFJyFjNl+P77EDEeFgeGZHsUmV52Tua0pH
         80Pwofj37nncSVN0mF4fXO+z2s3AYKgZuINcsVceTdBjKfg9/Nmq5dy7dStFg8ADshSR
         liPuZLXu6O+k7EvM9dpRMdGjtavhCdd2yfvd3SjhMbiIEad3gVHOMp/F94DuNZLbG/Qj
         dISrBGjfpzy6bj3WaLrEwELPHh3qdbrTD3SFB0qe+P5qeae0UuNN5xtzcIskBuBoJv5F
         Ubfw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797607712; x=1798212512; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ZLsXfFQCE+8br1SA9iUfaMUoBdWY42sKIMz9nGkv+hs=;
        b=VbXdFgm2/M5aXE5UDh41IZSbSEzdvUUQnyYalq73xDY8iCagtNHWVjskhUrG0dEjaf
         0YqW5x1X5wHq39c2JiUA8PyCHGog3p6/64FKuHwOh/MsRDIPWszppZH9jA4VHPOfQPHF
         P8XzICGMQAqhWiu2HiwSA9kFQg5YrJPwjpicZhkvg7HKpf5965X2D/FsEl91cst985P9
         hRs5GcyK6su/C6b1laXcaJ0Jnzkse/YUmVlamOAaMzLebCmtKwJU17n6viGJRHxjBLxH
         ATZa9TvRqK4E41y75C2p+H7t9xmjJu2OuWwrlvA7O0KD1KVjhQyiWw4eO87BS1+iuYsL
         HUMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797607712; x=1798212512;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ZLsXfFQCE+8br1SA9iUfaMUoBdWY42sKIMz9nGkv+hs=;
        b=O0UrCkAIWyKUcD7ckl1/IsAecj10veQWCeL1Faapq5hvOApDnoh8IjJkn9S5olrNm2
         4/Llc1tBy4cwUro54IJiymQ4/SxnQ3LVaYo38wa5JSuB0fTQ/+BGFyHfusaNRD4lrkwb
         s25JY0IziIHlDyEBO3VvnDGXsmqwmhcd9MhEZJVfP48CkNjtBCWSzNgN7lUAik4bdXp6
         N4Pi5YE4jeI/KCiwNg/iryRZg1/pD6WRzt38+4VPYQz9t8KJKI+ynQFFNEdy+DVFlsBE
         w+Xc1G6YCnb9dOBQ7gDMR+OEsTEV5/9/D+OJsedoA+1cLY2GojqsReCGD9wFaVtz+QTh
         tEWQ==
X-Forwarded-Encrypted: i=1; AL+hErFcZi+RLoL6EEH6Em/1ixqcuSdV09+XdlZJzWg/39tZfi2j4gWmx7YQBRtqX1TIm9L2YXDHTuQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEIuHlkPKdlRlOVEFgtjp3C3BVb6brRXQg4bDbIL55IHF/MTeEN
	kynxaghF/SC9dR/8KodiFRmasyEsmyMB0e2zasTGZ2tIKMjfNfy6O1j+ssPbLnD8JfHTcwp+XbL
	rm4+GURhzYyE5azz9xFld00muTCAAk0YUeVitMfBu/w==
X-Gm-Gg: AZFdTZcDwHyj4/LJbKIJ4ijIFkakdvv14MaLSc+VTpQiFxpkOIaGrV2lyb5p4fkFkmx
	tP8I/RdX2lqbXz8guKjgWKawfnsICflWCo4uTep3V9s1079EmVEuidwErafujw9nCD5tWb6NR0y
	ccfOeF/9rxzOFUh5ba7KLYKpjNqiD2wpcTCINMzPdGA1aHghSwXZTdecNfalnjj5mnQFGjZl1iZ
	qGlgx2ExiYJNDmohONU7auURyk5HHIxeD7rUpKPOT/Bo6OGR46V/FY41VM2fhbLubUOEwLRtklj
	ssfyrYSj5kC+3JtMdUk0HvunujcW5N+i/rlkXpA2vzQEf7hULYrJiJbjD4Wfvvd/+we4xf73yXc
	ooroW0ORijF3tawCDQ4M9d3s8poSusJ8BbdyPBMJ+bXTCOo72wy7R+/NOXSY=
X-Received: by 2002:a05:6214:29ed:b0:924:331c:71c2 with SMTP id
 6a1803df08f44-92453386c04mr103296256d6.34.1797607712222; Fri, 18 Dec 2026
 07:28:32 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Fri, 18 Dec 2026 07:28:31 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Fri, 18 Dec 2026 07:27:55 -0800
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Fri, 18 Dec 2026 07:27:31 -0800
In-Reply-To: <179756854321.3144.7071581838975162212@kernel.org>
References: <20261216151816.29692-2-samsun1006219@gmail.com> <179756854321.3144.7071581838975162212@kernel.org>
From: Yue Sun <samsun1006219@gmail.com>
Date: Fri, 18 Dec 2026 07:28:31 -0800
X-Gm-Features: Aa3M54q5oLTiihjl0xeN7PH34dF0GEkTx8CLfBM99wSmsZLZitcDlC8dOqmubXU
Message-ID: <CAEkJfYNdquAa3du7TOTygwsFCOdXDAzpAeKBfthKt6ew-4ZXZg@mail.gmail.com>
Subject: Re: [RFC net 1/4] net: rtnetlink: Pass the request skb to rtnl_link_ops::changelink()
To: netdev-bot+sashiko@kernel.org
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, 
	pabeni@redhat.com, willemb@google.com, andrew+netdev@lunn.ch, 
	netdev@vger.kernel.org, linux-rdma@vger.kernel.org, linux-can@vger.kernel.org, 
	bpf@vger.kernel.org, bridge@lists.linux.dev, ipsec@lists.linux.dev, 
	jgg@ziepe.ca, leon@kernel.org, jv@jvosburgh.net, mkl@pengutronix.de, 
	mailhol@kernel.org, subash.a.kasiviswanathan@oss.qualcomm.com, 
	sean.tranchetti@oss.qualcomm.com, sd@queasysnail.net, daniel@iogearbox.net, 
	razor@blackwall.org, idosch@nvidia.com, olteanv@gmail.com, dsahern@kernel.org, 
	steffen.klassert@secunet.com, herbert@gondor.apana.org.au, 
	maoyixie.tju@gmail.com, xmei5@asu.edu
Content-Type: text/plain; charset="UTF-8"

> Could the @changelink kernel-doc say that skb may be NULL when the
> callback is called from ->newlink()?

Yes. rtnl_changelink() passes the request skb, but a driver calling
its ->changelink() implementation from ->newlink() may pass NULL
when there's no netlink request. I'll document that in the
@changelink entry and clarify that the skb is borrowed.

Thanks,
Yue
