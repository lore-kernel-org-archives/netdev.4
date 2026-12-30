Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798651686;
	b=GECBbG+PKBtzPirdLRi7jWFSYhIFwIEd1uO+FXSo75VEKl82lKVyM/Jgaawgybhg1Djx
	 hVSw6SzbkrMOFhLz+4xGrnu6drZcYGgcwWDdhLXv+PUDvutSfe5f63B7uMeWbwsKBAACk
	 1tJ/Wzv40Yy5z9xiHvDH7Lr940L4HHbXOsAVUCCt2d1BIK2dVoCcUSgYgE1diHgWXUlKV
	 LSkylAkqJ2k4wOsesMNWTqZG9kjYgNCtmxNdHg4B2gAAzAgoAAULYpkoFb6GQA3++Kmel
	 maj+ucuElJxQNBGoiUYm4tcYEuMK4FDSrfWXQG5BlkXCGaTk9unENQpL1Khoa7GjBLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798651686;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Il6KY2aXY3fdZW1UGVlSatG1HLoj8nkTAO7pECK2bGA=;
	b=hJ3lYhcZ1YwWFiYMmW55yP5WATXJlrChXwx9j2l8MjeXC8Q4lMBSW7zjhNpCzYv0pQCR
	 Ud2RD/PPgfZDIXzsSNRPrKMs4yuxGe8lWf5p4erql5oAXS6NUGcgkckjDAVlJrUXNldJH
	 W/4D2x5Ifcl8RYI+XlUIzbwbl1MPsx6zpyjpT2VzvnXcJMvB9H3YXONEm1agts4tIQSST
	 dDv+vhJNIw5QouqAzK5uERJAKBLs7D+jzc3C/hhEF8vWVo27fPouy8Ws+GPfZAANYSDzX
	 0oCORm7yuKhQw56a7CTSVEvr67CZj7wXcxmqWjveZlAeS0X4Y0rjVKewcN3ZJx/+EVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tl7gCuPr;
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5857606A68C
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 17:28:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5857606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tl7gCuPr
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-ce1b324c772so4144564a12.2
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 09:28:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798651685; x=1799256485; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Il6KY2aXY3fdZW1UGVlSatG1HLoj8nkTAO7pECK2bGA=;
        b=Tl7gCuPrmBsbda0gGSQEZf3aUmlR5jylsK5wZoKdjDoiIqivnDtM6n6TPpF65wmay2
         +pnyJJVGN4wj3QzVwRLTG2w7L+RoDmlmUOdDz32I4SJrh4jobaQUHCEDbR7wyUaLnidv
         qrgTeQYii4/5vxsgDZQGtvwTbbx6CPgv66VQZbeWoQGq+qEG3iYKLWGSUWquIa/VjeFj
         1Q8ZBkGIKoqbTWVdnXwaJlus3mhlpwvSF1zKTpdeI8BOJMCyYi3hVrxftHDNHpKfyeBh
         KH5Vte6GQVa5beI4zKOh5ye0uHFBIPDYQvA9KgJaTGluPagYGna5SHE2kwK5EjZwB4Xu
         7ZGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798651685; x=1799256485;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Il6KY2aXY3fdZW1UGVlSatG1HLoj8nkTAO7pECK2bGA=;
        b=qmI2qVV1gxH3dD/jLD6Pt4A8GcR5nIwuU/syGWASKF39ZLwrTWlFqMksBBDLClrJVI
         +lAH5dLu22wHPO8/vOHbllQ2JoWCMId6o/45hSmESIgfiiTSmsZ/oC1SQvv/TEKm2fhE
         h81r0VVEB+Ytgn0D4POVAJV0FwA8VHp3jgT5ssMvs2e7owdlJbr31TLyoBHwSUun9VqX
         EAZpGpMyTwKr7bL1RePiWgN1BRio5/ke5BJ5g6Yq/ZKPG4aYnSyu9C4iT5rBuHQWNalB
         WQkaLggLw5r8OvGfOfQCkyIWXFT+OFVUebmSMyDoltC/MPTxMW/MYhFJGqlxhUEvqVoK
         QHig==
X-Forwarded-Encrypted: i=1; AL+hErFP1+k4QHpmVy2R4X5rahjjSct7F0iB5H0o5Xoum6LxhKpRBUkL9LDfN41CapLgkSVy7Mnc6aw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGVmUNQJe9YGQzaU0tx/7il1CVG7F/25FNwwiENvuVa0NSCz9A9
	lNkL35zhrEIL5oY5gKJJa3a2PQybGlF1VsjO7K6oJ8QbNt8eQ1MC9M69
X-Gm-Gg: AZFdTZdzVc5PdepWXXpW5gdyQROlDv7BvJ1mt9TWddYxmNiqZRBL3C9GWGxSOH8Sc2E
	HEsqCAFzM+wzhPBZpswQKYgdr9N+85z/vDKULxqXOKdX+PzPIOduHR/P/4R8rqNnStpxWDa5y4k
	5eZ0uY+S3m7/Y9QDMTf/ShkyulRksOaknQ71wk141ElcLlNlM6GQeqMeD23wg96mZI23M2YeFwc
	n/o8+KICgVSqhHjb9kuPlhcbEYXAaLFzu+P8ZrsUVTEPSm8x8YaLO11Ini+whzC4KDmWUkDOef5
	AVkOmwcFKUSwWeK5cm+8mcz8m23ZBkAyg7Ho525AG8lr0dnYyFGD+JEPeAYnNaPidQIO76N2bv6
	dgV8Qx4L5ykZD66x+S1xf6qYm4JWS+8bscpfc5TJ7G6S/7xVrWFnZMTUqWHo8yoYoZhwWtVvOvz
	Wk1aBZ2ysh28xGT7wkpnMsMO3mCTV9bxbWXrnlbgItndOkpnu8jG9TxZRl5SSF+cQMgTcMvzQwb
	yTaA6JyeEGgiLvXgKUqCTpg0INxndU2QkFzhvl8zPVOhctPaUkWsEc6fUPK9WJL4zamITVc+D0s
	Q1FogDaXh9xkMCjmlKjX7pIo31ngJy3/zgHN0NPz0zStowPmlZea
X-Received: by 2002:a17:90b:4b89:b0:3bb:aac9:f8ad with SMTP id 98e67ed59e1d1-3bbbaf8e6admr21757249a91.7.1798651685017;
        Wed, 30 Dec 2026 09:28:05 -0800 (PST)
Received: from cc-lxf.w453y.xyz ([59.164.88.43])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcdd41d7d7sm6853644a91.16.2026.12.30.09.28.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 09:28:04 -0800 (PST)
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
Subject: [PATCH net v2 1/2] sctp: start shutdown on restart in SHUTDOWN-RECEIVED if closed
Date: Wed, 30 Dec 2026 17:27:51 +0000
Message-ID: <20261230172752.26618-2-w453y.me@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261230172752.26618-1-w453y.me@gmail.com>
References: <20261230172752.26618-1-w453y.me@gmail.com>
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

Start the shutdown in this state too. The state of a TCP-style socket is
not enough here: the peer's SHUTDOWN moves it to CLOSING, even if it has
not been closed. Check sk_shutdown as well for these.

Fixes: bdf6fa52f01b ("sctp: handle association restarts when the socket is closed.")
Cc: stable@vger.kernel.org
Signed-off-by: Abdul Wasey <w453y.me@gmail.com>
---
 net/sctp/sm_statefuns.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/net/sctp/sm_statefuns.c b/net/sctp/sm_statefuns.c
index a8ec7f9753..141bfd78cc 100644
--- a/net/sctp/sm_statefuns.c
+++ b/net/sctp/sm_statefuns.c
@@ -1985,12 +1985,16 @@ static enum sctp_disposition sctp_sf_do_dupcook_a(
 
 	sctp_add_cmd_sf(commands, SCTP_CMD_EVENT_ULP, SCTP_ULPEVENT(ev));
 	if ((sctp_state(asoc, SHUTDOWN_PENDING) ||
-	     sctp_state(asoc, SHUTDOWN_SENT)) &&
+	     sctp_state(asoc, SHUTDOWN_SENT) ||
+	     (sctp_state(asoc, SHUTDOWN_RECEIVED) &&
+	      (!sctp_style(asoc->base.sk, TCP) ||
+	       asoc->base.sk->sk_shutdown & SEND_SHUTDOWN))) &&
 	    (sctp_sstate(asoc->base.sk, CLOSING) ||
 	     sock_flag(asoc->base.sk, SOCK_DEAD))) {
 		/* If the socket has been closed by user, don't
 		 * transition to ESTABLISHED. Instead trigger SHUTDOWN
-		 * bundled with COOKIE_ACK.
+		 * bundled with COOKIE_ACK. The peer's SHUTDOWN moves a
+		 * TCP-style socket to CLOSING too: check sk_shutdown.
 		 */
 		sctp_add_cmd_sf(commands, SCTP_CMD_REPLY, SCTP_CHUNK(repl));
 		return sctp_sf_do_9_2_start_shutdown(net, ep, asoc,
-- 
2.53.0

