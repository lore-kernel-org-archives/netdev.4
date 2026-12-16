Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797449311;
	b=ow1ZG/6uJiHGWQ5RbMVTQE94icmUgrCZsanQhowRbc7QCf9deY5KqeftdFLccZ4h/Ksl
	 4KjARwm+BuRsHZbhQmu81N+LEnzHa61fRHeiPilTG8KHlbIwhd0RueJpOTkrI60XVwtX+
	 W/7OUfDoNGSf6bonO/20r1yTuUmmCxH/yBPUv5CUMEYjT7appj/VWXZv0IZQekLeM55oN
	 pH56PuHq1qEjT2uubJy1HJA/UvKu4eCBBMtPpHOtj77q7ZarVRJu+mEJPV/mbFYwxGS28
	 Cbt+kyli37j5KSF4RV7zFeUQIE7n8+k6NlpViT6nO1pioXs6gNJ0KBajWaLTBEId87g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797449311;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:To:Subject:From:In-Reply-To:References:
	 Content-Transfer-Encoding:MIME-Version;
	bh=86YZiuKjqc0Bamwhy7SBfAQ/AXGa50hoNXI3cd3Jc2k=;
	b=ASudV9QTISYrvvyp1TxbuMBgovLDMIBg4cwnBlIE9dGqwYZwpTvs3QfsyEljoS9Z362D
	 CcoH4uVzL6bnQzoDFaA9NJHNQ6g8X7DS6T9jf8Oj9guK+J5jVlHhrsDOLyKoKi48s1PbT
	 tCsogAtNobU7LYu7lTnXpnC2zJ00y7Z7EW6IRuq6zVIT/1tp2AQ/8wed18SDhpOOaLqOm
	 +PZjZEm5kl+lTYPBQqloZm99eRr/Ji0e2muxaN5ETzNrFRbTL47juy5PXJn9k7C8fgjuo
	 r6KL+I1H0Al7ezDos99jrZJPz5r9bNM4MER/QM5IMS7AedwruO/qXFradb1GlACicfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YXmxk8+b;
	arc=none smtp.remote-ip=209.85.217.47
Received: from mail-vs1-f47.google.com (mail-vs1-f47.google.com [209.85.217.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86902606A31D
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 19:28:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86902606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YXmxk8+b
Received: by mail-vs1-f47.google.com with SMTP id ada2fe7eead31-7db1bb9523aso306367137.0
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 11:28:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797449310; x=1798054110; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:from
         :subject:to:message-id:date:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=86YZiuKjqc0Bamwhy7SBfAQ/AXGa50hoNXI3cd3Jc2k=;
        b=YXmxk8+b60k9gZ2U6qI8dGxw8s0ZXxVKQ2+2JX+pvBE/nseRcmqNb0Fal1E8zk6CWu
         WLPNxkXpQUE9XS/qJbv0d9rb9vC+svyhsLTOqcwqsdsyddpaAwlDKGqnW7BlKwU5iN31
         sQJ1qWDuJAe8dYuB72Tcr6x6kVlziQgcr85QZAtRGXT9OKh7OKonXqI4RLYB110dR7NE
         h9H/GyIEKvN1XlWLXP+ABGPzQOqb4Dpn0v2mpyLYNvOtZ5UzwUGRH3wGLY5Wb1gieXrO
         XkDwx5EQOEhU8611+ITMx0d96nYxcuf7ZhtSOi0dNNREX/5Xt1MTjtOOgt5GIPQDDM6I
         lbiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797449310; x=1798054110;
        h=mime-version:content-transfer-encoding:references:in-reply-to:from
         :subject:to:message-id:date:content-type:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=86YZiuKjqc0Bamwhy7SBfAQ/AXGa50hoNXI3cd3Jc2k=;
        b=SmTarI9iGVe6tZVkZpyq2dNJ6+etBr3AixA/MlGfMM7K8UrrniHK/Vm7H71VEuUyYB
         Tw0rYOVvZ8+TONcpBRGXsoloLjoirIGchyxgSoQt0S2D/OlFSr4kdbirv/aEEqpsThjN
         es3YoCcft0BMDzk1edhpLmV4eciIcSLk6bsrR1MgODZhNabBfnTHaqiRxt+4IAtWLxDV
         Sak6zewoLgJKSFBKIYByyc7V0RQYzvs5bJ9wIDIcWJYr1tVLO5/GSB09Y+XRh2kLzC9T
         jKm2KcbvdRd6Dwviy5hHm0YG89oJpeKpRSmNKn1zfKEdkVZ7Jo6R261FyAdST2NmQtBR
         v0aw==
X-Forwarded-Encrypted: i=1; AL+hErHP6M5BmmofhmRzIZB0awvTetbFZk2RDxGbm4sH158bpCM9Lv+KTtKDpkCHCkbcVL2VyS+M6gM=@vger.kernel.org
X-Gm-Message-State: AB4q+uE51/rmQwVOAsaK7ozzjND+oPqDlpIYUibzc9xPHJlNdOwSisXu
	YD3V2yanPEplWsNLC76EgjRQqB9joENcWV+ji9iu1J/N6TLyNNHnm+mRbAYd5g==
X-Gm-Gg: AZFdTZfCBruLeMtqrAt2z5V2Gvl3C6q5jkAJIQOfh5NcaXerJxqsd+jyu7tZ2CpraZe
	dxZAf+Ksc6PH7IJmTcAvKcouISG8+hs12kRNeDWhqevN+kt8yNNinZuruUM3RfBRaAcwLxNYC9Z
	rGVcKReKoRdisAgAm59FKlF6pwWLsRJ9xR5YDGDahhzQH2ojxYqgfJE0/rvc9bntNfD5Tf/DNSm
	0N+Sq/u0JGvqPv5AuB+bZbFaOPMPi9iQqOHF6LAahzWLrOL+NblOh7BxwpLTRYzYTgh/vbfL6Lt
	VApoDYMGKJB3ukSzNnKeWgvAKwzWIbmqO77GrNuEUl8LLSyiVlbVGaBxp96B1WtG8/8M/qFLIz+
	Xp1uI9azjqhvdEGefqITeu19n54s6ugJyhb7Jls9HTM+eGtvjLBZDfnY/5Ly9iGlwHl3IWHbyQX
	2viNgsABvqiGLiI8R+qSIBzp2y51UjwDX+a8CEGi0frONfJdiZhpYn6zY1xFaMTGa7pemgEEbHg
	BGThRsp1aeRYYf7Z7asiKB47Kys9ITV9YwpdBNkvGJL3JlMPP//010e+NpaKyK7t+/bmJq7QPp4
	KDvC1OzblltPuUVwvR7MA/5CRHw/8mNG9zsVzavKjUrbuCNk3Zts5oerHnFAX4wxpeqlz8YSAuU
	5ZhuBhEXgCGwvQkTCjuh5/N2VrQlC3sJhsgOWvatLSVi7lMbkQVkWCYxzXFI1YTItGI6sv5IKy6
	ce
X-Received: by 2002:a05:6102:3c92:b0:7c2:b741:2391 with SMTP id ada2fe7eead31-7dd5fbcfa24mr419558137.30.1797449310177;
        Wed, 16 Dec 2026 11:28:30 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a187bb1492sm626704241.5.2026.12.16.11.28.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 11:28:29 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Wed, 16 Dec 2026 11:28:28 -0800
Message-Id: <DNMELOSX4XEP.33I9I7NH716BD@gmail.com>
To: "Graeme Smecher" <gsmecher@t0.technology>, <bpf@vger.kernel.org>,
 <netdev@vger.kernel.org>
Subject: Re: [PATCH bpf 0/9] xdp: fix truncation and leaks when copying XSK
 zero-copy buffs
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
In-Reply-To: <20261216185622.5655-1-gsmecher@t0.technology>
References: <20261216185622.5655-1-gsmecher@t0.technology>
Content-Transfer-Encoding: 8bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Wed, Dec 16, 2026 at 10:56 AM Graeme Smecher <gsmecher@t0.technology> wrote:
> xdp_convert_buff_to_frame() copies AF_XDP zero-copy buffs into new pages.
> The copy drops any frags, truncating multi-buffer packets (patch 9), and
> is leaked if it can't be queued (patches 1, 2 and 4-8).

xdp and driver fixes go via net tree.
Maciej already posted a fix for the redirect leak of patch 1 there:
https://lore.kernel.org/all/20261204193929.1168874-3-maciej.fijalkowski@intel.com/

> The i40e patches (2 and 3) should not land after patch 9. i40e is the only
> one of these drivers with zero-copy multi-buffer Rx, so patch 9 makes its
> XDP_TX send multi-buffer frames, which its AF_XDP Tx cleanup doesn't
> handle (patch 3). The other driver patches are independent. Any of them
> can go through other trees if preferred.

A redirect sends such frames to ixgbe too. See my reply to patch 3.

Patch 9 also has to wait for the fix of the redirect leak.
Once the copy has frags, __xdp_enqueue() starts to fail here:

  if (unlikely(!(dev->xdp_features & NETDEV_XDP_ACT_NDO_XMIT_SG) &&
               xdp_frame_has_frags(xdpf)))
          return -EOPNOTSUPP;

Without that fix every such packet leaks all its pages.

> icssg has the same XDP_TX leak, but is not fixed here. Its zero-copy
> XDP_TX also looks broken: emac_xmit_xdp_frame() calls
> page_pool_get_dma_addr() on the copy, which is not a page_pool page.

It is broken. David Carlier's patch fixes the DMA address, not the leak:
https://lore.kernel.org/all/20260625063121.24746-1-devnexen@gmail.com/

Pls drop patch 1.
Pls resend patches 2-8 plus the ixgbe and ice fixes as [PATCH net v2].
The ice fix is in my reply to patch 9.
Pls resend patch 9 alone for net after these and Maciej's patch land.
Cc xsk and driver maintainers.

pw-bot: cr
