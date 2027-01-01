Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=136.175.108.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798768898;
	b=Su9rNXxS2zQwgqYBrf+jP/u1O/wCYWyGASkMbxeK95BCBu/pPSznYdOgVDP2NCRCWPol
	 tMLFAbaGer+TGh30VGRE49+aPtT/8Aml3qQrzRxlEppDa9E7lompraZUHC+pD9ywac+Ei
	 WFdp8atjYk+zA8n3+SHFfLKEfFcJ5XEjdPmAnlhOJz+uivkOATfjtINCKjH13D7K/zjEy
	 bR0TS2rF/3GcYoyY+MuU+s4D51tz8pxPl4RdEYuJbAY4+x5pO3CNTj34HnArbZ4nVFdHs
	 ZRCTwgUzALOgbceKakLxI/Fngb1Wvs84pGxnF5E4+qzbFEY7cqS8ennTwz2sk8qCCmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798768898;
	h=DMARC-Filter:Received:X-Zone-Loop:X-Originating-IP:Received:
	 DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Authenticated-Id;
	bh=Vr7JmI8whI68rgSX2LkIxrC+pKYgDER7L4pbAqU1l4g=;
	b=V8DLEODjG+yh5R/btcw3Hz5YPoVgz7bEFG11NWnCH7caC9VSG4ugKqdznYTivO672z2/
	 11WP1vpWKuMzgHiJ6GoRzmNTA8O8bbEUizrxUZJh7cOXVLjmVhU2G/tokmdTLUGnSdQLK
	 WYKWoxbAnBgYPb3vKz1yD2xOe61DnTkT9kquY17htdeEbVGogbSBKSOa7tew1SC10cQVw
	 x6uSARUhJTdgq1v7/yf4MF3rn1D2XU78Kd30lOgQTnfctOmkwBo3pmk6XoW9fgyCEUEFX
	 ScnmNtTeknTKFC7vnke9oZDkQbszmvotUl93qUZi27sgn3hTqkNOXWA6lnsp8VvG/+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=devling.xyz;
	spf=pass smtp.mailfrom=devling.xyz;
	dkim=pass header.d=devling.xyz header.i=@devling.xyz header.a=rsa-sha256 header.s=x header.b=NbeyrLkC;
	arc=none smtp.remote-ip=136.175.108.148
Received: from mail-108-mta148.mxroute.com (mail-108-mta148.mxroute.com [136.175.108.148])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF42B606A31F
	for <netdev@vger.kernel.org>; Fri,  1 Jan 2027 02:01:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF42B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=devling.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=devling.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=devling.xyz header.i=@devling.xyz header.a=rsa-sha256 header.s=x header.b=NbeyrLkC
Received: from filter006.mxroute.com ([136.175.111.3] filter006.mxroute.com)
 (Authenticated sender: mN4UYu2MZsgR)
 by mail-108-mta148.mxroute.com (ZoneMTA) with ESMTPSA id 1a2cefb0cc0000b42b.00c
 for <netdev@vger.kernel.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Fri, 01 Jan 2027 02:01:29 +0000
X-Zone-Loop: 13b650c7251f1b94847450533b4aad02e64374e2a6a3
Received: by filter007.mxroute.com (Postfix) id 4k0n9H1kkfzWZgj;
	Fri, 01 Jan 2027 02:01:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=devling.xyz
	; s=x; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Date:
	Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID; bh=Vr7JmI8whI68rgSX2LkIxrC+pKYgDER7L4pbAqU1l4g=; b=NbeyrL
	kCc7+yzSHEJPnQzNdnsheFs6HRJKA7wqA9sFA1GPwsab4ULleIupdBBxb9dZjFlLKXenMHlqfxew+
	aQOnokeZT50I29+xfqB6p41MsSDpbod6T2rxNd/adiYo9RJZjNnuygfDvx4aGwyssppia/PwWw9i7
	Iyi8vxA8oMIHYSaNaFGQsJ3bZxHA+XMvTb9rESPKR16XN4MFfvKWj+w5acmCbZ2qR5SufC6qrKGh3
	nnNloKEnxJPtxm+IyLqIbEY7hhp2xEvu7yE1AMM5pECZ2+Z+TWTW34CMU2WqPin5Ojq6bVJOPRSrI
	sbbuiYMP+aJ+hGC4/tDhDxqSxhlg==;
Received: from submission.mxroute.com
	by sunfire.mxrouting.net with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.2)
	(envelope-from <valentin@devling.xyz>)
	id 1xjRxJ-0000000H6RB-3HRJ;
	Fri, 01 Jan 2027 03:01:21 +0100
From: Valentin D'Emmanuele <valentin@devling.xyz>
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org,
	linux-sctp@vger.kernel.org,
	Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>,
	Xin Long <lucien.xin@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Austin Schuh <austin.linux@gmail.com>
Subject: Re: [PATCH net 1/3] sctp: copy a fragment for reassembly before acknowledging it
Date: Fri,  1 Jan 2027 03:00:49 +0100
Message-ID: <20270101020051.2596913-1-valentin@devling.xyz>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179871235307.2435140.13081784686069057053@kernel.org>
References: <20261228221204.3204097-1-valentin@devling.xyz> <20261228221204.3204097-2-valentin@devling.xyz> <179871235307.2435140.13081784686069057053@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authenticated-Id: valentin@devling.xyz

On Thu, 31 Dec 2026 10:19:13 +0000, netdev-bot+sashiko@kernel.org wrote:
> Does sctp_ulpevent_make_rcvmsg() need to copy every middle fragment that
> arrives while partial delivery is active?

Hi all,

No. In v2 a linear middle DATA fragment stays cloned during partial
delivery if its TSN immediately follows the tail of ulpq->reasm,
or the cumulative TSN if the queue is empty.

On net, without Austin's v3 5/10 [1], SCTP_PARTIAL_DELIVERY_POINT
lets us start above a gap. An unfragmented chunk can fill it without
walking ulpq->reasm, leaving a queued middle fragment as the next
head. Checking the tail saves a walk but can copy a run before an
early last fragment.

For linear middle I-DATA the U bit selects sin->pd_mode or
sin->pd_mode_uo. I copy only if that mode is active, the MID and
next FSN match and the queue isn't empty. Another stream can keep
it nonempty.

> Would it work to copy only this chunk's bytes into a chunk-sized skb?

Yes! In v1 skb_trim() left a packet-sized allocation per copy.
Copying a bundle could take quadratic time. I dropped the twofold
bound [2].

In v2 I copy just the payload and use skb->truesize for
sk_rmem_schedule() and later for event->rmem_len. Clones keep the
per-chunk charge.

event->chunk still holds the original packet, so sk_rcvbuf isn't
a hard limit on total memory use. If event->chunk->head_skb is NULL,
sctp_recvmsg() uses event->chunk->skb for the address and socket
control messages. SCTP receive information still comes from the event.

The 55,800 bytes in [2] came from charging whole-packet copies. With
v2, KUnit first saw the 65,536-byte rwnd reach zero at 66,600 bytes.
That test calls sctp_ulpq_tail_data() with 1,800-byte DATA fragments
during partial delivery.

[1] https://lore.kernel.org/netdev/20261226231437.304988-6-austin.linux@gmail.com/
[2] https://lore.kernel.org/netdev/20261230041131.324121-1-valentin@devling.xyz/

Valentin
