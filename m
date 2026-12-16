Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445732;
	b=BEbA/XRtyY33nZk9yN5QsqJyWyTx7WYP5lLudSiXAdl1lmWx3qGAz4lehVfUhRv+wC2W
	 wDkjS7Os9qZo0LD6OgwAntBpdDlDevO9tWgkpY3bW/Xr/EqLZMwajqYNU2Qhj4Sx9fkCu
	 42MAhza7m+j7eI0ifuQcmWeSh5GWk6A7VfaG0nyUyJLCOjad8Xc2vHOEtM2MxHAKdEDXb
	 QWnLLgo30r3pUjkcgwCC6JGJfpZ1o5ZOb5SjsS/mDX2wFBca/P8EB+xO2ziZgjehhFL1/
	 bXy76smxoCuZcO1Fmt8TEBa25z0WWrA33TzE8WvNhUXmaIuVSQkcJsvUqdzdg0hl0iQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445732;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=335KlV50zTkfRGdhZnej23GGKC1rp7+WoqXqsc3WzDc=;
	b=k5om8RrFmOu5aMrTrPclfEEW0h/0FFVWn+Wa16+rV+P9EuzlKOuwAG6xD9/8HI6Sxtya
	 sszamSSYoYHuFDBD5I1ZScBi8Y70aRHJSN9i5HAiIgrVA0Ht63T/IBsRO9vEz48E4n3YO
	 aZPsqRqidhp3mSeqCyszLvqnfkeUyYRNm+GOLuwgvE+r1c6VxnlVBV+nXyJ8Fe8hYRsOh
	 cEkuweFdxDUb0VaLM/0GWk5hZipN37e9F8yi8rqyOvlVp77tsHIC23e7GHZ7jKmrRIfVK
	 GC7Pq+L+JEE0sR3NY08NZPV4oxr2LSRg5Q7XsxwRbcF6QrF48BLvJSsLqKXspIXuU2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ikotaslabs.com;
	spf=pass smtp.mailfrom=ikotaslabs.com;
	dkim=pass header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=glxclHgU;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9910D606A320
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 18:28:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9910D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=glxclHgU
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-387486ad5abso4144717eec.0
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 10:28:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ikotaslabs.com; s=google; t=1797445730; x=1798050530; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=335KlV50zTkfRGdhZnej23GGKC1rp7+WoqXqsc3WzDc=;
        b=glxclHgULCrxyEyJz9t4Ar4oFVzofMJ5Po1nPCN2dUmfHNBjUzeD1esi9PyvSscbji
         cPMn+4ZTJbQzsaro+pEdOGqIp15j98MEGoMvrDMZMPgM+6WVEBYXqRXtezf5neESTdCT
         9wFVJtSSzJD0t74ACK7nXcZ+8/FdV2mTI/hgR0c7WdOWjSFs5uSFtqbmrVWQAPBs6BTR
         T+PSPGnBDGdRa3iC175ckF0ebAnd6IQ3vUNPwjY+9pjaAZBZZJ1+iV2rxTmtf9zuCzKq
         xRVFXptnCcgUSjdIgg3Sa05hgw8MuWkejb3PkFFnYNtAdTs5VTJaYGfjnaf1DoTZ40va
         Pb/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797445730; x=1798050530;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=335KlV50zTkfRGdhZnej23GGKC1rp7+WoqXqsc3WzDc=;
        b=AKTeCrbNMXb/z2+jiZMFCKPPLIFdnA/RAmr3TVS+r7hm1M8RQ6rmymN77k5sBmzPDm
         y7WkK3p4XgXPrTO/cwgozGFDwTUk88sVmWuRZ6sDYjrL/dJ2hdFqOW+EGUceg9aJfB1b
         eTixtEJoJFAZyjcrjwuPrTnRlF41vLF0QlL1kYgMvd3crVn/21MV2pz6fD1G4tgQnIf2
         5bSj0IyzQFFyJLLAeZGwuTdX6OiEgu8nrL8EwZlrIY7tPR1MTag0m8UXVyC5QZIr07Sv
         beaSDGKT2wCKGVaxCnikgfUy/Yc5ISJlThsmmhzWL2lUykBHP3iI/tVyXd6/J5uIIZua
         YzYQ==
X-Forwarded-Encrypted: i=1; AL+hErFq01CVxTgTiiTdDPcTuacqe6CbZQdItNMuHi/Dw6qQAaq05u0sfYIqiy5q/CfGOao4s6sA5No=@vger.kernel.org
X-Gm-Message-State: AB4q+uHGOUs2e522PEzeldOdJz9wOQsffHXYKjsyNKtS/Z0NA2SWv5XA
	sP3L8vJuR9wXrO2iQ5Lf5SWNcTj0FPNyobYdGB63meEmK7vGa4OfRMpMEru74+ggOt7A
X-Gm-Gg: AZFdTZfsoKLIQuDTewUcyoV4WZlbZsOBczH0a6s7GuJFBDbGbzPZOZnpQglZLluHHUk
	VgrAv3A2+23yhi+y4k08V6ft3+pZayQtIygwMlzpaX/Qhp9zZ9f1V+pOawAJpoBQJm4tfr+SQf3
	YxRp/nkjW3vKoPeU2g9p1nEx3E7TprAvyHh+XB+/TFMwcYYTxavwJ6B+3YwHSAZkGsdvHLv6FUm
	zamhlLQ9rS0r4FyMEeOMopoxjgbp2EyEByHXnIN4YGQKQPVyWY8Rol8oWRzckweO0YguBOnsuSY
	G4NMZEvX06hstT//Az2Y0Ej0arkZiaL9M8xuTYL9TwYk+sywcqzsb8u1QBroDlyKCAsZyhTv4or
	V7sS+KKQH0Rt2ltCh1nCnWMvwbXLV9atg/OkVjsnDiykm9YfhLb04JzS7nqAarg4w14zfAcLPZ+
	H0/CUeCoZimCJiD9zJJT4h/IuYu/wpZZUIBSoZ9wO44P+Fi5ULRwXSL/g0rGeN/md3U8k8qZFuH
	Prb42vhgpKiwAUTDYg9ls+WuXrFo1R40B9YEfpK9bm0bYGrmt2WAijRv5AQD+Hm04XDuZmopMFD
	rk1aSWNf+250c5IaKwvdu2C23LHVZHLg/nfhdsSpRI7MgYysE15TEuy0mfPrdm6ynI5L3jvmvp9
	0/Dg2mv297g2zHbYgdLmJUz90NMALM6t9lbbljXl12g4YFZBgr2tdz5+DbCbgS4AvdnSWeqtGf8
	YBQBBpGFrVZITFXz2evTIPuaaRzYooR/fegH1zerE=
X-Received: by 2002:a05:7300:238e:b0:387:4726:abb3 with SMTP id 5a478bee46e88-38a543485edmr3977688eec.29.1797445729524;
        Wed, 16 Dec 2026 10:28:49 -0800 (PST)
Received: from gx81.tail3ecf1.ts.net ([240b:11:99c0:1c00:9e6b:ff:fe84:e26e])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a619ea61esm3919883eec.2.2026.12.16.10.28.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 10:28:49 -0800 (PST)
From: Ryosuke Iwahashi <ryosuke@ikotaslabs.com>
To: marcelo.leitner@gmail.com,
	lucien.xin@gmail.com
Cc: linux-sctp@vger.kernel.org,
	netdev@vger.kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org
Subject: [PATCH net v3] sctp: preserve linked associations on send errors
Date: Thu, 17 Dec 2026 03:28:43 +0900
Message-ID: <20261216182843.515742-1-ryosuke@ikotaslabs.com>
X-Mailer: git-send-email 2.56.1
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

An addressed send can create an implicit association and then drop
the socket lock in sctp_wait_for_sndbuf(). Another sender can find
the association through the transport hash and establish it. If the
creating send times out, sctp_sendmsg() frees the association and
the other sender loses its connection. Holding a reference keeps
the object allocated but does not prevent this teardown.

Check whether the association is linked to the endpoint instead of
inferring this from the error code. On error, free a new association
only if this socket still owns it, it is alive and its list node is
empty.

The association state alone is insufficient. If building INIT fails,
the association can reach COOKIE_WAIT without being linked. Conversely,
a linked association can return to CLOSED when T1-init expires.

A single send that fails with -EFAULT after registration can now
leave the association alive. If both sends wait for buffer space
before registration, the creating send can still free the association
and the other send can still fail with -ESRCH.

On IPv4 loopback, the established association survived the creating
send's timeout in six of six runs with the fix and none of six without
it. The IPv4 and IPv6 SCTP VRF selftests passed on x86-64 with KASAN
and lockdep enabled.

Fixes: 4f0087812648 ("sctp: apply rhashtable api to send/recv path")
Suggested-by: Xin Long <lucien.xin@gmail.com>
Cc: stable@vger.kernel.org
Signed-off-by: Ryosuke Iwahashi <ryosuke@ikotaslabs.com>
---
v3:
  - Check endpoint list membership in sctp_sendmsg() in place of
    the CLOSED test. Update the comment and put the two-waiter
    limitation in the commit message.
  - Sashiko flagged two regressions in v2. I reproduced both and
    tested v3. After an oversized INIT failed with ENOMEM, rebinding
    the port after close succeeded in 3/3 runs on v3 and 0/3 on v2.
    With listen() during an interleaved handshake followed by T1-init
    expiry, the next incoming connection succeeded in 3/3 runs on v3
    and 0/3 on v2.

v2:
  - Limit the change to sctp_sendmsg() as suggested by Xin Long.

v2: https://lore.kernel.org/netdev/20261215163547.1009512-1-ryosuke@ikotaslabs.com/
v1: https://lore.kernel.org/netdev/20261207195516.1108605-1-ryosuke@ikotaslabs.com/

Codex helped identify the original race, implement the change and
test it in local VMs. Codex, Claude and Gemini assisted with drafting
based on the diff, review and test results.

 net/sctp/socket.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/net/sctp/socket.c b/net/sctp/socket.c
index e97eb78e2..c807c5b09 100644
--- a/net/sctp/socket.c
+++ b/net/sctp/socket.c
@@ -2066,9 +2066,9 @@ static int sctp_sendmsg(struct sock *sk, struct msghdr *msg, size_t msg_len)
 
 			asoc = transport->asoc;
 			new = true;
-			/* sctp_sendmsg_to_asoc() may release the socket lock,
-			 * and the new asoc can be peeled off meanwhile.  Hold
-			 * it, and free it on error only if sk still owns it.
+			/* sctp_sendmsg_to_asoc() may drop the socket lock.
+			 * Hold the asoc across the call. Another sender may
+			 * have added it to the endpoint in the meantime.
 			 */
 			sctp_association_hold(asoc);
 		}
@@ -2093,7 +2093,8 @@ static int sctp_sendmsg(struct sock *sk, struct msghdr *msg, size_t msg_len)
 	/* Send msg to the asoc */
 	err = sctp_sendmsg_to_asoc(asoc, msg, msg_len, transport, sinfo);
 	if (new) {
-		if (err < 0 && err != -ESRCH && asoc->base.sk == sk)
+		if (err < 0 && asoc->base.sk == sk && !asoc->base.dead &&
+		    list_empty(&asoc->asocs))
 			sctp_association_free(asoc);
 		sctp_association_put(asoc);
 	}
