Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795951764;
	b=mQc5J1twmaFizSDqVbPq2NozaT8rpmMlsR6nVRRp+tvXEG3gFtHPMZt+WJKODu24CdpV
	 aPKlB12ZVNHebonkf19DurXoLdzggEhoHFEnxzz8vLpgGDj0o0njGYsSydIuzoKX1/hnQ
	 Ftbppx82f4RsIQ5NnzudZTTPyNOKk1VZEvWPG0saGwHLgOQSyebSvQHOZr4tbaaeMySze
	 DPhbl6q9bRoKwayGzACH9cxkeCcMz2UzQwkRbnNPXZS661p24CQmh2u9KYHDCyRa/xXUM
	 OStiCzc2MEyrq1d46wmNs+rS8onPJUN1P8BUGi0Zkise1jq5/xu5VFdP/gRfuv/sSpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795951764;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=OfYfIaKo6YBkbYTsQRt2aKuSDWSvvHn7ozNMU2bkwJ8=;
	b=WuhhopDyr8cLJPE55y6Ce73ImNkOerbQOHD0Zu3vmliI+kk0CAdIh6OQIGhTWF4TC9SY
	 iFuWBtUgBeLYWTZs+nX8/B5zz8MOF7HdyipqsY7TVxUW9+Zye93qWzCH17iyA+A+g5jsH
	 DCbFfqsUYUnL8829f25FCPgUvFn87QplR4aFxZv5drgiAoe9maFZJmbRRP7eNDlPZvMZe
	 9wvD6KuqdF+4eX3Qznmw506D3+ne6hI3aK0JiKdLioe3RZEGvImLRjztYyVhk6JhQdNGL
	 dTH8RfJ8r1ThMIJHb+zMIux4BGR3hTmZ7kjC25EbWUVIvE9++rPaXPawT8nxNw+3BXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ORmfVEnj;
	arc=none smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F97B606A323
	for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 11:29:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F97B606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ORmfVEnj
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6b167ffd132so14856424a12.1
        for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 03:29:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795951762; x=1796556562; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OfYfIaKo6YBkbYTsQRt2aKuSDWSvvHn7ozNMU2bkwJ8=;
        b=ORmfVEnjDPb7TdbFQFplunrh8u2gf+Dmw+mST8ncPjkDK8KPc0KnxEsTfB7TR4KU0c
         onJfK/t5VpM3Q05pa8TRqob9or07uDmZ8+tatw5wEBsfiQ0HB/OR9YgKPMI7y+c7iVY7
         TBp1Ts4lRLIJsaut5PQWadMmxWbpaZqFyxeH/Jn32jVOM/vtl+O7pHroWBwM60D0B/T7
         WNkclG6GNtnL56pMRts0KK9FJSElqgsR14Z5VdmevQiOzMi2LAvuE0xSguow6qLmD9w+
         torEZ/7RvRzzBnSzH7dvCyscg/JYc9p/HXryQcn7RSK74JhwhynefbzU0f3HE/PS2t2J
         Hhag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795951762; x=1796556562;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OfYfIaKo6YBkbYTsQRt2aKuSDWSvvHn7ozNMU2bkwJ8=;
        b=I9BU+Nrv9TlVcMWf7C4D0OCtqEgQc9/i/gnaN06LY27vhWCtoJRUnSrYJItEDknFWB
         gKgYr9EsfolxQAxm+KeyYqI5rH4hdJl3aulUgq8f20YQLLGbRlMvNuzgmAUHQ9+HCBrn
         OjS3EGq2w3xjyVeec3YRmOGFWHOVhBonvCsKVu0ZLB89CsD5sZjB4BuQpWlEgTfq7baz
         jUnELCtdGD57Bs5ZnKJQS5M1Tqc3HL4xmS4wqp7a4vke12IAJbvPQHU+oFbEjdYcFKAT
         /u64bAXZqxproEOZN8ZKTEbVsXmIoHlolQPOqllWx3Lo8yBqTM/858zAN93tmWPFl/Gd
         qivA==
X-Gm-Message-State: APuU4Z8VzF7PiOY2dJv/eSUdyxWsutzzTZ5h8E5cMpK2YB9hxN0vwgyO
	wg2jXHPFVS8J852u4hWd+i72oYEwST/jhZKQuI8LepPTN7RKxAU9uteVk+594RAJww==
X-Gm-Gg: AZFdTZfLZSZHo50PmhtOmdug+4whxO8ZS9oHb1vDcXjhM7P6FPk1cfHoLL8fMFch/tM
	Wn7qbhnyTtLFTFTbGjqzwid0pMpr5STtqXz8BmZVWEVxiIrCv5zaAOkozDCtxSGQeEe5lyjNMGh
	BLgev2M+V0Z4cS4OG+RNkiIdeIa6GWDr6SbFPtb0oFe6JHF1bEsli04JT6thC6rdPzi/ILdtM/t
	DlOKiaWT+rC8ZMwVlcC866mgEaSHjfRn00lHXZyRQ4I/fnBB0iHIhCYP3QygvixvZkCPhiAeHov
	MMMVei49bYwdz58qcghw2rABleh+BjH3Rw+ez1NG8tVCCK7FceuvvhjAL5aG6slUXAV6vn0JD6K
	RNainKCKNpVVNhB3Y0lVKKQIwXPp5WJ6E5mZWhSX8MrDdeq+qBdH6jskRr1zuyVz56D0QOhf5ki
	2LN3KZ36U7iZq1AIx9tD2ZV81+fY43KCz5tTlUyf0ZaF10HEhnJC/KdRuLBaHrg+fmG+kmaHTYZ
	Uy9rIoyuYEldrjfVIeKJg8D9Ee6K5OSGoKkxrtmazVik1WNQwl34CxH2UOXcggbnyLDE2g3twpU
	0Bi/5+0mZXGw3Vjdnb0JCURCQ3iAxjwyKcp0P3d6veXShnopvfrwc5ohih/j+3FpgA1HlZG8jJp
	9riuR/Jxhxz1sOGh6qXIFiydS9ZxzqlRnygLW0pzln8Njl/NqfRgY9A6sfJqB7AcTl5ao8rDWab
	FXLzmZKZFslDqxBAyQAAPUYweVU4U87v0A7ARQGMcRJv+sEZGSA6hpW8LT8LAMKRmAd60rveAaA
	OyFlzlLzIxWwg/+mlfwEvQgrDj9vgUyLsrNr3K1w5lNog7IoHJTALU7MUkScHrABi44ESKLuNxW
	IW8zqM6OfuJA
X-Received: by 2002:a05:6402:2105:b0:6b7:6485:23cf with SMTP id 4fb4d7f45d1cf-6ba37e935femr23384428a12.42.1795951761577;
        Sun, 29 Nov 2026 03:29:21 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([217.26.234.239])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba370fc020sm12926905a12.25.2026.11.29.03.29.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 03:29:20 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: sdf.kernel@gmail.com
Cc: netdev@vger.kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	willemb@google.com,
	willemdebruijn.kernel@gmail.com,
	ncardwell@google.com,
	kuniyu@google.com,
	alice.kernel@fastmail.im,
	wang.zhan@smartx.com,
	marcelo.leitner@gmail.com,
	lucien.xin@gmail.com,
	linux-sctp@vger.kernel.org,
	dsahern@kernel.org,
	steffen.klassert@secunet.com,
	nbd@nbd.name
Subject: Re: [PATCH net 0/3] net: gso: segment length of encapsulated GSO packets
Date: Sun, 29 Nov 2026 12:29:25 +0100
Message-ID: <20261129112925.1451886-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <awuOY-_d7MECkOTk@devvm16445.scu0.facebook.com>
References: <cover.1795884313.git.julius@bairaktaris.de> <awuOY-_d7MECkOTk@devvm16445.scu0.facebook.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 11/28, Stanislav Fomichev wrote:
> This seems to be making gre tests unhappy? Can you check?

It is "netfilter: ipv6: fix out-of-bounds write in fragment
reassembly", which was in the same branch and left it in the same run.
Its new check in ip6_frag_queue(),
payload_len + sizeof(struct ipv6hdr) > skb->len, runs after
ip6_protocol_deliver_rcu() has pulled the skb to the transport header,
so it is true for every fragment and IPv6 reassembly fails. The case that
fails in the six ip6gre_{flat,hier}* tests is "ping GRE IPv6, packet
size 1800 after MTU change", whose ping is fragmented.

> Or is it the ipmr series? Dropping from the PW for now..

Neither. ipmr v7 stayed in net-next-2026-11-29--03-00, where every
ip6gre test passes. In QEMU on net 28a371228d4e, ip6gre_flat.sh and
ip6gre_hier.sh three times each, the case passes 6/6 with this series
and ipmr v7 (Ip6ReasmFails 0), and fails 6/6 with the netfilter patch
alone (Ip6ReasmOKs 0, Ip6ReasmFails 589).

Could the series go back to patchwork?

Julius
