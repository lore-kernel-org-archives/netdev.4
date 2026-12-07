Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796673339;
	b=0CoV9vutV2TmriuNvjB9WS0spuR6ekrlxGr95T5qgQzNYt3YevxnqdZmmgIGYi+A7EpI
	 VFTcp6YjzVPgty4IX5gOI4UmswT65xuqVMXw74dp5ALaolS+ANcUv6wf4HmeFZjc85mHr
	 7GYGOmt0JoR0AyzbbSBc66YAVz4v50QdRcX1WrBQbB/uYgdtVM9sJ20b+WO6FUTMwjOar
	 vpjjCc3yU5PHAlkhDI7HjM/TtVM2ovqHEK7BLr75bvG0GDzy5mPnrdYTOoUkLUboZ6pnF
	 C15uP2BAMWrDURrctsYpd900uyWZzkhCleBtZzv2qzK4HavpGczKyXhiU9WydAjL4zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796673339;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ACI1C9uo0awjUxCLAoHHljnnaw2T2AvFvd1OwARIcHg=;
	b=3Pn2eYuEHKAGI2k+GR4qjtcbrgiRhLx2uFKoa+TPOiCQb2a1Zof8Ax/7oReUEan77lYd
	 81stT5vH/cZErjBzlzhNrw0OBWOD+5U/btoox706G7UvLvJFYT4O6owC9bKt+ao1nQmQC
	 aH+TtTIAKZhfSW6H+cvXv9vcT1+vfkIhXSfjhcPnOaum8FMqpUMbrBnCEFmy907XrrRO1
	 aH/k6QwxLyVTQOKKYPFC3r9LtAqgCEeWPletxOQch5qzLkKh3xLRiwb0IMa4bf5opuPK7
	 k0p+ngn7PgjUS7BEun7pmFG7/HYXgJhmn0PxZIj2bJz0cLXKK8ezkMWvNd/VtABeREw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ikotaslabs.com;
	spf=pass smtp.mailfrom=ikotaslabs.com;
	dkim=pass header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=N1YNMbiP;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BA42606A31C
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 19:55:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BA42606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=N1YNMbiP
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-386d1859e1cso180389eec.0
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 11:55:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ikotaslabs.com; s=google; t=1796673338; x=1797278138; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ACI1C9uo0awjUxCLAoHHljnnaw2T2AvFvd1OwARIcHg=;
        b=N1YNMbiP90s1iN1bLIm2sm3Bfnfm0gHSE7ojdBx/kslQb5Usdx8z7oE2hJKa0Y8ZM4
         HOhg/uMerixpEq/I0oPT8W3Yhg4QWDtS4W5+Wm6dy8//fnG9OnbbfKELhq1BjPAwTgBX
         NhLbSxXFFX87mNvivJISwu1W2DMXlTqm0IUM3vuBLw3jTdM2ruQ3ywxREHJe0LeH3w0c
         yflMU/ZX3mc4ZV3ecGOZX3dfEJmm+9pJQ8h90DOednESFQu/+BBw50X61wBferQZy64i
         XAqKYpZGZs7aNSDh9PzcaWZiWi359RAFk6+FJix7A1VSxVl8APRECV00ZDB4azKO+zlT
         VNfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796673338; x=1797278138;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ACI1C9uo0awjUxCLAoHHljnnaw2T2AvFvd1OwARIcHg=;
        b=AwaIi1iKZ0k5LnrPQvi5YRH46DZ3NedfvoFpLGw0htP9zO/dw9YlSbWJi5Dhx+UH22
         ldaZCmLmwauX1zMNvxV7A7nWwyAL8HY3TqBTSFcvHV/hh1dEl+PBSshR7NlIh1W8T7wd
         DrzlhdDhCjQ28IVCtw5oqIFirT5E2cd4EEwnidHK31Ut8ZbFsreu9cskRUItr83VHcXv
         uB3clEJXpATI5tUPK9LKj3Jv/KlMONxbMfD5N6vejX4v+OEcfjLUFiKMXnOKFT95+R/y
         PgOW2DTs4NF6S3l/P6RK0jIa1NXcVQirsVrsTIlOru+w45APaZGWHLyyaM6IGlSLbAVH
         +F/g==
X-Forwarded-Encrypted: i=1; AL+hErFnAzBjKRZnBUX/nP5j72yGYBpZiMGMIK5Jk9HbeHc8xVWFCt6z/yzaHEAwQwId0zNuedhL7hU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFpVUv/ctdaBsJWto/Eu0XOJF2KFGCi9QsDGrgsiLoF5q/IF4jB
	7uwFsTP/zLwXm06ShM2t5GEigukmvBQBY9/iNs1WL8IG/nflb75iNO+tkojdMGkaxtv5
X-Gm-Gg: AZFdTZcT0LJtKdv916oSskI5Z5d0EWhGyeUVhBYmcsLVRDRKLI+rNvOgm/Utp7whna9
	NJqeH60Tj2ISBc9iHwWqJf41CTOi+y98GK3UQcxTZTAucS5JLD5Ewb3vgYXOHSR6hlRB3X00LjI
	65BBA9MNR6T0bCIfr256T5RPfTMZBnONueNSYqdTTWBrgOwYNw09IkN9Q5Bg/3dIG638xPcoVfp
	lwnIWRNCbDLav1Fi46noJxw6K6gRoLFhx1J9oqcS2Nncru3c/YGda3VjJNe0hM6VwVJJ6WrF9F/
	uSRHoQ7FYOjrdKcPdhnMxFz/gCcrbAKb5oPsZZAnn4iQaSu5CK6k8KZelxBfSSGhxjOmgBnRfgI
	SxDR5isMJNmRKegk6pQ4mS3zdvaIBGN/DbG0XTRIYy6M9EnkyVec3UFb/uH1mHZkzoRCGsNLe/9
	VJ8c204dEBRlE5ApWwaqPpJ3mxDD3V6gSCPqjGYUya5n1QQgEOdAPryvCzDecsmQaQnQtbKucuv
	+hOyPDz65yNFNAaMpuqrqU0vX08+rhZLrePzvs9ZtKnotmc+o0/kIrlsemP5LnCG1/TX6oDOSC4
	sJg+mNayJ3M5IiS0ZjtQRdddfF/S/uKpi3l245s2DSIjQnc/m2o8WxNYFs3v8asQs83aZxqDkcj
	lr6AU7N9ff0ua+2BtGMvmS/tg1UQFX+aSIk/NmUeqqtVMeoeSywy6uPuuYStyrA==
X-Received: by 2002:a05:7301:618a:b0:386:b4f1:dab0 with SMTP id 5a478bee46e88-389abcc28e2mr536131eec.1.1796673337636;
        Mon, 07 Dec 2026 11:55:37 -0800 (PST)
Received: from gx81.tail3ecf1.ts.net ([240b:11:99c0:1c00:9e6b:ff:fe84:e26e])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521c17a3sm48474699eec.11.2026.12.07.11.55.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 11:55:37 -0800 (PST)
From: Ryosuke Iwahashi <ryosuke@ikotaslabs.com>
To: Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>,
	Xin Long <lucien.xin@gmail.com>
Cc: linux-sctp@vger.kernel.org,
	netdev@vger.kernel.org,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Yudai Fujiwara <yudai@ikotaslabs.com>,
	Satoki Tsuji <satoki@ikotaslabs.com>
Subject: [PATCH net] sctp: only roll back unused implicit associations on send errors
Date: Tue,  8 Dec 2026 04:55:16 +0900
Message-ID: <20261207195516.1108605-1-ryosuke@ikotaslabs.com>
X-Mailer: git-send-email 2.56.0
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

An addressed send can create an association and wait for send buffer
space with the socket lock dropped. Its peer transport is already
visible to other senders. If another sender queues a record before
the creating send fails, rollback tears down an association that can
still have receive events on the socket. With message interleaving, a
peer can also deliver data before the initiating send copies its record.

Track the send calls sharing an uncommitted implicit association under
the socket lock. Pin it across their waits. Once a send queues data, a
receive accepts a data chunk, or the association moves to another
socket, no pending send may roll it back. An interleaved connect wait
returning -ESRCH leaves the handshake to SCTP, even when the waiting
send did not allocate the association. This keeps a completed handshake
usable and leaves timeout handling to the state machine. Otherwise
leave rollback to the last unsuccessful sender and preserve a shutdown
already in progress.

A first-send EFAULT after I-DATA negotiation still removes an unused
association locally, preserving the socket error and any COMM_UP
notification already queued.

Tests on x86-64 with KASAN and lockdep covered overlapping sends,
incoming data, handshake expiry, peeloff and the IPv4 and IPv6 SCTP
VRF selftests.

Codex assisted in finding the race, drafting the fix and testing it.
Claude Opus 5.5 and Fable 5.2 assisted with review.

Fixes: 4f0087812648 ("sctp: apply rhashtable api to send/recv path")
Cc: stable@vger.kernel.org
Signed-off-by: Ryosuke Iwahashi <ryosuke@ikotaslabs.com>
---
 include/net/sctp/structs.h |  5 +++++
 net/sctp/associola.c       |  3 +++
 net/sctp/socket.c          | 44 +++++++++++++++++++++++++++-----------
 net/sctp/ulpevent.c        |  3 +++
 4 files changed, 42 insertions(+), 13 deletions(-)

diff --git a/include/net/sctp/structs.h b/include/net/sctp/structs.h
index b21f23b73..6895c533a 100644
--- a/include/net/sctp/structs.h
+++ b/include/net/sctp/structs.h
@@ -1891,6 +1891,11 @@ struct sctp_association {
 	 */
 	int sndbuf_used;
 
+	/* Senders that may roll back an implicit association, under the
+	 * socket lock. Once cleared, outstanding sends cannot roll it back.
+	 */
+	unsigned int initiating_sends;
+
 	/* This is the amount of memory that this association has allocated
 	 * in the receive path at any given time.
 	 */
diff --git a/net/sctp/associola.c b/net/sctp/associola.c
index 4521be3bd..9a7132a2a 100644
--- a/net/sctp/associola.c
+++ b/net/sctp/associola.c
@@ -1091,6 +1091,9 @@ void sctp_assoc_migrate(struct sctp_association *assoc, struct sock *newsk)
 	assoc->base.sk = newsk;
 	sock_hold(assoc->base.sk);
 
+	/* A send on the old socket can no longer roll back this association. */
+	assoc->initiating_sends = 0;
+
 	/* Add the association to the new endpoint's list of associations.  */
 	sctp_endpoint_add_asoc(newsp->ep, assoc);
 }
diff --git a/net/sctp/socket.c b/net/sctp/socket.c
index e97eb78e2..15cfeda19 100644
--- a/net/sctp/socket.c
+++ b/net/sctp/socket.c
@@ -1842,17 +1842,24 @@ static int sctp_sendmsg_check_stream(struct sctp_association *asoc,
 static int sctp_sendmsg_to_asoc(struct sctp_association *asoc,
 				struct msghdr *msg, size_t msg_len,
 				struct sctp_transport *transport,
-				struct sctp_sndrcvinfo *sinfo)
+				struct sctp_sndrcvinfo *sinfo, bool new_asoc)
 {
 	struct sock *sk = asoc->base.sk;
 	struct sctp_sock *sp = sctp_sk(sk);
 	struct net *net = sock_net(sk);
 	struct sctp_datamsg *datamsg;
+	bool pending = new_asoc || asoc->initiating_sends;
 	bool wait_connect = false;
 	struct sctp_chunk *chunk;
 	long timeo;
 	int err;
 
+	/* A send can drop the socket lock before it queues its first record. */
+	if (pending) {
+		asoc->initiating_sends++;
+		sctp_association_hold(asoc);
+	}
+
 	err = sctp_sendmsg_check_stream(asoc, sinfo);
 	if (err)
 		goto err;
@@ -1925,6 +1932,9 @@ static int sctp_sendmsg_to_asoc(struct sctp_association *asoc,
 		goto err;
 	}
 
+	if (pending)
+		asoc->initiating_sends = 0;
+
 	pr_debug("%s: we sent primitively\n", __func__);
 
 	sctp_datamsg_put(datamsg);
@@ -1937,6 +1947,24 @@ static int sctp_sendmsg_to_asoc(struct sctp_association *asoc,
 	err = msg_len;
 
 err:
+	if (!pending)
+		return err;
+
+	if (asoc->base.sk != sk || asoc->base.dead || !asoc->initiating_sends)
+		goto out_put;
+
+	/* A send returning -ESRCH leaves the association to SCTP. Otherwise
+	 * only the last unsuccessful sender may roll back, unless shutdown
+	 * is already in progress.
+	 */
+	if (err == -ESRCH)
+		asoc->initiating_sends = 0;
+	else if (!--asoc->initiating_sends && err < 0 &&
+		 asoc->state < SCTP_STATE_SHUTDOWN_PENDING)
+		sctp_association_free(asoc);
+
+out_put:
+	sctp_association_put(asoc);
 	return err;
 }
 
@@ -2031,7 +2059,7 @@ static int sctp_sendmsg(struct sock *sk, struct msghdr *msg, size_t msg_len)
 			sctp_sendmsg_update_sinfo(asoc, sinfo, &cmsgs);
 
 			err = sctp_sendmsg_to_asoc(asoc, msg, msg_len,
-						   NULL, sinfo);
+						   NULL, sinfo, false);
 			if (err < 0)
 				goto out_unlock;
 
@@ -2066,11 +2094,6 @@ static int sctp_sendmsg(struct sock *sk, struct msghdr *msg, size_t msg_len)
 
 			asoc = transport->asoc;
 			new = true;
-			/* sctp_sendmsg_to_asoc() may release the socket lock,
-			 * and the new asoc can be peeled off meanwhile.  Hold
-			 * it, and free it on error only if sk still owns it.
-			 */
-			sctp_association_hold(asoc);
 		}
 
 		if (!sctp_style(sk, TCP) && !(sflags & SCTP_ADDR_OVER))
@@ -2091,12 +2114,7 @@ static int sctp_sendmsg(struct sock *sk, struct msghdr *msg, size_t msg_len)
 	sctp_sendmsg_update_sinfo(asoc, sinfo, &cmsgs);
 
 	/* Send msg to the asoc */
-	err = sctp_sendmsg_to_asoc(asoc, msg, msg_len, transport, sinfo);
-	if (new) {
-		if (err < 0 && err != -ESRCH && asoc->base.sk == sk)
-			sctp_association_free(asoc);
-		sctp_association_put(asoc);
-	}
+	err = sctp_sendmsg_to_asoc(asoc, msg, msg_len, transport, sinfo, new);
 
 out_unlock:
 	release_sock(sk);
diff --git a/net/sctp/ulpevent.c b/net/sctp/ulpevent.c
index 8920ca92a..34bfd13d0 100644
--- a/net/sctp/ulpevent.c
+++ b/net/sctp/ulpevent.c
@@ -742,6 +742,9 @@ struct sctp_ulpevent *sctp_ulpevent_make_rcvmsg(struct sctp_association *asoc,
 	sctp_chunk_hold(chunk);
 	event->chunk = chunk;
 
+	/* The receive event can outlive the initiating send. */
+	if (asoc->initiating_sends)
+		asoc->initiating_sends = 0;
 	sctp_ulpevent_receive_data(event, asoc);
 
 	event->stream = ntohs(chunk->subh.data_hdr->stream);

base-commit: 13781efe819fdb9a5f5b786f7711214566dde6f0
