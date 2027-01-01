Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798764421;
	b=rwVvzP+zMGtr1VHRk7barrwocGmES3xiQ7g4zF+cPUMeIzgONBAZzRkYcRU40EhqtBPI
	 1wHZ9VrlSzad0P+Th0v7U057PM/yn242bp0J+bVECpkCI4n6TWfcRmwNfjO1XAUiRkkii
	 v9xYCc2yEFIOk1brIcBIjPsdClIPjOC+YSLhZLel5s9H7nq6ExuQSuT9TqL3IxR7wSKjd
	 S4YCCDJLM5Gkp/Ud42Thmq7cZL7+ugzEguXj3k7vy/ifcnlGqioyzZ2MgUEoZ7lzSKEdQ
	 9XkF7hAm/RvvXAZC075YppTTGtFENSwygciUtZGlex9JmecmHAms9TWmsJkaon6zcjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798764421;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=r5IuM4HAwfCjtMhncXX+RAzij4dV7/BYWhVAQVxWMTc=;
	b=VaiPLYGcqJb8Z5A6arWtKDiThjwKRcGAgl0mOPlT63hKJWc2yCilKTrOpywNX1QGUg5r
	 oqz7JB2O5a2a61yEzDVuTqDiVlhD9kU69TjqyJDjoaxsoqPF1zLfgeRrpM/1RJKsgOeTQ
	 OLgObBAapcl8jOBxXlXzCZxRNw65ZAsf7VKfr8Az8jDSP93EGAyoXvTvvr6QmMa4LnOj7
	 BoqE05+vN0JHiWyCHTZglonUXMMUSe7NFH2Zt/dQXJyas3qcD3kbT/dKiukbAqyEQdxjL
	 X2xfYs/Z0TfkiuR6SCdUI5cG7BX7/RBMghzNwfEkHUdmTwbEA2OHQjWG1WHtFuuh43w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=DI8QAKH3;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F92B606A6A7
	for <netdev@vger.kernel.org>; Fri,  1 Jan 2027 00:47:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F92B606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=DI8QAKH3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798764420;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=r5IuM4HAwfCjtMhncXX+RAzij4dV7/BYWhVAQVxWMTc=;
	b=DI8QAKH3wpmCBgn2JnQIpjrAcirmEOHmOe8s01L99rSk5LSX6UvczVKBi3MQfWqvVfanYy
	4OUq9vIMBUhHTLSf5YLwU7z27WpdQyOXrD9XueLaGOu+ipCiWVMO6tpoFN526HughflrkW
	+G4US810CrLPy9GmOeRbu0F2mO8PTCo=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-464-BfAaCP8UP76qOTo1NIgtUw-1; Fri,
 1 Jan 2027 00:46:56 +0000
X-MC-Unique: BfAaCP8UP76qOTo1NIgtUw-1
X-Mimecast-MFC-AGG-ID: BfAaCP8UP76qOTo1NIgtUw_1798764415
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id D4EE11800743;
	Fri,  1 Jan 2027 00:46:54 +0000 (UTC)
Received: from dhowells-thinkpadp1gen8.rmtgb.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 3F8E43753E;
	Fri,  1 Jan 2027 00:46:52 +0000 (UTC)
From: David Howells <dhowells@redhat.com>
To: netdev@vger.kernel.org
Cc: David Howells <dhowells@redhat.com>,
	Marc Dionne <marc.dionne@auristor.com>,
	Jeffrey Altman <jaltman@auristor.com>,
	Jakub Kicinski <kuba@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	linux-afs@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net 5/7] rxrpc: Fix ack parsing to mark reneged ACKs as lost for RACK-TLP
Date: Fri,  1 Jan 2027 00:46:15 +0000
Message-ID: <20270101004623.2197878-6-dhowells@redhat.com>
In-Reply-To: <20270101004623.2197878-1-dhowells@redhat.com>
References: <20270101004623.2197878-1-dhowells@redhat.com>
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
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95

If a packet that was ACK'd becomes NAK'd (ie. the peer discarded it), the
now-missing packet shouldn't immediately contribute to RACK-TLP's packet
reordering detection and loss detection by timestamp.  The packet wasn't
lost due to network issues such as reordering - it was received by the peer
(and we were informed of such) and then the peer discarded it, requiring a
resend.

Fix this by marking reneged ACKs as lost immediately.

Fixes: 7c482665931b ("rxrpc: Implement RACK/TLP to deal with transmission stalls [RFC8985]")
Link: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261020201258.290827-1-dhowells%40redhat.com
Signed-off-by: David Howells <dhowells@redhat.com>
cc: Marc Dionne <marc.dionne@auristor.com>
cc: Jeffrey Altman <jaltman@auristor.com>
cc: Eric Dumazet <edumazet@google.com>
cc: "David S. Miller" <davem@davemloft.net>
cc: Jakub Kicinski <kuba@kernel.org>
cc: Paolo Abeni <pabeni@redhat.com>
cc: Simon Horman <horms@kernel.org>
cc: linux-afs@lists.infradead.org
cc: stable@vger.kernel.org
---
 net/rxrpc/ar-internal.h |  4 ++++
 net/rxrpc/input.c       |  4 +++-
 net/rxrpc/input_rack.c  | 17 +++++++++++++++++
 3 files changed, 24 insertions(+), 1 deletion(-)

diff --git a/net/rxrpc/ar-internal.h b/net/rxrpc/ar-internal.h
index f0c8cbcc5dd5..20dd6bb86b63 100644
--- a/net/rxrpc/ar-internal.h
+++ b/net/rxrpc/ar-internal.h
@@ -1257,6 +1257,10 @@ void rxrpc_input_rack(struct rxrpc_call *call,
 		      struct rxrpc_ack_summary *summary,
 		      struct rxrpc_txqueue *tq,
 		      unsigned long new_acks);
+void rxrpc_input_reneged_acks(struct rxrpc_call *call,
+			      struct rxrpc_ack_summary *summary,
+			      struct rxrpc_txqueue *tq,
+			      unsigned long reneged_acks);
 void rxrpc_rack_detect_loss_and_arm_timer(struct rxrpc_call *call,
 					  struct rxrpc_ack_summary *summary);
 ktime_t rxrpc_tlp_calc_pto(struct rxrpc_call *call, ktime_t now);
diff --git a/net/rxrpc/input.c b/net/rxrpc/input.c
index cb34b428336e..cd931c0a6678 100644
--- a/net/rxrpc/input.c
+++ b/net/rxrpc/input.c
@@ -888,7 +888,7 @@ static void rxrpc_input_soft_ack_tq(struct rxrpc_call *call,
 				    rxrpc_seq_t *lowest_nak)
 {
 	unsigned long prev_sack_mask = 0, flipped, new_acks = 0;
-	unsigned long a_to_n, n_to_a = 0;
+	unsigned long a_to_n = 0, n_to_a = 0;
 	int new, a, n, prev_sack_nr;
 
 	/* The SACK table could be shorter than the previous. */
@@ -957,6 +957,8 @@ static void rxrpc_input_soft_ack_tq(struct rxrpc_call *call,
 	if (summary->acked_serial)
 		rxrpc_input_soft_rtt(call, summary, tq);
 
+	if (unlikely(a_to_n))
+		rxrpc_input_reneged_acks(call, summary, tq, a_to_n);
 	new_acks |= n_to_a;
 	if (new_acks)
 		rxrpc_input_rack(call, summary, tq, new_acks);
diff --git a/net/rxrpc/input_rack.c b/net/rxrpc/input_rack.c
index bd29c53af04a..22c063e294da 100644
--- a/net/rxrpc/input_rack.c
+++ b/net/rxrpc/input_rack.c
@@ -142,6 +142,23 @@ void rxrpc_input_rack(struct rxrpc_call *call,
 	trace_rxrpc_rack_update(call, summary);
 }
 
+/*
+ * Mark packets that flipped from Acked to Nacked in the SACK table as being
+ * lost.
+ */
+void rxrpc_input_reneged_acks(struct rxrpc_call *call,
+			      struct rxrpc_ack_summary *summary,
+			      struct rxrpc_txqueue *tq,
+			      unsigned long reneged_acks)
+{
+	while (reneged_acks) {
+		unsigned int ix = __ffs(reneged_acks);
+
+		__clear_bit(ix, &reneged_acks);
+		rxrpc_rack_mark_lost(call, tq, ix);
+	}
+}
+
 /*
  * Update the reordering window [RFC8985 6.2 Step 4].  Returns the updated
  * duration of the reordering window.

