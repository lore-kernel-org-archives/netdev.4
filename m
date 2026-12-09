Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796843878;
	b=dLya3szfDgZg/+ThNq0J4Ua8VCCKdMpHameJUDDLuNTSwO9hCy3m5IAlN5pFzD0quiNl
	 yY9SyBFfoSwc86zetHdXoI7cBgzXqaH8n+gTKmDXLxDPkSpOCo5rQ68Ve3i4FPlcQpqFp
	 AemHEgGxnkx0EtgIzDEERVwJSUDRzZxK9xk2WiiDtE7yExK2An+YezciCYnnIbC0XS0p9
	 PtFZTiT4ESweiDTnVPBORzyypE30Lhd33LqAqsEJMQoC5wel8eljK7bMLeNsKoQ9n7d7+
	 i4VFj+E129L5Jg/OOK983XZC64Dh8dJvCojCJGvX9VwaDGf8b+j8svi4+zqeXLAUWkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796843878;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GxGZMa9riZht4SBL7kNJnWAtTxhuD4/eYsRPvTT54wg=;
	b=MUKyGTTJ02f1JmH3Qf8pAj7HsvDQtDuvjKfJAOZtGYJtQcB8mMSEICIV1dxKVALMLnzv
	 Pn7mXY2otQPtdvqyP4ihQzSWY9aCyo4MCnmpu/G5HvTn1HfoSJ01vrVmkXMxOKsfz0O2g
	 +1Uh+zKBKy5exrG2aZNg8zxq0CQvcSH+HVAknXIfK1Tg92hAia3ND07IYI1NwtExEqePl
	 ZEPJfTJFUGOsJcJAnzWN2/KJOZGwovClBKGGvAIyrj3+PZFqT62JnRbTTK4v/2hFYCau6
	 3ms4mopJWuhmhdfLzbfCdg3oE58IR7w/4ma7/am80+3Pf73xZaeDEjB9nYfzIs4SjzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cellusys.com;
	spf=pass smtp.mailfrom=cellusys.com;
	dkim=pass header.d=cellusys.com header.i=@cellusys.com header.a=rsa-sha256 header.s=google header.b=FfhxPaRJ;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4103E606A31A
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 19:17:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4103E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cellusys.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cellusys.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cellusys.com header.i=@cellusys.com header.a=rsa-sha256 header.s=google header.b=FfhxPaRJ
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so1670195e9.1
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 11:17:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cellusys.com; s=google; t=1796843876; x=1797448676; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GxGZMa9riZht4SBL7kNJnWAtTxhuD4/eYsRPvTT54wg=;
        b=FfhxPaRJ7FZTh0fM3kum9/EJLxJSxSwsfQllcEmg4fjOXRk/B3yYdAzgwzKPKAqWPJ
         xDOk8HY42k/fGmcUlOq2W+SV2+JRQFyFvpeAHCbeHbtxc7rHUKLZvMN6LZQp74hzXyvx
         9wSS+6Q/d+R0zI1Gv4JTEo9Qk5lGoBwMMnsHL5A1TVsw44gUEVxEIapOhTc6Bbx556ZF
         T3DWU+4XD/Xnw1N3QP2BDmubPB1hrbCWwzN6zXaeal/3tc+LoFqaWRSbTNicIOjy6VNV
         AgH5C0AinXmcFovb+mXxMbD/z90XOa7VowJ6G9T8awR9RKriUvDqrxCdO1lUU4f37zrK
         MFWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796843876; x=1797448676;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GxGZMa9riZht4SBL7kNJnWAtTxhuD4/eYsRPvTT54wg=;
        b=KIQ37D+pYdI5rmXyEqSeVD7hHripTiM1/JP4F2fy2iocqL1Vbf4k4N7pIroTU5EfgN
         /IiNcIFm+EVmR94BagLVMtTZyVBgXyU70/WYBSN/H/PVPxdLW5MahInWhJkGgSX8KRlA
         k80Ya9oCDYheUBbQ1Yjg9XNVTg89mIqpXNHBWwjvgJ5cHYECFVAA5rPUdd8FlvNvwzy6
         1DfHiTWZ1kEqpkU+HokZHn84iB0yujN5TImyXBxnuTVN6RiXcpnKRiM/PTrPgBymBX1J
         iQNqtK+JWnO1Wy/ZY+r2QMxMqo3gOY04GqIIknRBr7OTNB5uabPMxw8E5mSUFlTCk5o5
         33Hg==
X-Forwarded-Encrypted: i=1; AL+hErH4/epZsOB3nYm2BJr0+vk9isZ5Z6Inh8CVixTaS6FidC1Xui0iCi2FPof7Cju6jTyV6lC6+2c=@vger.kernel.org
X-Gm-Message-State: APuU4Z/2ithJ+VjBtD+BeCTo/afNCcPEcO2WfnZSJ+eqSncFduksWw9j
	wz1X50tsvrY8ybfBNgDbguZBt6uvPL9NU8WkohajGy8047dUcLYsS/QieSW0HhnFAMPzmKZ0NzR
	0PVe7tic7Qg==
X-Gm-Gg: AZFdTZcMo6ctMguZfeTG/0qBTtC1MitEfzrR39odnkQv1YCaUUzASXqxRCPtv60LxbR
	scwuJlkKrgbbSzI5IHtCXmWiEJMzMCNNdIykQcNlc7m2dWjh+v8jc8InIDpAX7MGU5Dj8rIyApZ
	ii5ytdgsU6HEHwCT6Q0RW9BWXtsbcI6q8+p7RpQdcnT1TTO5op1rk/oBLZNi9aj9rs4Ded/Ftge
	8MAdxbdvW/s86Q4YRr4HLPX35ASegMuFnltrJayEDA4s8R1r0VAzRZZLU+NkzPE+Gd/PySvzkSZ
	QwkxGf6pHHWxCyGfIhpjqEKr6cJtkPVrBy1Et2YTWwTlMIw1JHUB1aezVj0p8IN+Vfho0P3ZcQs
	4c5UtDwVVhKnQBtf3F9KU4Mm9bgpGMo+9LJEw/AwFLCWWiClxalHNQDFE6qrop0POpB2YTrjMyI
	l/rQazys1n6CLpvQtO2z3wjX70Ee3y44F9NnWE77Uwy9RXVDwcEXjLQ9uifr31JLKEjnJji+Tf8
	+b1JHq3Kn6SBlW9CNBf9Q5pEvg/SEOnz/IkD2t7tsP+wwmgoTe22jBcFVopAPKup1Rd9hBa/yj0
	f+NsBqLej5DQ7pYffp8nsiVZVF1fQJupgqLf05vWqgtJMzlk/4VCtMIgcFtqZOzeDUjNxqQH1AP
	vOn//srCl+s30BEi3RcE=
X-Received: by 2002:a05:600c:46d4:b0:4a2:526b:d40f with SMTP id 5b1f17b1804b1-4bc19d0b4fdmr9691325e9.0.1796843875689;
        Wed, 09 Dec 2026 11:17:55 -0800 (PST)
Received: from dscRocky-build.localdomain (ip-83-147-170-154.wfd.metro.digiweb.ie. [83.147.170.154])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc19ff5277sm7679415e9.15.2026.12.09.11.17.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:17:55 -0800 (PST)
From: Warren Briggs <wbriggs@cellusys.com>
To: Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>,
	Xin Long <lucien.xin@gmail.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>
Cc: linux-sctp@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Warren Briggs <wbriggs@cellusys.com>
Subject: [PATCH net v5 1/2] sctp: carry peer capabilities across an INIT collision
Date: Wed,  9 Dec 2026 14:17:06 -0500
Message-ID: <20261209191707.3301-2-wbriggs@cellusys.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261209191707.3301-1-wbriggs@cellusys.com>
References: <20261209191707.3301-1-wbriggs@cellusys.com>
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

sctp_assoc_update() folds a temporary association into the existing
one. It is called through sctp_sf_do_assoc_update() from
sctp_sf_do_dupcook_b() when an INIT collision is resolved, and from
sctp_sf_do_dupcook_a() when the peer restarts. Besides the transport
list, the AUTH parameters, the stream state of an association not yet
established and, on a restart, our own TSN state, it copies only
asoc->c, peer.rwnd, peer.sack_needed, peer.auth_capable and peer.i.

The remaining peer capability bits therefore keep whatever the
surviving association held before, rather than what the peer
advertised in the INIT being processed. In the collision case, with
the surviving association still in COOKIE-WAIT, that is the value it
was created with.

Forward TSN is the visible case. The INIT-ACK is built from the
temporary association, so it advertises Forward-TSN-Supported; once the
collision is resolved the surviving association holds
peer.prsctp_capable == 0, and the first FORWARD TSN chunk the peer sends
is answered with ERROR "Unrecognized chunk type". ecn_capable,
asconf_capable and reconf_capable are lost in the same way.

ASCONF and RE-CONFIG also depend on two inbound sequence counters,
peer.addip_serial and strreset_inseq, which sctp_process_init() derives
from the peer's Initial TSN (initial_tsn - 1 and initial_tsn) on the
temporary association only. Without them the surviving association
would have the capability but discard the peer's ASCONF and refuse its
RE-CONFIG requests as out of sequence, so they are re-derived from the
copied peer.i.

On a peer restart the surviving association is already established,
and its own outbound counters, addip_serial and strreset_outseq, have
moved on with each ASCONF and RE-CONFIG request it has sent. The
restarted peer expects them to start again from our Initial TSN, which
the restart keeps: sctp_tietags_populate() retains it, and
sctp_unpack_cookie() bases both counters of the new association on it.
They are therefore taken from the new association in the ESTABLISHED
branch, next to next_tsn. Without that the restarted peer discards our
ASCONF and answers our RE-CONFIG request with bad sequence number.

The two address flags fail the other way round. sctp_process_param()
clears ipv4_address and ipv6_address and sets them from the peer's
Supported Address Types, but only on the temporary association. The
surviving association keeps the permissive defaults from
sctp_association_init(), so it can believe a peer supports an address
family that peer never advertised.

peer.adaptation_ind is recorded on the temporary association in the
same way, so the SCTP_ADAPTATION_INDICATION notification raised after
the merge reads a stale value, or none.

intl_capable is lost too but is deliberately not carried here. It
selects asoc->stream.si and affects the fragmentation point, and the
outqueue may already hold data when the merge runs, so changing it
safely needs more than a copy. It will be addressed in a separate
patch.

peer.auth_capable is already carried, added by commit 1be9a950c646
("net: sctp: inherit auth_capable on INIT collisions") for the same
reason. This extends that to the rest of the block.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Suggested-by: Xin Long <lucien.xin@gmail.com>
Signed-off-by: Warren Briggs <wbriggs@cellusys.com>
---
Changes since v4:
 - on a peer restart, take addip_serial and strreset_outseq from the
   new association in the ESTABLISHED branch, as found in review of
   v4.
 - the commit message covers both callers, the INIT collision
   (sctp_sf_do_dupcook_b) and the peer restart (sctp_sf_do_dupcook_a).
 - rebased on current net.
 - a stream reconf request left pending across a peer restart, found
   while testing this version, is fixed separately in patch 2.

Changes since v3:
 - re-derive peer.addip_serial and strreset_inseq from the peer's
   Initial TSN, so inbound ASCONF and RE-CONFIG are accepted.
 - dropped intl_capable, to be handled in a separate patch.
 - carry peer.adaptation_ind.

Changes since v2:
 - dropped asoc->peer.hostname_address. The field no longer exists,
   removed by commit bd4b28189469 ("sctp: delete the obsolete code for
   the host name address param").
 - wrapped the commit message at 75 columns.
 - added the Fixes tag.
 - retargeted at net, subject prefix corrected.

Changes since v1:
 - added ecn_capable, asconf_capable, reconf_capable and intl_capable,
   the missing fields identified in review of v1.
 - also added ipv4_address and ipv6_address, which are set from the
   peer's Supported Address Types on the temporary association and are
   lost at the merge in the same way.

 net/sctp/associola.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/net/sctp/associola.c b/net/sctp/associola.c
index 4521be3bd85a..9a78fd8ec80c 100644
--- a/net/sctp/associola.c
+++ b/net/sctp/associola.c
@@ -1107,8 +1107,19 @@ int sctp_assoc_update(struct sctp_association *asoc,
 	asoc->peer.rwnd = new->peer.rwnd;
 	asoc->peer.sack_needed = new->peer.sack_needed;
 	asoc->peer.auth_capable = new->peer.auth_capable;
+	asoc->peer.prsctp_capable = new->peer.prsctp_capable;
+	asoc->peer.ecn_capable = new->peer.ecn_capable;
+	asoc->peer.asconf_capable = new->peer.asconf_capable;
+	asoc->peer.reconf_capable = new->peer.reconf_capable;
+	asoc->peer.ipv4_address = new->peer.ipv4_address;
+	asoc->peer.ipv6_address = new->peer.ipv6_address;
+	asoc->peer.adaptation_ind = new->peer.adaptation_ind;
 	asoc->peer.i = new->peer.i;
 
+	/* Re-derive sequence counters from the peer's Initial TSN */
+	asoc->peer.addip_serial = asoc->peer.i.initial_tsn - 1;
+	asoc->strreset_inseq = asoc->peer.i.initial_tsn;
+
 	if (!sctp_tsnmap_init(&asoc->peer.tsn_map, SCTP_TSN_MAP_INITIAL,
 			      asoc->peer.i.initial_tsn, GFP_ATOMIC))
 		return -ENOMEM;
@@ -1134,6 +1145,8 @@ int sctp_assoc_update(struct sctp_association *asoc,
 		asoc->next_tsn = new->next_tsn;
 		asoc->ctsn_ack_point = new->ctsn_ack_point;
 		asoc->adv_peer_ack_point = new->adv_peer_ack_point;
+		asoc->addip_serial = new->addip_serial;
+		asoc->strreset_outseq = new->strreset_outseq;
 
 		/* Reinitialize SSN for both local streams
 		 * and peer's streams.
-- 
2.43.7

