Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798764418;
	b=AFyojtH4ICYYgf21uTMJydhhnjBe0F4aD687LmPcavSMt2G5IZ51XV0M6kmhUDUfLmyC
	 DRKNTPVW03DqyWIYeoZzss3tAQcJhzGnYYqj1cexswejTsjcqMtCGeuGkvWflzA6ZUctt
	 ioEsZxaG2SbL8rw3Q/ovcWThy/5USrdYadM7QPkG1cHXlupYMYCdywOOfupkKF8TVDnT+
	 ug7EoXJR1wLJcIpmnATEjSvDADIHq95YDuMIL7KwDqOiy8fFkqI8mBfMy9ACUjV8YYUGZ
	 o73iDqkayi10LAt14n77FdfzLHIZheV00V2ZJbPklmS8PgpZFMzCFLqrVvO1Xbq/aGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798764418;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=+QYwYt8itenvJQDmxEMcQmsiHe0A7cjQnNZy2Np9joU=;
	b=UIHJqsvyvOSrPQSfmmohJ/vraXfZMXtzWGxSrZk3TNIWb01SGlQWqV/9FeDpFcV9WSsK
	 M2o7devcidND0sieVLWq9Kupi4Iwg7CvQexyft2B9hDxTV29IQHnFwLH29frI8ajnBYQQ
	 9XYsXFuaYP7p4PHcmntXr0Hu83ZHgGhf8xmYFvPxmbBXegosrkxQLPe9LaZyTmJp2N2R9
	 jdV1czdeKdd0KO7h8mVNO0TJ/ACdNFYL1kb7YWPmEX7YNv6FOQrVi/Q09MIAN171NCK4Y
	 R9yk9d578OawCrQKpDeizz183gPslmiGSX/E/TlUf2Z8780FSmmxTBDfxr/9xHzR0wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Qx+PymSm;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEBD4606A685
	for <netdev@vger.kernel.org>; Fri,  1 Jan 2027 00:46:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEBD4606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Qx+PymSm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798764417;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=+QYwYt8itenvJQDmxEMcQmsiHe0A7cjQnNZy2Np9joU=;
	b=Qx+PymSmBomHZvif+kPlz2udIJKp74JLLOvgSCYbJPrSUh3WXL0vU/cYiYtzBwHgrxDuID
	4rB6RtAyUP5pJkB50dsDS++UifU9ZZAS6k1EIkRVJeiEwvlvqw13bHDiZS7A1lfqpcFcN+
	pOJjdSRIHZJyZdUVEyjq8he4RZnH5ho=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-171-c3uHx9zLNEK15oPhO9Xo3A-1; Fri,
 1 Jan 2027 00:46:52 +0000
X-MC-Unique: c3uHx9zLNEK15oPhO9Xo3A-1
X-Mimecast-MFC-AGG-ID: c3uHx9zLNEK15oPhO9Xo3A_1798764411
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 145B019560BC;
	Fri,  1 Jan 2027 00:46:51 +0000 (UTC)
Received: from dhowells-thinkpadp1gen8.rmtgb.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 59EFD195608B;
	Fri,  1 Jan 2027 00:46:48 +0000 (UTC)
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
Subject: [PATCH net 4/7] rxrpc: Fix missing backoff for delay ACKs
Date: Fri,  1 Jan 2027 00:46:14 +0000
Message-ID: <20270101004623.2197878-5-dhowells@redhat.com>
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
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12

Fix rxrpc_propose_delay_ACK() to actually add in tx_backoff.  Currently,
the value is calculated but then ignored.

Found during review by Claude-opus-5-5.

Fixes: 153f90a066dd ("rxrpc: Use ktimes for call timeout tracking and set the timer lazily")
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
 net/rxrpc/call_event.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/rxrpc/call_event.c b/net/rxrpc/call_event.c
index 4def732352e9..599bdcedd30a 100644
--- a/net/rxrpc/call_event.c
+++ b/net/rxrpc/call_event.c
@@ -48,7 +48,7 @@ void rxrpc_propose_delay_ACK(struct rxrpc_call *call, rxrpc_serial_t serial,
 		delay = ns_to_ktime((u64)call->srtt_us * (NSEC_PER_USEC / 8));
 	else
 		delay = ms_to_ktime(READ_ONCE(rxrpc_soft_ack_delay));
-	ktime_add_ms(delay, call->tx_backoff);
+	delay = ktime_add_ms(delay, call->tx_backoff);
 
 	call->delay_ack_at = ktime_add(now, delay);
 	trace_rxrpc_timer_set(call, delay, rxrpc_timer_trace_delayed_ack);

