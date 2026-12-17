Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797489059;
	b=pzwvk3NMSwhsATYo/4rzL+rza9C455/0N6g2mW+psRcbIpZomLaSCnN/Qp6suo2H4S7t
	 FMJ9m9XCFFxwLTh9z2SVO4Byb4cQaLcFntOGPWDRgFh7xgzaRq6PYOg7DZaeIpeF9g+/W
	 yvjqX2SWTvgoVGoxzcm46ldhiIRErTTcbSHZ5scWewv2wGSHxPjmbyiwIOJKE7oFVUECv
	 dMTKB1ZWPcbbGqkuTlIObKuRW/FttMV0oLs9zPqes9FML0Ixg+Q0115WL6aQxhQAhJrHr
	 BpZXBWbriIi+1A/flS0J3XfN77c0yfgisfjxRmoluJJg3/mvNNlAnwEpvpx03PLqSjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797489059;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=galbKilydif1+DV7+Yc5ncotHhy/BAjXvYvsK/MRYOA=;
	b=PnzYiUZa38C8coLIyvBRbrLAqFETH3zWsCqHFIZxEvd/T9k246elCvQ0GymaH2BDiyLa
	 d0ZC/U/8nSMIsPbN8gvJ5hNGoD3g/AZ1zPPBY9GKl0RG4K4itKHASBhjCQSnf8JrUE6hq
	 12cN64F8GlRPUpmfWB8OCwD4MJeZCnrDxI6InJXBZGADp0y797YLzXRDtJqtHHCV6s2I+
	 8gCmdvuxl6N+4ZokPnV+mPx/YSlsq7suf0BkkQ2YcJ6QD/v5wqCbbBowzCkQt/Cff9jh0
	 Tp813hkg/vR9aMftCHV2FFJ/mdN8IbWrnDsxsMLfGWtVqWSYnz98z/lj2Cgx2KDIiCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--starchang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Kpx3KxLJ;
	arc=none smtp.remote-ip=209.85.210.197
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01FD5606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 06:30:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01FD5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--starchang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Kpx3KxLJ
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8b5e3b5daffso526609b3a.2
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 22:30:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797489058; x=1798093858; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=galbKilydif1+DV7+Yc5ncotHhy/BAjXvYvsK/MRYOA=;
        b=Kpx3KxLJjcKGxDCGXwcWBNMGe0/ufTk8C6jQuHHPBEXn/xpjPDrN5A+movZ15PTaz9
         Kz8el3vO1D2QAEh1LWQ2TwyYpLgOgJDchpTcKrFHSMwknhdJQdUQ0QQyJYQcLmnOuNY6
         qZpiGXg+Cv3QnSI7P5cbCzPFlomKNSoMPHI5UStV1BfWar/T+Y598m4Z8igZKBBitX0G
         MKE0NFQVgajzOaVm+3YXdPYPS1KA5kpu3Dt94c6xWxzXa/V3hxEhsTydKpXqbYnj4OZ1
         iH9BmjmXJT9x83DdExkcFKsq3YYFXrSdkPJHR18+aMpjUipNGX5sqAlxekcCVvjltBC8
         56GA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797489058; x=1798093858;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=galbKilydif1+DV7+Yc5ncotHhy/BAjXvYvsK/MRYOA=;
        b=cQbDG2KBlBI5/cK6dUvo1RmcZjND0ZYqJKhNkiOM1+v8TDNT4DvpB4/BOl2n4us3Pn
         X0woHe8w3vf6EmRBe+IOkk4hVyQunzLnt5MGEaIqIin4W5a0eHwvmaDDg5vvTvJS2I3g
         oQIHdS4HZoaBYIrIMetORD48GhzAMKfYaOSTE7YRfW93MHqehMQd6T4YeTK3TuQ57Lyv
         y/XD+sG1EEiR+Tjqynlm5x4gkN0Tc0+TyQ+p0o9orusH2k0ssamQCbhGPLl35ccvJsAj
         uMRAhUCc6ej9prC8V9LhXo4IGxMy6ElKSPi+sowJOzE1hbGki0b49OmON8H7nu7UjHT/
         O7Iw==
X-Gm-Message-State: AB4q+uGHOauPB/boRkktFX0P9NnVR82SVYEQNZlGKLJ/7+0jxXenjapF
	A+lXUJ8Vxg30SHA3/X0XzA7G1FmOQIQPctQcce3+E50QNSGc2mBESR/qCL9zeewv7aWeGdTYtq2
	Ar5t9NXNWQoJYqwxmTA==
X-Received: from pffj4-n1.prod.google.com ([2002:a05:6a00:c2c4:10b0:8b6:29f9:ce4c])
 (user=starchang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a00:4198:b0:8e0:e442:687a with SMTP id d2e1a72fcca58-8f212b9f2b0mr623789b3a.38.1797489058115;
 Wed, 16 Dec 2026 22:30:58 -0800 (PST)
Date: Thu, 17 Dec 2026 06:30:55 +0000
In-Reply-To: <179731075149.3136.8756434883537302489@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261211021618.3608436-2-starchang@google.com> <179731075149.3136.8756434883537302489@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261217063055.1117134-1-starchang@google.com>
Subject: Re: [PATCH net-next v8 1/2] arp: Add arp_no_learn_l2_multicast sysctl
From: Star Chang <starchang@google.com>
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org, 
	dsahern@kernel.org, idosch@nvidia.com, andrew+netdev@lunn.ch, ja@ssi.bg, 
	corbet@lwn.net, rdunlap@infradead.org, skhan@linuxfoundation.org, 
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Thanks for the review. All four points are valid; v9 addresses them:

1/2 [Medium]: Agreed. The drop accounting did not cover requests for
local and proxied addresses, and it ignored NUD_PERMANENT/NUD_NOARP.
Learning is suppressed on every path, so v9 consumes these packets and
no longer reports SKB_DROP_REASON_UNICAST_IN_L2_MULTICAST for them; the
commit message is updated accordingly.

1/2 [Low]: v9 adds arp-no-learn-l2-multicast to the ipv4-devconf enum in
Documentation/netlink/specs/rt-link.yaml.

2/2 [Medium]: v9 clears conf/{all,default} arp_no_learn_l2_multicast,
drop_gratuitous_arp, arp_ignore and arp_filter in both namespaces
before creating the veth pair, so the results do not depend on the
host settings.

2/2 [Low]: No longer applies, since the drop reason is gone.

pw-bot: cr
