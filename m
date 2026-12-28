Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=136.175.108.207
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798495978;
	b=dwL1ICwnOr1xArKZgoe5GpZF8WJWJ/bR89PHZbDYvZJ0d39trwfEDcNWeAb9al5mqmcr
	 BzCLWZ7ChiMWEFEl1JXwB6uGyPLGalO0CnU9H8KWhu8RW++FNHt4HNyUo5xh9aH0OzQWT
	 x/s4PHjnsKbEV3MdtEg9jEHbaBR52pEjEjPSpYR2FrNyRKpdJa2N2rW2L+UZ1036k1aO4
	 s3ollR/kOh51v4e25F9UateLnq016junSzbfRyJuV/kROf1DDyUYhilTIF9vOoBADH32S
	 ygZJsHj76ZdgpQPtBRjcnMyv4gO33a+mScOzaNwfy8lrRjZOppgdL5sawhCPNZauGzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798495978;
	h=DMARC-Filter:Received:X-Zone-Loop:X-Originating-IP:Received:
	 DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Authenticated-Id;
	bh=79lz7hUMt7gIE9lT04SJLCd/vKj1vgbFi4GBK0dWXQU=;
	b=n2877un5nkVcCMfaqCfr+w75pIaYRKEdADjpbtRLr92uy6CgpkX7ntBcDyZNWFsEpYiN
	 k7cMGqUvPcr+pR28SgS1P8xdEpIPhm7KbmzhQIg41VPBpCtZQu90qgoveln8lbDG6dSPM
	 HA/Xv3x1dcsGNsSmJVR5Fl+fH1onUVKAnfkQyLc2MQhFceX9hWGRNhDJUK6h6tgJVZshd
	 j8tjSVkVOJiM0j/mvCU8NowB7oYHTbkmFdZpswEhUZ6ywSg3/UnA1sfdm8I9VkzcCz8mu
	 gG+jHD/TypstTSeb6QF53qZo3+M28KIbLH3P3hyOBdvQNr2eNREP/UrYHJILsoAvkxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=devling.xyz;
	spf=pass smtp.mailfrom=devling.xyz;
	dkim=pass header.d=devling.xyz header.i=@devling.xyz header.a=rsa-sha256 header.s=x header.b="CRut0P/Z";
	arc=none smtp.remote-ip=136.175.108.207
Received: from mail-108-mta207.mxroute.com (mail-108-mta207.mxroute.com [136.175.108.207])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AACDF606A335
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 22:12:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AACDF606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=devling.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=devling.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=devling.xyz header.i=@devling.xyz header.a=rsa-sha256 header.s=x header.b=CRut0P/Z
Received: from filter006.mxroute.com ([136.175.111.3] filter006.mxroute.com)
 (Authenticated sender: mN4UYu2MZsgR)
 by mail-108-mta207.mxroute.com (ZoneMTA) with ESMTPSA id 1a2beb695d4000b42b.00b
 for <netdev@vger.kernel.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Mon, 28 Dec 2026 22:12:46 +0000
X-Zone-Loop: 336c24557dbea2b217069b7477b300f1f78506c2fd75
Received: by filter007.mxroute.com (Postfix) id 4jyrDt046RzWZpV;
	Mon, 28 Dec 2026 22:12:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=devling.xyz
	; s=x; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Date:
	Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID; bh=79lz7hUMt7gIE9lT04SJLCd/vKj1vgbFi4GBK0dWXQU=; b=CRut0P
	/Z8UCPoQ21VIOhXQIO3g542ZaIzVHXgCd7hrxT9yq3hcW8yjVsO49hPLfeoJ+HbWgaKlbWX0hEkq9
	S3HHayPKT5lJ2OfHVsw6QcEJGuewDPWJJkJOUut5szcraIRz5gpoIsfPIPI6VgVpFJNR7B6dAGVqn
	z5+sVnL5SLgevwSZ/DuCf+2RIchuPhhvMXOzDo5bpkZKdLdW72gKMubEGemqsf7LKmI6A/jN8G17l
	Kbp1QFePiDb5eVLWXoV526UHm93/MUCJdgoBUvUKDqVmDnncey8NK4DfC8TpoevLih/+dK7mb5IiJ
	N2MLoK7BcgKmw30HL8D3Fi8nkLLg==;
Received: from submission.mxroute.com
	by sunfire.mxrouting.net with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.2)
	(envelope-from <valentin@devling.xyz>)
	id 1xiIxO-00000004zSM-2CYS;
	Mon, 28 Dec 2026 23:12:42 +0100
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
Subject: [PATCH net 3/3] sctp: end partial delivery when the association shuts down
Date: Mon, 28 Dec 2026 23:12:04 +0100
Message-ID: <20261228221204.3204097-4-valentin@devling.xyz>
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

If an association shuts down during partial delivery, the rest of the
message never comes, but sp->pd_mode stays set. At the default
SCTP_FRAGMENT_INTERLEAVE level, a one-to-many socket then delivers
nothing more, for any association, until it is closed.

Any peer that can set up an association can cause this, a Linux sender
even by accident: it leaves a message unfinished when its lifetime
expires halfway.

Free what is left in the queues, as the deletion does, and end the
partial delivery. The reader gets SCTP_PARTIAL_DELIVERY_ABORTED, if it
subscribed to that event.

Austin Schuh's patch "sctp: end partial delivery when the association
restarts" fixes the same after a restart.

Without the previous patch, more closed sockets would get the event.

This patch was written and tested with the help of an AI coding
assistant; I reviewed it.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Valentin D'Emmanuele <valentin@devling.xyz>
---
 net/sctp/sm_sideeffect.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/net/sctp/sm_sideeffect.c b/net/sctp/sm_sideeffect.c
index d2e63d9fda..ca1793ada8 100644
--- a/net/sctp/sm_sideeffect.c
+++ b/net/sctp/sm_sideeffect.c
@@ -919,6 +919,10 @@ static void sctp_cmd_delete_tcb(struct sctp_cmd_seq *cmds,
 {
 	struct sock *sk = asoc->base.sk;
 
+	sctp_ulpq_flush(&asoc->ulpq);
+	/* That frees the rest of a message in partial delivery.  End it. */
+	asoc->stream.si->abort_pd(&asoc->ulpq, GFP_ATOMIC);
+
 	/* If it is a non-temporary association belonging to a TCP-style
 	 * listening socket that is not closed, do not free it so that accept()
 	 * can pick it up later.
-- 
2.53.0

