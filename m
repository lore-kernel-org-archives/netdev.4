Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797097351;
	b=tAIrhPcHki+/4+wm4nfnWqg5GFjSKeeRMmq0/0/EiO/o1uJb8oRkuWV63NNGO3r1PXps
	 s7Oa8elMVlGjgo16e/X+8IZnDN4heyUx3zCHhP54usqJg2citF7gHjnWDRLXKnmlDPXj9
	 pEJ9DvwhWtV62M8jxyzeH1cS08BXDQymIfu/LQaaOZyi66d+uiRk0Te/ZSIt5kteEaRLn
	 6Ezu+ptgeF+xDk5jWUoSiIGDbBdLJbaGg+zMCcw6VLQUIA+Q5I9r/09DWqVUscUOob7NX
	 mFv2ET/UFJyEpdIVmR1Pw2FBeSDmZANA144rui7U/Szf3ivcfGZYUVSelegxIURx97Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797097351;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EX/WqpQrVB1Nm98UCQNZy/u1tATSumFd9/PqADPMBJg=;
	b=XRfVczvzaAnzroM6Q4Y4DtqkE49Dy0h1sLDCsNYwQxIzuyxJ7wj69A0dFvh5CKKQ7Krl
	 SAkUPZUTrVFmri9JEwGoMmFXJPN+7PxWCuvVNjxZfxUepDB6quQigY3LcLpCfUhN6KBL4
	 ZltKQLjWUnRYrRX4WHwg+PUvj2AlerC4Kv1aWWytzyQo4tNFWm5IX7E3cWEzzp80wAqTW
	 +owXGqeSgEl/4ZqStVN0UHLJjNjajDifwP0Cib9B8YYAXTwXpucAcK5SHYwRME0/9N+Tw
	 eg8J2BmrUbZGglbVeZA+XQqzoGRAX5j5PpItbgpmdeMqCTlgj+6HU8Zcbu7dGiDiqyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="mpIr0/kE";
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5091C606A31A
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 17:42:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5091C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mpIr0/kE
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f0634667aaso9012315ad.0
        for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 09:42:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797097351; x=1797702151; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EX/WqpQrVB1Nm98UCQNZy/u1tATSumFd9/PqADPMBJg=;
        b=mpIr0/kEN1GRTlxSmjNtBQ6/Ftb+nRaZcf/vZGV+8aT0VBy9zvkBpuSHZzTNPEY0gG
         JnIr10Wo3mV/7G2brmBpEOTZZ7HEaj5MxOAtfV5v4oS4tkfmnz97lOqFhRptdF79/HqY
         BM82lemz+MSivRI1JUk1XymO5N+1bWXpXvKdqllXutfCYghE3YzsObY8L1qopevUdDVs
         7iT6lp63WWCGT/ofZstvY7Nmt1RcxlDRKIfyZJog9E/uAeIn5Fp6W1ZFidpOWS123p5z
         Vq+k4Cpx5Bfj7Prljm1J2oCRRScyiQ78/t7meeadukjRtzMYtm1nnBeBZjvVKsEsxlOJ
         QLuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797097351; x=1797702151;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EX/WqpQrVB1Nm98UCQNZy/u1tATSumFd9/PqADPMBJg=;
        b=01CCNq1AIPKK657S/OcdKZFK8xIa4x1XZ5KcQc528wxsho0QkzfhpZ93tXvwqWuui0
         8kIWm0paEtLJpo8c/nI9/Xhe9kYSm9aZ7dTahe73zGJ7rg6JRHzNYC3JXtsmZm7J81yY
         9TnfOPf4pkNYiQIF/acY27cQGDPMtFE5+FHqelVboNuZfILFIRP9auBkfYWm9XqlELX8
         LKNyPN2hKLsUd0iuZ0DmCvip/Lgy4LfsPrPGtsgJY6oTey8FTcyT1Ks+kCO+kjNICO4o
         DF/pGRTHj3IqwR1Be/5icdDzpoJn/zN/aO0eyMZCkMfd611l6CrLafcJEP5HEjEOQruq
         10bg==
X-Forwarded-Encrypted: i=1; AL+hErHg4JvZYjyJ7uqC+fxJ6agK+W7aUgs2kYLU6kCbtPoiJsfK35P9+xpBekPvMtd/7vEhqQ4AJcs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFzXZF1J5DEcX1z3ILXqILDGPAqxnCwp95Q3mri5zEtM6KD7TTo
	eujz5HwnxbsS0Po/iYinty3Yh8HxEtwzK4OPNtjCwzJ60ad6hbsfhri7
X-Gm-Gg: AZFdTZdLGtJvugD5c1CHIw6ChCx/8hyVDkuGEgsvuzdV9LbF4fY9yECpgJNSDqnLV62
	ObCuDhzkvQkuYicCruyvb8egMpgrIf7Hax3Ckx5SDGhIhiGwa8SQrVXrlwEZSX/5GxDgg6yAGSO
	6LrrhPNwzOMZP/GU59NaDVQyZFK7YsH+v2rHpJTeM/a8nSJVfeQrsfux9LqBXwgy4UoEDq3qogx
	NQ0BNOs+YzFH0noTZ3Ic23zkRlQb9h7/JXE708vsmYzb6qTPJX60Z3ChluTRrBjk2oYcVZrJH9X
	jMb7j18wR92+PDVLCW4e0H6KnBE4juWf5lm1RCdzp1RCQUkc0V4Is8sN996KEQyFL1q8UlMll04
	rNQohyJWySoz53YZcqOUboe2ItaeUWpH1ox/4iM4bqsdPHukYpGFGejMzkzSER1Cxapnjgin813
	AVfZYdIXaZzDGJHP3QQm9KUYYp3GO5N/qhXJJtVo4NP1d9taHHmPXqnsYNzGTrk6AW5RUtUK9UU
	HF0k0dOKlkQDpgZdce2vYD1qcmqTzaE3EE/SDn2RTl4R5sJKaIJLXplSmSydqDwz/Qpm9jLw3GL
	1PbIIKPE3Wlqw331JlQGpIVkF22tzccNjzD0LE0a96TjpX0b/hl9hlkTB2YyHlrYGjuV8W+3EJ5
	nVPNpJg0sGMjoOVyyJHkwC3piKWyW09Lzl6wAl8gmUQlcv4zvBuYsOL1QlyDh9w==
X-Received: by 2002:a17:902:db04:b0:2e9:5e06:3345 with SMTP id d9443c01a7336-2f49a802b2dmr19059405ad.2.1797097350554;
        Sat, 12 Dec 2026 09:42:30 -0800 (PST)
Received: from localhost.localdomain ([42.119.84.11])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b7044fsm6224725ad.43.2026.12.12.09.42.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 09:42:30 -0800 (PST)
From: Lee Seong Hyeon <ihopenre@gmail.com>
To: dhowells@redhat.com,
	marc.dionne@auristor.com
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	willemb@google.com,
	netdev@vger.kernel.org,
	linux-afs@lists.infradead.org
Subject: [PATCH net RESEND 2/4] rxrpc: Fix call not being disconnected after being aborted in recvmsg
Date: Sun, 13 Dec 2026 00:41:28 +0700
Message-ID: <20261212174130.138-3-ihopenre@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.3
In-Reply-To: <20261212174130.138-1-ihopenre@gmail.com>
References: <20261212174130.138-1-ihopenre@gmail.com>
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

If a received DATA packet fails verification, the security class aborts
the call with rxrpc_abort_eproto() from rxrpc_verify_data(), which runs in
the context of recvmsg() or rxrpc_kernel_recv_data() rather than in the
I/O thread.  This completes the call and sends an ABORT, but nothing
tells the I/O thread, which is the only place calls are now disconnected.

The completed call therefore stays attached to its connection channel
until one of its timers happens to fire.  Closing the socket does not
help as rxrpc_propose_abort() ignores calls that are already complete.
In the meantime the channel cannot be reused and, if the last socket
using the local endpoint is closed, the connection is still in use when
the endpoint is destroyed:

  rxrpc: AF_RXRPC: Leaked client conn ffff888003b86800 {5}
  kernel BUG at net/rxrpc/conn_client.c:64!
  RIP: rxrpc_purge_client_connections
  Call Trace:
   rxrpc_destroy_local
   rxrpc_io_thread

Any peer that a client using rxkad or RxGK talks to can cause this by
replying with a DATA packet that does not verify.

Fix this by poking the call from rxrpc_verify_data() if it got completed
so that the I/O thread disconnects it.

The bug was found and this fix was written and tested with the help of an
AI coding assistant (Claude).

Fixes: 03fc55adf876 ("rxrpc: Only disconnect calls in the I/O thread")
Cc: stable@vger.kernel.org
Signed-off-by: Lee Seong Hyeon <ihopenre@gmail.com>
---
 net/rxrpc/recvmsg.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/net/rxrpc/recvmsg.c b/net/rxrpc/recvmsg.c
index 0c960f13b5fc..fe46d4a39f43 100644
--- a/net/rxrpc/recvmsg.c
+++ b/net/rxrpc/recvmsg.c
@@ -191,6 +191,11 @@ static int rxrpc_verify_data(struct rxrpc_call *call, struct sk_buff *skb)
 	call->rx_dec_bsize = 0;
 	call->rx_dec_offset = 0;
 	call->rx_dec_len = 0;
+	/* If the security class aborted the call, we did that outside of the
+	 * I/O thread, so get the I/O thread to disconnect the call.
+	 */
+	if (rxrpc_call_is_complete(call))
+		rxrpc_poke_call(call, rxrpc_call_poke_abort);
 	return ret;
 }
 
-- 
2.53.0

