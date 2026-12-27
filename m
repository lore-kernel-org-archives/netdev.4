Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798392187;
	b=Q2tlypfxYgr5q9iFOCie2mYRNr0sf84uFh5s2G97mSZxRgFxv3raRftTda3ta9bfnzN1
	 I/RhJvs42HA+ep48exGawPxxscuL1m1Woe7ZyQsKU7NKlVosF+eooNP7VSxT/elwEoWlW
	 EO0wOaey1FrVOyc1BO/Tr5nSjnhUwKEptKQZIbudS4fNCIWpStiBsjvkEYM/LB9BBzW19
	 8FZX8fzp1t9X3IxkJ+AfbSqL76EnmEDrd61vDv3pZXw8mr+tdRUsT7AwaDDx1sWMOUcU8
	 lNcMF0RWCmQQwIgr9x8jE1gmekAmtZ4NRkBz+FCmkqubHzaufp96/tFGbgRgFWN6rEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798392187;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wXG7SaaIul0tyIJ8N75ZwfHbqi8rOpfxjR7MTtewP8o=;
	b=hLS8vnt6nb4gBs0JreFMPbG4lATySKuXAui7WdUkaX05yNYTiHj0ItO9XU/COfQ4Nk4d
	 lJjGSjWvHJDjUT1Z+4DCk9AqQdBNxddlIOEXTOXiwEqH0xZ5PAv4S4csBYG2585yoO6PH
	 1ZTfoJNelLhz8QnZ3VoGZF5a3RXLHkegHZXZr488ux6LugWikFzrKPoYMskEGJ9JNRTJO
	 P4ptVIRAmaDgnOGtExsw6/CBhi8gz7gvjh5CRh6g+2sguo31VHLwNtA2mFg/KPOfyIrdw
	 NmqgusJp5GxlYE2E+0+mlSm5NZrkoFXxdHcy+SkXbDJL6xdlgLYasBrkLcuUZYWpkWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p8C5C6ps;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6D73606A324
	for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 17:23:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6D73606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p8C5C6ps
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8f156ce1844so2546814b3a.1
        for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 09:23:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798392186; x=1798996986; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wXG7SaaIul0tyIJ8N75ZwfHbqi8rOpfxjR7MTtewP8o=;
        b=p8C5C6ps42Gwn4cTiz+GqpDMWWwvX/Sk4gZyc5/B8F+zNartGnYzJgFqMjudD7XhrR
         XGpBVzUT8aT6rNFfOGU/pVgyRGcqyWl+U5NNab+QFmOrYawkO3Y/uspmq7y+8kNghHO/
         8Z4T7DF9edfPwUXKWmx8Jt+tsIo3icPPi8woqtrC6/xayij7cmVPA3OcfgpM7qV0OHk/
         IWLlDy81SJ5JC34Ut+bMAUy4fArDOBWuAJwmIvzAOovcwDLeSpO1mTD/BqU6NVXtubS1
         czFrUvJ3M4l0l/uBv3poX4TyIBvCw2aOzaXOVei1drmJV9/LMhAh3PKNCNLjfd0WT59Y
         FNEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798392186; x=1798996986;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wXG7SaaIul0tyIJ8N75ZwfHbqi8rOpfxjR7MTtewP8o=;
        b=efrpW/cq3gvidqWww3jRE456lm7t2umgp8FW0mXzEekjDAAGdecmyMYKisc4/NX/I7
         kGNnw71tn1DB2QqahS4pr22gZqMMs6yIn2c4Wn1IPmilaSONCClfevdwrZa/zqF0yQIu
         sdvna0lLtNz36aIqjVCvV5FU4kXuIT5o0wHGryuy5kDBKzgGu76c28tpa+uXI/laWxik
         hbr94Iu5fWx8qMMlxIePbva5s8V/PwVbpwkRcVlDa8+L7DIIZ3OEC9ECzmjHlNF8u/M2
         zS7BOFZ1r8WbK4qIuSM7ETfFYpI7djI+xhcNKP/cCUhseCGt1Pst64LSmvQltIuAnzC3
         m91g==
X-Forwarded-Encrypted: i=1; AL+hErGSPea16qrl59JTqXvxu+MaVuq2RP4+O5UcSGdB4MS7YOFpe8J5lks7quw/OCb5sRTfmLLx/zU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFaMIPnbCyYMxudFRvGIpSKgdhPQO4mARHb5mgl0UrIsTEP2Z8t
	3r+QIGg8nlkizg5Yrve2gadwqLWB70bEWONzDT/aBsr7IMF5Kv/TB7wV
X-Gm-Gg: AZFdTZesXx3CmG8DGSEuoSB0vmjlZl65beUznq+oZqDeCYq33pLn3oXZgc6V1oKYSfd
	WG5Dq4zAHDHhwVKNnCH8yMU0D8s6+fCt+DDWoKLCqN4+xwf6bbvkmok0YBkneo8h4BTfKHxBeIr
	EDOefLprM/8miIXhajS7KocZtsH3I2RqLxWYAK8xgQoDHRqgi78N7gX4L+odM+DUxsOFDv9JyeL
	kr96yDw3M4njNJY4wG9iYjdme5aFRjAX0RCN2M116g8ic4putyAIGt3rS7wKEVpoYf+kHKJ+pxp
	gHOqt6p98uhUgFr2tujWlIq5Yulr1z/TZypTSGD20GNb++C5R7kzkNUe3HqBZWyua0ucoVSwFeF
	23MHEXuNw8u029RIbZFiaUTW22i2AjiKd62NX3eUA1ZTtOrKcLM2OT9Ev6RuBHXf62EtIbCn6nr
	M1I1Ti8tTCetAndnfPP7p1gj6gJnC6Vrn5xZk/UtO61NxC/g80W6v/7FnRseCB4KdfaqbBxz6cA
	80oBvMkBj55GZOdOv+JTYryF9TJ7zWtOqrzDDPM9ZY5MWKGXHOhFO28f+suFe26Q/gfHIuWST2/
	du2wYDAUNiriHP2wxfxtp7+8DzYRwlId+zKxTXVC44ohewF286ts
X-Received: by 2002:a17:90b:1847:b0:3b5:d94a:fdeb with SMTP id 98e67ed59e1d1-3bbbaeb5620mr13039014a91.6.1798392186017;
        Sun, 27 Dec 2026 09:23:06 -0800 (PST)
Received: from cc-lxf.w453y.xyz ([59.164.88.43])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb971ad0c3sm16252027a91.1.2026.12.27.09.23.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 09:23:05 -0800 (PST)
From: Abdul Wasey <w453y.me@gmail.com>
To: Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>,
	Xin Long <lucien.xin@gmail.com>,
	netdev@vger.kernel.org,
	linux-sctp@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	"Mohit P. Tahiliani" <tahiliani@nitk.edu.in>
Subject: [PATCH net 1/2] sctp: start shutdown on restart in SHUTDOWN-RECEIVED if closed
Date: Sun, 27 Dec 2026 17:22:52 +0000
Message-ID: <20261227172253.4105668-2-w453y.me@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261227172253.4105668-1-w453y.me@gmail.com>
References: <20261227172253.4105668-1-w453y.me@gmail.com>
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

When a peer restarts an association whose socket has been closed,
sctp_sf_do_dupcook_a() starts the shutdown again, so that the
association doesn't go back to ESTABLISHED with nobody to use it. But
this is only done in SHUTDOWN-PENDING and SHUTDOWN-SENT states.

In SHUTDOWN-RECEIVED state, e.g. if the peer's SHUTDOWN came while some
data was still not acknowledged, the association is moved to
ESTABLISHED: the peer can connect to a closed socket, and the
association stays there as long as the peer keeps it. The socket is then
released in the wrong state:

  IPv4: Attempt to release TCP socket in state 8 000000004656e14f

Start the shutdown in this state too. The state of the socket cannot be
used here: the peer's SHUTDOWN moves it to CLOSING, even if it has not
been closed. Check sk_shutdown instead.

Fixes: bdf6fa52f01b ("sctp: handle association restarts when the socket is closed.")
Cc: stable@vger.kernel.org
Signed-off-by: Abdul Wasey <w453y.me@gmail.com>
---
 net/sctp/sm_statefuns.c | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/net/sctp/sm_statefuns.c b/net/sctp/sm_statefuns.c
index a8ec7f975..5b60c96a8 100644
--- a/net/sctp/sm_statefuns.c
+++ b/net/sctp/sm_statefuns.c
@@ -1984,13 +1984,16 @@ static enum sctp_disposition sctp_sf_do_dupcook_a(
 		goto nomem_ev;
 
 	sctp_add_cmd_sf(commands, SCTP_CMD_EVENT_ULP, SCTP_ULPEVENT(ev));
-	if ((sctp_state(asoc, SHUTDOWN_PENDING) ||
-	     sctp_state(asoc, SHUTDOWN_SENT)) &&
-	    (sctp_sstate(asoc->base.sk, CLOSING) ||
-	     sock_flag(asoc->base.sk, SOCK_DEAD))) {
+	if (((sctp_state(asoc, SHUTDOWN_PENDING) ||
+	      sctp_state(asoc, SHUTDOWN_SENT)) &&
+	     (sctp_sstate(asoc->base.sk, CLOSING) ||
+	      sock_flag(asoc->base.sk, SOCK_DEAD))) ||
+	    (sctp_state(asoc, SHUTDOWN_RECEIVED) &&
+	     (asoc->base.sk->sk_shutdown & SEND_SHUTDOWN))) {
 		/* If the socket has been closed by user, don't
 		 * transition to ESTABLISHED. Instead trigger SHUTDOWN
-		 * bundled with COOKIE_ACK.
+		 * bundled with COOKIE_ACK. In SHUTDOWN_RECEIVED state,
+		 * CLOSING can be the peer's doing: check sk_shutdown.
 		 */
 		sctp_add_cmd_sf(commands, SCTP_CMD_REPLY, SCTP_CHUNK(repl));
 		return sctp_sf_do_9_2_start_shutdown(net, ep, asoc,
-- 
2.53.0

