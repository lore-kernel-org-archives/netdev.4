Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796928412;
	b=OAJ/pdD55ONSO3vkMa+nh7PR4aDGL3+lUT1u1UoIvFASbKbfv8BbDNBtO/FBPHZJJ8Sm
	 oCXevHf7ABm+WHFlWwgP2mw7u3ZdNNpSBtc+oTnx3fXSqoDzLdAeNowu9ihL9iZd1tTDk
	 TnwQ1vK+mNlwi5sywr/cL/+vZ3m99RUqZNG6We16A7kDDL8dpxh0j89Ays7A2XMGYCJDQ
	 0Jlp+118qd7Vl5qF4dvAUfubolCg9nQhDZZH6IA++j2Y1OBKr+0Box7YS6UPR415wT+Tz
	 ED1UWijin6gEr+3/O7V69/CO/6yN89JiGK6vtHaemvlDLcGce+iKDX20I39cmqyxseA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796928412;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=KOuocXtAXmqQvM8FW1LI22D7zBu6ZlyjggUnOML9zt4=;
	b=ie3ELCrQYa3yGLj2DS7aOkNtilsrvKQHrgrRHldNQFF5tCdclT43reGhOwpYzWXsrtT0
	 /1iysPgL33K+gQ/jNq+Hr2tHkk99bjxUylD/FQHq1XYbMA+IR+Hu4M6qcDWZaiph6+6VN
	 17SUo9j6p7Lnet1akUcBnCAsl0ZVYW0TXmAYvcFJx8O3gZpj9BLuoD2J2nPoDgUv7OUbF
	 LHXYmBpCN661QhQfH7osbIpZ/W91wlEjgru8E2d57Q1uLaGKo9+KSWFI/O4T8vXLPHS0d
	 vJwLUhFl76kMzRcxg431cizP2AyxaC5ZOz1zbBH+KHA1irGNTWpH6fUZZWm0v2rp15A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=J38vadfN;
	arc=none smtp.remote-ip=209.85.219.69
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6076A606A31A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 18:46:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6076A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=J38vadfN
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-92109408212so2105546d6.1
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 10:46:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796928411; x=1797533211; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KOuocXtAXmqQvM8FW1LI22D7zBu6ZlyjggUnOML9zt4=;
        b=J38vadfN/jKu/DxamqHfBBpV3phrXWbCKFjE5xNEr7440uULVsvkCDwxsBPT9bQvGz
         Z7cRCpC+qB/vdWYvUNJ5VMOTIBUs8MGCsul+CKUxyj+L5ovQd4tbJvBNYcJGagKRBv+h
         tD8+HSltF09GjUj7NUDFGUNUrgTKY4p3d/gZnrXG33/MzSJHpdQuCDbKEVsqdpf2TdFJ
         Q0FHzViWi5J/tzH7iMEEcSWPEKdeOdLRCGSVwSo7hQf8pvRfyGGdUZqBYusmxKE8ZfMs
         vX4B9hCZiPpPts6m7n6hlrTWE18mljgZCO4rc5ZsFDOeEy53p7faiDQoWXawXBVujA8O
         8qmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796928411; x=1797533211;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KOuocXtAXmqQvM8FW1LI22D7zBu6ZlyjggUnOML9zt4=;
        b=l/6Gj0/5A1rZXuV9YRMRYsQwBn2L1pj+KJ90MFnv7Iu3BZzNclE/VGmq9n7Bt5HjIx
         hK9NnDWizKPpKF5+1bVhXXxeG15Y9yTfwp1KMxE4RO+Jhf8rOKqcNNwWEMXrBqWy1lyd
         MCcSpGytUZLxPX+7E3/4A7BvL0kZb/H9uU4+uTHsIXwJ9kwFIWnNly8DNq6yWQOx1wqr
         PG030UGFu4c27yxnYoDsczsp/kCrX4nAB/nCIix5U8Bt/Gg7dNQy7J5W2Xy/xddrIwGN
         DWorHKrzCpHvn81aS0pCS0e6sLSx5TKNI2zBDmdiRspgeumMNMBJLqLRfWV1uDPLV6uh
         RoOA==
X-Forwarded-Encrypted: i=1; AL+hErFi3ewGH6E5Z6n7ostJ9mPb3QyEQ9IGR0vG7d0q9p34Di4XBCTX8hWuAehFihbYirdeHwWjzuk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHvJ6Gsml22Gn88hJ53W9/XsIMN7VB1K1C90NcFAxjY687GbNvJ
	UFT9sOaKnsrlhYDIkFWJB/wAucuL6Zicoe4VOWAJGq6r5/mmG8cSUgBMUqu9aSSyhUsSJbaX416
	mt8GA6HrlcA==
X-Received: from qvuj16.prod.google.com ([2002:a05:6214:330:b0:91e:9e07:831])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6214:2386:b0:921:d305:b4ec
 with SMTP id 6a1803df08f44-923c36d438fmr118218046d6.51.1796928410939; Thu, 10
 Dec 2026 10:46:50 -0800 (PST)
Date: Thu, 10 Dec 2026 13:46:50 -0500
In-Reply-To: <20261210093209.jxCw-8NH@linutronix.de>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261203-hsr_ptp-v14-2-1511ffd4c362@linutronix.de>
 <179640694996.3146.70057174470778615@kernel.org> <20261207111744.6dw8MZfO@linutronix.de>
 <willemb.34904d089207c@google.com> <20261210093209.jxCw-8NH@linutronix.de>
Message-ID: <willemb.1346d36c8ced@google.com>
Subject: Re: [PATCH net-next v14 2/8] hsr: Use skb_clone() while adding the
 HSR header
From: Willem de Bruijn <willemb@google.com>
To: Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Willem de Bruijn <willemb@google.com>
Cc: netdev-bot+sashiko@kernel.org, netdev@vger.kernel.org, j-rameshbabu@ti.com, 
	andrew+netdev@lunn.ch, danishanwar@ti.com, d-qiu@ti.com, davem@davemloft.net, 
	fmaurer@redhat.com, kuba@kernel.org, neelima@ti.com, pabeni@redhat.com, 
	praneeth@ti.com, pratheesh@ti.com, richardcochran@gmail.com, horms@kernel.org, 
	vigneshr@ti.com, willemdebruijn.kernel@gmail.com, daniel.machon@microchip.com, 
	edumazet@kernel.org
Content-Type: text/plain; charset="utf-8"

Sebastian Andrzej Siewior wrote:
> On 2026-12-09 19:30:34 [-0500], Willem de Bruijn wrote:
> > Any ordinary, unprivileged UDP/TCP/raw socket sending
> > non-PTP traffic over hsr0 can enable SO_TIMESTAMPING with
> > SOF_TIMESTAMPING_TX_HARDWARE
> > 
> > Since this path already owns a private skb_shared_info after
> > skb_cow_head(), clear the timestamp bits whenever the clone has no owner:
> > 
> >         if (!skb->sk)
> >                 skb_shinfo(skb)->tx_flags &= ~SKBTX_ANY_TSTAMP;
> 
> I see. I kept this as-is. Later in the series the cloned skb gets a
> socket assigned. At that point I added a removal of the timestamp bits
> if the socket is missing.

If this is only an issue in the middle of this series, not at the end,
then it is a less serious concern.

Still, when respinning, preferable to not have this broken at any
bisection point.
