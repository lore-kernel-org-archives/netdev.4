Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=136.175.108.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798495979;
	b=k7aIV7sYxEdNGKmWGxlzJJ3la6BgWF9ZBPQOMoCuBs38XwGYJQd79s58H9meyAswEUa9
	 vCXgmwBveG+MUYb3K1zzT3xrVIWCko+QbTT7kprZ8DFpLyY2ce+CoVGs/J6LLMLEXAsbo
	 VorK07D86NXaGAZ/SD7isNszO9tPdDmRdaMixfAMzpg7dF5dRPa442OGyMgVbQv+ZjS5L
	 o4Cc9hxNe6IXheru7e2DcrGaGrLEXeXIXGsE6OerhxnlY2HgWTPymhC5qtmg5u9G7iwBb
	 IQlit40Qvd4mqJ0Q6/69HG4AT3cxtqlO87417TQPpk5kcmc0CoDR6Q/DG6o1dpgaSZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798495979;
	h=DMARC-Filter:Received:X-Zone-Loop:X-Originating-IP:Received:
	 DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Authenticated-Id;
	bh=gn12Ma9z1RRsfqtIJuyT4kv7KADDBl1Gjtjhp09CKNQ=;
	b=wTby1ZIV+I60hb/CiKFQeEXth8IlxeUNbVyH8h5KsxyxX6QXksIAHEG9zee8EgghiFE/
	 MdMf1qmTe/SP7F6ID9sNWJeIVXTDEQ+v1YAN8o7kz6VUp0ORibbSiNdaWwooSKIk2Tbu9
	 HdtHADK+15G87RzzBD+tsP0IZ1+cIa/TB0RAbVOx9CjrEX1xIac3QDaoAZPanYfhRvzKJ
	 lKDb27x/O1OvEmG910b8dGuKLK9Iiosg5jmDTqFtVFq0NdCmaSeVKCRrrDPyg2whWJB6A
	 PJVDK4HpSS4GMLP9/IQeQiqhttVgFWCH4A2USv/q31b9ZUIJ9oNy4ja8629vlZQjDow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=devling.xyz;
	spf=pass smtp.mailfrom=devling.xyz;
	dkim=pass header.d=devling.xyz header.i=@devling.xyz header.a=rsa-sha256 header.s=x header.b=Cj0qD8SB;
	arc=none smtp.remote-ip=136.175.108.53
Received: from mail-108-mta53.mxroute.com (mail-108-mta53.mxroute.com [136.175.108.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3F70606A683
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 22:12:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3F70606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=devling.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=devling.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=devling.xyz header.i=@devling.xyz header.a=rsa-sha256 header.s=x header.b=Cj0qD8SB
Received: from filter006.mxroute.com ([136.175.111.3] filter006.mxroute.com)
 (Authenticated sender: mN4UYu2MZsgR)
 by mail-108-mta53.mxroute.com (ZoneMTA) with ESMTPSA id 1a2beb69a11000b42b.00b
 for <netdev@vger.kernel.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Mon, 28 Dec 2026 22:12:47 +0000
X-Zone-Loop: 14147db4a2ae485eae7e53ea9910d8de55a9f8163654
Received: by filter007.mxroute.com (Postfix) id 4jyrDp0wP0zWZhk;
	Mon, 28 Dec 2026 22:12:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=devling.xyz
	; s=x; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Date:
	Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID; bh=gn12Ma9z1RRsfqtIJuyT4kv7KADDBl1Gjtjhp09CKNQ=; b=Cj0qD8
	SB9wDGigpxPO3VVkb6Qxvgf+SKUTxbfUWpEbe63i0469DCOoX3EAYEmpaRjyqWRJyNLbUMlgimZUt
	Mv5YwKe4oph/cLWQogmk6P9lIvJ4OJgWgwIkIMnSlmY2E37l9ttcijx5KXzQrSffqxOB7hHb/tkNi
	5QXawDz5o1F4cFLdzx4NJOLWD1ob520AypVH00XPno8hpUW57KMfgsZewmZQ2YzL/+7KAX5DdGtvg
	sgdDxLLMQdbT+SacECAoajKtLWmsQWhHwukw7+N/Hqd1yoQFHrGVAUno/ywDFOnP7FMtkBLxMUa6l
	yYVpfobqbIexXEI/QeAMdvcxlMnA==;
Received: from submission.mxroute.com
	by sunfire.mxrouting.net with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.2)
	(envelope-from <valentin@devling.xyz>)
	id 1xiIxM-00000004zSM-24MX;
	Mon, 28 Dec 2026 23:12:40 +0100
From: Valentin D'Emmanuele <valentin@devling.xyz>
To: netdev@vger.kernel.org
Cc: linux-sctp@vger.kernel.org,
	Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>,
	Xin Long <lucien.xin@gmail.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Austin Schuh <austin.linux@gmail.com>,
	Valentin D'Emmanuele <valentin@devling.xyz>
Subject: [PATCH net 2/3] sctp: do not queue a partial delivery event on a closed socket
Date: Mon, 28 Dec 2026 23:12:03 +0100
Message-ID: <20261228221204.3204097-3-valentin@devling.xyz>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261228221204.3204097-1-valentin@devling.xyz>
References: <20261228221204.3204097-1-valentin@devling.xyz>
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

When an association fails during partial delivery, the abort_pd()
functions queue SCTP_PARTIAL_DELIVERY_ABORTED even on a closed socket.
Nobody reads it. It holds a reference on the association, and that one on
the socket, so neither is ever freed, and the port stays in use.

Only programs that subscribed to SCTP_PARTIAL_DELIVERY_EVENT are affected,
which is off by default.

Do not queue it on a closed socket, like sctp_ulpq_tail_event() with the
other events.

This patch was written and tested with the help of an AI coding
assistant; I reviewed it.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Valentin D'Emmanuele <valentin@devling.xyz>
---
 net/sctp/stream_interleave.c | 3 ++-
 net/sctp/ulpqueue.c          | 3 ++-
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/net/sctp/stream_interleave.c b/net/sctp/stream_interleave.c
index 1113b34553..695d43379e 100644
--- a/net/sctp/stream_interleave.c
+++ b/net/sctp/stream_interleave.c
@@ -981,7 +981,8 @@ static void sctp_intl_stream_abort_pd(struct sctp_ulpq *ulpq, __u16 sid,
 	struct sock *sk = ulpq->asoc->base.sk;
 	struct sctp_ulpevent *ev = NULL;
 
-	if (!sctp_ulpevent_type_enabled(ulpq->asoc->subscribe,
+	if (sk->sk_shutdown == SHUTDOWN_MASK ||
+	    !sctp_ulpevent_type_enabled(ulpq->asoc->subscribe,
 					SCTP_PARTIAL_DELIVERY_EVENT))
 		return;
 
diff --git a/net/sctp/ulpqueue.c b/net/sctp/ulpqueue.c
index 735c8bdc64..01fba4a616 100644
--- a/net/sctp/ulpqueue.c
+++ b/net/sctp/ulpqueue.c
@@ -1110,7 +1110,8 @@ void sctp_ulpq_abort_pd(struct sctp_ulpq *ulpq, gfp_t gfp)
 
 	sk = ulpq->asoc->base.sk;
 	sp = sctp_sk(sk);
-	if (sctp_ulpevent_type_enabled(ulpq->asoc->subscribe,
+	if (sk->sk_shutdown != SHUTDOWN_MASK &&
+	    sctp_ulpevent_type_enabled(ulpq->asoc->subscribe,
 				       SCTP_PARTIAL_DELIVERY_EVENT))
 		ev = sctp_ulpevent_make_pdapi(ulpq->asoc,
 					      SCTP_PARTIAL_DELIVERY_ABORTED,
-- 
2.53.0

