Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798326888;
	b=AouyCvzCvjm/s1bfrGJwQCbkJ4GVrhS2FPymW0SHNg+v4Yg5yDFd9j7kdV0P048GUivM
	 SnTRTcd5KSYoyaQ7tidJu2vqXMFP4ywT2R+F3703gyZO5S7weYbAz3wZS0HpPjtkSENOD
	 9wDxl+FDAgJCQjWsvZrhQiVkY31fSbXxd2dSbmOEfo+Z8QGP9RgWxdgAz9weI2SN8cWWY
	 QKHbElhoYbt6ytnbDG3ia8+tf/5ivyD/N6qR5fEL1uZn1YCDhhTUIMf5sdOJNiNwZhPiZ
	 PK/iyrFIyRH8SOZmZ4VgTrkHqy7EripT53g0cJBtFdZrEMMXUD93Z/REEeIzHQZxfuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798326888;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ESfew9tsPb7WL8V2y1N62OWkIbzIjMjpcWq8Fhj6Xss=;
	b=tTrzfvgdNouKOnlG7fqqgyrwOphWSu7ILrE+fROAnwR9x7XxYDtMsTJoN20S9SrtaCto
	 ILXSOfarslwlU7uPCdtyEcWlvBGJDnrROoMYc6wIUlCh9AC/DpfjHicepTB3/tnV7xBO6
	 HxDZJqGtVjxJ1f2FuGNITnyhbPvv2OfkI1zlMKl+3j0XGeQDUn3cQpX9tnYXv2wqblQUp
	 JvHqKzrDo4GfkBkUQ80x5rr/H02QY0Umfcbvqvbe7KOEHDL4fKwApt0+Xqgk7AWjOif+1
	 5RlMkw0+RIHcuoaFkCx/IyRmsRLMS1MnnaAg0QdaY/R0azHzDnvV6FpoK1JHs8yowGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UWMJDLlh;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD417606A324
	for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 23:14:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD417606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UWMJDLlh
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38adbe81e8dso5289982eec.1
        for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 15:14:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798326887; x=1798931687; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ESfew9tsPb7WL8V2y1N62OWkIbzIjMjpcWq8Fhj6Xss=;
        b=UWMJDLlhLnuiAY2LG7N1GWbwQBAowU9tHM7mOytkVggzEGK40ANdWoZcwza/Byu+Wc
         mtq0NSFH92KOgwJJgXfh8hZgjOeDy6cIYvqYolWeyGGcDUsYHK/lL48ttd+EX9Qkvre0
         Gzr65+eUAdlhnO55lEaWWGSSxgBIcGIS0etDRktlD3jJhF5FQnR+kFjy+Hfo+t5VqLtZ
         a0MpCRZPPJZYVzmI/58rqsZcPzFMHNPRRSAab6/EJxbNhZwOR7rg1cqVt7GfPn0W9bXf
         mh0bhMw+5rvef8fRy6MjyBxd7rugi8G4DJfwKZAeliyZ3uEB2BIQV8AYhkpUXOPW3wls
         hc+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798326887; x=1798931687;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ESfew9tsPb7WL8V2y1N62OWkIbzIjMjpcWq8Fhj6Xss=;
        b=sj9NmXuApFtf/Af4GTAyLrC0pH8QZF/kd7THRlph8ZR7fmt0Dy5cDS7U19qmPn2GVT
         Ta2tAYxZAhW+G0ahKzy91Nu+yMd1O+MTk5exG1UZADIljWTqbnga9wYcw6qNYRBi3b2q
         XfgsCSXCbR60IW/ctvVvJ9x7sPYAS1GOnQemCd4FKVeJIuhUdRnd0jTquM4N0ogS9coW
         WeNurX/lZvc0rdnlsHVMvh5rHs3EXqcuUS03GsXUKyZHzGriW+u9JiFCqP4jcoIEgcPt
         cryVV/IB4veREhuzzsy+NtS6mDJpZOSHQUqiXUETGjZJCAB2Xn+5S1j1YScMfhBBPxIK
         EtGg==
X-Forwarded-Encrypted: i=1; AL+hErEi5IhWLvHqcOqnd5k0USex3wBn4koFAuO7fSmIrOAGBlCszVdPDhNX9RhXj0YAbkrzkInHQLE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHalen8OJ5UN1j+V9kpDt5Atk5xnDrKrInlYxAsk07fu0v3enMC
	yJT15Ir7qWCA/SkyVOcJxYGZ4X2grRBR0rhtsNNeQ0ja6HvTeJcV/+1A
X-Gm-Gg: AZFdTZciRf4MqX19cm2Lue14TI19G8ZcBF7bb11V5WhBa2M2B91nJAKt5HxwKDGri+D
	wLb/wZee50wNligpE804Qvv5feXEuhuE5ZrQjeijQ4dPqCsafizcdOPZ59EY8yHLolbSY475WVm
	Hm7eAgLvqZXCzWMh7CKOaPpIKcIuE9qUQg0elxazGjbkP+7cXphtFGTaLTNDaxGXHOZjYHFssCf
	btfP9yIw1pGBZeMJDd4f4xHReeAr/P3FDXq4bktQpycnaQdFRMw3OB24YGDP+rCIi7LQMC7UH7X
	wLXbMK1DgUXJnHTDCGAEgbEZCTpVDr0Mf+HkloWibXpMA20gZmNbaK1TkGulTVBrU8RUdKTVa/p
	0fMYISnTA7xzz2XMrA5xSSMomu9PDhCUpw4hC8sP2TtpOalw+MTX1TPE8+wOIFz1cG3HMlOf0xr
	5xKjWRtjeS7gq/D48QmcoL7tuxyJlcCAMMVYx589911cXAtfkncrmYdVoCOjKkV/y0o9S0NJbMh
	ldPuhhUDmNTK7iglYJA/X6z7p+/hPJWcze5cSc+Ycfmqryh9k6Aow0W0q0cURdcWtnF/RwCs3Q7
	f9MBJb74YOGfz4kyZBoTPr/8/VZqXAc4JJKWuvpnVLb1K5AtseI6Y03clQ4DCvaGSI1P5gH5zjA
	mnki7lEcHajLaGoL9CRx48LFUN27DmZfmp/IBXviudH4h+x5g7CZ46z8Orj5Mjf3RyBVLuNtQLs
	VIS+W8iJhcLhNR51nw+SDUVkg=
X-Received: by 2002:a05:7300:434b:b0:386:b494:864e with SMTP id 5a478bee46e88-38b277e6304mr22199188eec.15.1798326886765;
        Sat, 26 Dec 2026 15:14:46 -0800 (PST)
Received: from server1868-4.tail96fc24.ts.net ([199.188.91.198])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3ca39f9asm10252859eec.19.2026.12.26.15.14.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 15:14:46 -0800 (PST)
From: Austin Schuh <austin.linux@gmail.com>
To: Xin Long <lucien.xin@gmail.com>,
	Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>
Cc: linux-sctp@vger.kernel.org,
	netdev@vger.kernel.org,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Minghui Zhang <zhangminghui01@kylinos.cn>,
	Austin Schuh <austin.linux@gmail.com>
Subject: [PATCH net v3 06/10] sctp: end partial delivery when the association restarts
Date: Sat, 26 Dec 2026 15:14:33 -0800
Message-ID: <20261226231437.304988-7-austin.linux@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261226231437.304988-1-austin.linux@gmail.com>
References: <20261226231437.304988-1-austin.linux@gmail.com>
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

If the peer restarts the association while a message is in partial
delivery, the kernel stops delivering data to the application, unless
I-DATA is in use.  The association stays up and the kernel keeps
acknowledging new data, but recvmsg() never returns it.

In partial delivery, the kernel gives the application the first part of
a message before the rest has arrived.  Without I-DATA, it holds back
everything else the association receives until that message ends.  A
restart frees the rest of the message, but sctp_assoc_update() leaves
partial delivery on.  The message can then never end, so:
 - Whole messages and notifications, including the one for the restart,
   stay in the partial delivery lobby.  Fragmented messages stay in the
   reassembly queue.
 - With fragment interleave off, the default, messages from every other
   association on the socket are held in the lobby too.
 - The held data uses up the receive window, so in the end the peer
   can't send either.
 - Only a FORWARD TSN ends it, and a peer only sends one if it uses
   PR-SCTP and abandons a message.

With I-DATA, the kernel still delivers new messages.  But it never tells
the application that the rest of the partly delivered message won't
come.

Fix it by ending partial delivery when the restart flushes the queues.
The abort_pd operation does that, and sends the application
SCTP_PARTIAL_DELIVERY_ABORTED.  For I-DATA the event names the message,
so call it before sctp_stream_clear() resets the streams.

Sashiko's review of v2 of this series led to this.  It noticed that
"sctp: only abort the partial delivery a FORWARD TSN skips", later in
this series, stops a FORWARD TSN from ending this state.

The restart_ends_pd and restart_ends_pd_idata cases of sctp_inject.sh,
added later in this series, reproduce this on net/main.  Without this
patch, the kernel delivers nothing after the restart in restart_ends_pd,
and doesn't send SCTP_PARTIAL_DELIVERY_ABORTED in either case.  With it,
both pass.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Austin Schuh <austin.linux@gmail.com>
---
 net/sctp/associola.c | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/net/sctp/associola.c b/net/sctp/associola.c
index c5d520c8d799..0c9e0740bdbc 100644
--- a/net/sctp/associola.c
+++ b/net/sctp/associola.c
@@ -1135,17 +1135,22 @@ int sctp_assoc_update(struct sctp_association *asoc,
 		asoc->ctsn_ack_point = new->ctsn_ack_point;
 		asoc->adv_peer_ack_point = new->adv_peer_ack_point;
 
-		/* Reinitialize SSN for both local streams
-		 * and peer's streams.
-		 */
-		sctp_stream_clear(&asoc->stream);
-
 		/* Flush the ULP reassembly and ordered queue.
 		 * Any data there will now be stale and will
 		 * cause problems.
 		 */
 		sctp_ulpq_flush(&asoc->ulpq);
 
+		/* That frees the rest of a message in partial delivery.
+		 * End it, before the streams forget which message it was.
+		 */
+		asoc->stream.si->abort_pd(&asoc->ulpq, GFP_ATOMIC);
+
+		/* Reinitialize SSN for both local streams
+		 * and peer's streams.
+		 */
+		sctp_stream_clear(&asoc->stream);
+
 		/* reset the overall association error count so
 		 * that the restarted association doesn't get torn
 		 * down on the next retransmission timer.
-- 
2.47.3

