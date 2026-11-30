Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796067959;
	b=l+NTa0l/OTFlJIkCPH12KqawcNlAtpkvZTP2Zq8e9pRE1vWsm7kJG/Q+Fl6BsKAzME4/
	 IajXogQB7uYSBAkyyBnuL4eVQnLl+UvNfvKc3NQ1tqquDTyyTTOu6jSpndIYHg0GhvVdU
	 GgQ7RBH6VBg3SO7KnFA4cQA6XFPzEl48IzxFoPOj4a60/WcnqouUrqutmLxdSo8u4IzL6
	 5O4TdNiG+zdUNCVrygBRevX0xGYqmDls5zRpSiGbfVux19O4xg+ICYAW/yU+HmI6FbbJR
	 c4I05JXAkI3TNdCKBGNpXkGJ6jRdeSH4xAnE7E3T/WvaWZsmiBq649FbEaDYxs4kXzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796067959;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9jhmei3ttSLOMdtjQZoc5BCerL3EA3EyJqveU7gVCUo=;
	b=OBUBhLQ4ngJCkLHQ9bx2AR89OCihDsxBwE1BBtNS0QLIJt0q1bu/LtrHqXPM4PbRr/Km
	 JJe1jV1p8TI8PHDwnCoKKkQsWrsTdLtaC3mLBmUDBIn7XDQxRwN+ftHcHS8FHHJRneAyq
	 fI8X7JX3GcwhlFoteFOA11PDmyEWsQa4cZiU9eWNCMSddhXwWXFsBOM04riOyDEY8o3Yx
	 iQ/k+qS/GB9UqWMw4dNt9u7feSyCrafCNO3HSfLoyIZb3bgZCVC72qUT2XSFg4RWr9IB/
	 khwMW6B/khJ42X3fAlHBicDfh8E5VG11C0EXgbm5feq1lgiL9ucJSx2FjaIj8nhbWHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bp7gqd4a;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD565606A327
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 19:45:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD565606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bp7gqd4a
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38190551625so20568904eec.1
        for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 11:45:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796067958; x=1796672758; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9jhmei3ttSLOMdtjQZoc5BCerL3EA3EyJqveU7gVCUo=;
        b=Bp7gqd4aeldjXXpujLn648rFDvV4cqlTsouZ7gcnvAxJx93PFW7yHzQgwd8uUYddzv
         m6RDVs/SR8alLEEXbRrVHMS/yjUE+2paQGd4SSKdOA10iiTOP6khFypvQsNgf6aku6nP
         1MSEiEtCy77htPZgvA+WMxKZokAdZcYJ23qh2B2LhZeBL7dKE/OWpwNMhOj/I2dbh+bx
         4m8cBz/PKKfBmdz7ZHnvwpMyuCOPVXCTxNgu+Z5fYC51RdFCRmip5atS8gvfdCnsFX5V
         RA7SMzIQsRgtS2WnNbfwG/2mTkUn7RcjVE6wogw6Aw6pI38/ASlzHuVEqCfv+j8qow9K
         Rcog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796067958; x=1796672758;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9jhmei3ttSLOMdtjQZoc5BCerL3EA3EyJqveU7gVCUo=;
        b=HkfIzf9nUC9bB8ehWhWVGjzea0zJo7v8AgJVkTUh0VAmreVYtHszxn8FO6r9MF4TxR
         Ut5IlJoyUf7kGjuPGgSCZId2oedgmZRCO/piPxceLad5gp8G85INVTfK0qWBxyFlSJAB
         +b2qP6dEajcJfnAsQdHKaZz+ec97JNXGR/EaCt9mEpatWLeUOB9Z/5omLRhI5TaiDsRU
         HNS2cBY/d7aMqVr8t+4+fCelvCDx/PO4zf9vxtwqotgyo6uL/4J+1r/jNRzbW2uN1eV7
         i0DGa5nG6kItaLmLhvcLbQz+E9R2JvLx2t/g5faHEPKUxUh/xYQiaNfd6KfnDy35jOdT
         N+qw==
X-Forwarded-Encrypted: i=1; AL+hErHJeZKc1BvEeE6MtygOQ0vyxOBAAhvfEy9Z7hGfQd1xKZrN6M+yDGqpfIo3PVrszIAsDL+s9YU=@vger.kernel.org
X-Gm-Message-State: APuU4Z92NJwvRtrMebtVEujhVsg29m4gGsDflQlphmHKoDZZdCdWRiSW
	iSjVVvet0L09fyrJPH8XT4Il9dKvP2J39hLodvvLcnmr7ZJZSx0BkmyB
X-Gm-Gg: AZFdTZete+IgJh+T+TWNEgQgEsI1u0vgiWJRQGTbGZL83sgsAuvoJZfDZy1cxx2bznt
	yXiTI+KoMhPRvW4tSKE/vnnEbDDh24lMyktgTPLr+kqzdSmjz32WnOX9Ay1xzRW+N+xXnhhx7ux
	oTbFX7ALtDnDOtwROe+7cBiRObQl1P192V3Br9ldmgYh4oXQiitxAlqAOWBP2eQfBGJ9//f9obJ
	0plQ5mzMj3fsOInSd+gEB7EkGNMXvAOpv4hmey+NmYRZnMYEDnxmB94Ukrpw1gzL9iwTRLLvD+a
	LITQ4RQO19Nd0CkJP9hZndRcsZfkGXUB2sb9fxhGCb0Pyg+APGdNEDUgNY1fEjYIzUmLY2YQWFJ
	0qHL9Pad1DG/FG5LNiykiShz0ziBERjhwO6dpJFUv+Q22OPxAIntwp/+8+ZGdwYYfkvAGRQU9wJ
	DHikN739KqBZsFufiUeae5RZdrUHoBvsjERWC4gxIL4IkVvgPZ1m0Dhxr5VsNCc3N8sP4TkyHBV
	97aa5Sr6At6MfEdLi6yBgE9VbXma7dBwOd9seERhomIlsxxCd27ZGGoejD2FR3d2PNJU2nQ0L7f
	9azumTBN8um+5iFD9q4lO8kN+ACjtu2ru2tTaaE8gwCpLggzty5TQjRCx6VPpR5HNIM8EX0h1x2
	Ucd6OeaSQwVQi
X-Received: by 2002:a05:7301:6e9a:b0:37e:9a3b:76a3 with SMTP id 5a478bee46e88-3856f14b9edmr33481605eec.11.1796067957872;
        Mon, 30 Nov 2026 11:45:57 -0800 (PST)
Received: from d20be28ee783.tail196be.ts.net (vldb.skku.ac.kr. [115.145.173.180])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385666e99fdsm118027400eec.5.2026.11.30.11.45.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 11:45:57 -0800 (PST)
From: Kyuwon Cho <kyuwoncho18@gmail.com>
To: Xin Long <lucien.xin@gmail.com>
Cc: Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Jun Yang <junvyyang@tencent.com>,
	linux-sctp@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v5] sctp: fail the association when the INIT-ACK cannot be processed
Date: Tue,  1 Dec 2026 04:45:52 +0900
Message-ID: <179606760834.392646.8338794156534192538@gmail.com>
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

sctp_sf_do_5_1C_ack() queues SCTP_CMD_PEER_INIT and SCTP_CMD_ASSOC_SHKEY.
If either fails, sctp_cmd_interpreter() stops there, but the association
stays: with the peer marked AUTH capable and asoc->shkey still NULL, a
chunk that the peer wants authenticated, such as the ABORT built by
close() with SO_LINGER {1, 0}, takes a reference on the NULL key:

  BUG: KASAN: null-ptr-deref in sctp_auth_shkey_hold (net/sctp/auth.c:113)
  Write of size 4 at addr 0000000000000018
  Call Trace:
   sctp_auth_shkey_hold (net/sctp/auth.c:113)
   sctp_control_set_owner_w (net/sctp/sm_make_chunk.c:112)
   sctp_make_abort_user (net/sctp/sm_make_chunk.c:1016)
   sctp_close (net/sctp/socket.c:1564)

Process the INIT-ACK and set up the association key directly in
sctp_sf_do_5_1C_ack(), and abort the association with
sctp_stop_t1_and_abort() if either step fails, as is done when the
INIT-ACK fails verification. This also aborts when sctp_process_init()
rejects a peer that is ASCONF capable but not AUTH capable, which used
to drop the INIT-ACK and leave T1-init to expire. SCTP_CMD_PEER_INIT
and SCTP_CMD_ASSOC_SHKEY have no other users, so remove them.

Fixes: 1b1e0bc99474 ("sctp: add refcnt support for sh_key")
Suggested-by: Xin Long <lucien.xin@gmail.com>
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Kyuwon Cho <kyuwoncho18@gmail.com>
---
The issue was found by an LLM-guided test generator that we are
developing as a research prototype.

v5:
- Post the patch on its own, without a cover letter (Xin).
- The v4 posting was by mistake a diff on top of v3 and did not apply to
  net. This is the whole change, rebased on net; the code is what v4
  meant to be.
v4: https://lore.kernel.org/netdev/cover.1795572890.git.kyuwoncho18@gmail.com/
- Free err_chunk and abort with sctp_stop_t1_and_abort() on both
  failure paths, which also sets sk_err and counts the abort (Xin, and
  the Sashiko review).
- Say in the commit message that an INIT-ACK from a peer that is ASCONF
  capable but not AUTH capable now aborts the association at once too.
v3: https://lore.kernel.org/netdev/179539544818.3016044.13738712075053349592@gmail.com/
- Pass the error to SCTP_CMD_INIT_FAILED with SCTP_PERR(), like the
  other callers; SCTP_U16() made sparse warn about the __be16 value
  (netdev CI).
v2: https://lore.kernel.org/netdev/179514851805.604157.8527055700821138420@gmail.com/
- Process the INIT-ACK in sctp_sf_do_5_1C_ack() as Xin suggested,
  instead of skipping AUTH in sctp_auth_send_cid(), and remove
  SCTP_CMD_PEER_INIT and SCTP_CMD_ASSOC_SHKEY.
v1: https://lore.kernel.org/netdev/179505710266.3511678.14017674052424733262@gmail.com/

With the patch, the reproducer from v1 no longer triggers the report.
Tested on net 76fca30e8d34.
 include/net/sctp/command.h |  4 ----
 net/sctp/sm_sideeffect.c   | 40 --------------------------------------
 net/sctp/sm_statefuns.c    | 19 +++++++++++++++---
 3 files changed, 16 insertions(+), 47 deletions(-)

diff --git a/include/net/sctp/command.h b/include/net/sctp/command.h
index 2058fabffbf6..8596e96c321a 100644
--- a/include/net/sctp/command.h
+++ b/include/net/sctp/command.h
@@ -34,7 +34,6 @@ enum sctp_verb {
 	SCTP_CMD_GEN_SACK,	/* Send a Selective ACK (maybe).  */
 	SCTP_CMD_PROCESS_SACK,	/* Process an inbound SACK.  */
 	SCTP_CMD_GEN_INIT_ACK,	/* Generate an INIT ACK chunk.  */
-	SCTP_CMD_PEER_INIT,	/* Process a INIT from the peer.  */
 	SCTP_CMD_GEN_COOKIE_ECHO, /* Generate a COOKIE ECHO chunk. */
 	SCTP_CMD_CHUNK_ULP,	/* Send a chunk to the sockets layer.  */
 	SCTP_CMD_EVENT_ULP,	/* Send a notification to the sockets layer. */
@@ -86,7 +85,6 @@ enum sctp_verb {
 	SCTP_CMD_ASSOC_CHANGE,	 /* generate and send assoc_change event */
 	SCTP_CMD_ADAPTATION_IND, /* generate and send adaptation event */
 	SCTP_CMD_PEER_NO_AUTH,   /* generate and send authentication event */
-	SCTP_CMD_ASSOC_SHKEY,    /* generate the association shared keys */
 	SCTP_CMD_T1_RETRAN,	 /* Mark for retransmission after T1 timeout  */
 	SCTP_CMD_UPDATE_INITTAG, /* Update peer inittag */
 	SCTP_CMD_SEND_MSG,	 /* Send the whole use message */
@@ -117,7 +115,6 @@ union sctp_arg {
 	struct sctp_association *asoc;
 	struct sctp_transport *transport;
 	struct sctp_bind_addr *bp;
-	struct sctp_init_chunk *init;
 	struct sctp_ulpevent *ulpevent;
 	struct sctp_packet *packet;
 	struct sctp_sackhdr *sackh;
@@ -158,7 +155,6 @@ SCTP_ARG_CONSTRUCTOR(CHUNK,	struct sctp_chunk *, chunk)
 SCTP_ARG_CONSTRUCTOR(ASOC,	struct sctp_association *, asoc)
 SCTP_ARG_CONSTRUCTOR(TRANSPORT,	struct sctp_transport *, transport)
 SCTP_ARG_CONSTRUCTOR(BA,	struct sctp_bind_addr *, bp)
-SCTP_ARG_CONSTRUCTOR(PEER_INIT,	struct sctp_init_chunk *, init)
 SCTP_ARG_CONSTRUCTOR(ULPEVENT,  struct sctp_ulpevent *, ulpevent)
 SCTP_ARG_CONSTRUCTOR(PACKET,	struct sctp_packet *, packet)
 SCTP_ARG_CONSTRUCTOR(SACKH,	struct sctp_sackhdr *, sackh)
diff --git a/net/sctp/sm_sideeffect.c b/net/sctp/sm_sideeffect.c
index 35f540fb15fc..a95bf10b852b 100644
--- a/net/sctp/sm_sideeffect.c
+++ b/net/sctp/sm_sideeffect.c
@@ -698,32 +698,6 @@ static void sctp_cmd_assoc_failed(struct sctp_cmd_seq *commands,
 	sctp_add_cmd_sf(commands, SCTP_CMD_DELETE_TCB, SCTP_NULL());
 }
 
-/* Process an init chunk (may be real INIT/INIT-ACK or an embedded INIT
- * inside the cookie.  In reality, this is only used for INIT-ACK processing
- * since all other cases use "temporary" associations and can do all
- * their work in statefuns directly.
- */
-static int sctp_cmd_process_init(struct sctp_cmd_seq *commands,
-				 struct sctp_association *asoc,
-				 struct sctp_chunk *chunk,
-				 struct sctp_init_chunk *peer_init,
-				 gfp_t gfp)
-{
-	int error;
-
-	/* We only process the init as a sideeffect in a single
-	 * case.   This is when we process the INIT-ACK.   If we
-	 * fail during INIT processing (due to malloc problems),
-	 * just return the error and stop processing the stack.
-	 */
-	if (!sctp_process_init(asoc, chunk, sctp_source(chunk), peer_init, gfp))
-		error = -ENOMEM;
-	else
-		error = 0;
-
-	return error;
-}
-
 /* Helper function to break out starting up of heartbeat timers.  */
 static void sctp_cmd_hb_timers_start(struct sctp_cmd_seq *cmds,
 				     struct sctp_association *asoc)
@@ -1397,16 +1371,6 @@ static int sctp_cmd_interpreter(enum sctp_event_type event_type,
 					SCTP_CHUNK(new_obj));
 			break;
 
-		case SCTP_CMD_PEER_INIT:
-			/* Process a unified INIT from the peer.
-			 * Note: Only used during INIT-ACK processing.  If
-			 * there is an error just return to the outter
-			 * layer which will bail.
-			 */
-			error = sctp_cmd_process_init(commands, asoc, chunk,
-						      cmd->obj.init, gfp);
-			break;
-
 		case SCTP_CMD_GEN_COOKIE_ECHO:
 			/* Generate a COOKIE ECHO chunk.  */
 			new_obj = sctp_make_cookie_echo(asoc, chunk);
@@ -1772,10 +1736,6 @@ static int sctp_cmd_interpreter(enum sctp_event_type event_type,
 			sctp_cmd_peer_no_auth(commands, asoc);
 			break;
 
-		case SCTP_CMD_ASSOC_SHKEY:
-			error = sctp_auth_asoc_init_active_key(asoc,
-						GFP_ATOMIC);
-			break;
 		case SCTP_CMD_UPDATE_INITTAG:
 			asoc->peer.i.init_tag = cmd->obj.u32;
 			break;
diff --git a/net/sctp/sm_statefuns.c b/net/sctp/sm_statefuns.c
index 6a4205de0aa6..206fa0b6cd4b 100644
--- a/net/sctp/sm_statefuns.c
+++ b/net/sctp/sm_statefuns.c
@@ -603,13 +603,26 @@ enum sctp_disposition sctp_sf_do_5_1C_ack(struct net *net,
 
 	initchunk = (struct sctp_init_chunk *)chunk->chunk_hdr;
 
-	sctp_add_cmd_sf(commands, SCTP_CMD_PEER_INIT,
-			SCTP_PEER_INIT(initchunk));
+	if (!sctp_process_init((struct sctp_association *)asoc, chunk,
+			       sctp_source(chunk), initchunk, GFP_ATOMIC)) {
+		if (err_chunk)
+			sctp_chunk_free(err_chunk);
+		return sctp_stop_t1_and_abort(net, commands,
+					      SCTP_ERROR_NO_RESOURCE, ENOMEM,
+					      asoc, chunk->transport);
+	}
 
 	/* SCTP-AUTH: generate the association shared keys so that
 	 * we can potentially sign the COOKIE-ECHO.
 	 */
-	sctp_add_cmd_sf(commands, SCTP_CMD_ASSOC_SHKEY, SCTP_NULL());
+	if (sctp_auth_asoc_init_active_key((struct sctp_association *)asoc,
+					   GFP_ATOMIC)) {
+		if (err_chunk)
+			sctp_chunk_free(err_chunk);
+		return sctp_stop_t1_and_abort(net, commands,
+					      SCTP_ERROR_NO_RESOURCE, ENOMEM,
+					      asoc, chunk->transport);
+	}
 
 	/* Reset init error count upon receipt of INIT-ACK.  */
 	sctp_add_cmd_sf(commands, SCTP_CMD_INIT_COUNTER_RESET, SCTP_NULL());
-- 
2.43.0

