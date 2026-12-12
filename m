Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797097249;
	b=cEhIkJvaAVR3jR6FIyxrFDmfieE/LbMJ7a+DvJsIGkWHsB/Iaux2bKOLbFQpus7gVXuv
	 bkyY1Sx8lR6hSQXog2iSiYDFjSqCwKGKANXz7MZjeilmejK0PEzbm/rJPYpkpZcycMVZy
	 7dtKGE97wZx8uX8QlLqQUK63a3iqJ/W2QMCxnELek16z08hT4tCzMkb7D+ME/fKnC6mhZ
	 0M+A9sMjk4w9zt79PKzcUWFFjVOMGN6bRPeUTBeg4z8EOBISvEdv/Ac3Jwaj5J8J5bapO
	 gqI4oHkYFTyJqwncKx66Qd7vKpAI+9Gb8DrH5oLTzUXauS+d5jU+dkghLCBb6NfBdrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797097249;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3mgBr3gVjjo1FnCVmBfARS3kFmY4zIN7zuee16nI9yE=;
	b=csmCUKPItEs8JQ0DNfrZPRfKWi/oBM+njRtML/MXwfWHBUwn9FME7WOcVtvdg57HOIlq
	 yfw0tT2rhYOUiwiCTY8aIx6l0lpT5WjuqdFKNhm39d6OnaO3gO2tosVK8c3VQ6whmjktY
	 DW0rORhE+r7KGb/SrrtH7OPlVpaig+ZOLfNyoLrDnk4UA9MlLX6LQyz8cN44+3NJu/rnr
	 AXKfmuaFYXAs5J9tCC2Ib/qYXXWoK5H0+L7+KiP1JnR7dnDkD5Dh/JdYsU7KTx/Z/64iZ
	 q/8wFczrqrkCzNygrCGjhXY17Pk07pdLVbkTBk/AHuko/D3xIGgbPmfnV7po3j3wtbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SiKHhXT8;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71468606A327
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 17:40:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71468606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SiKHhXT8
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b532dfb874so1262640a91.3
        for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 09:40:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797097249; x=1797702049; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3mgBr3gVjjo1FnCVmBfARS3kFmY4zIN7zuee16nI9yE=;
        b=SiKHhXT84UO5I1lCAQmPW4NOOx5VbiQvgQ5/YxrcPCM44vqrOT34ZmdcLnyprXkU9M
         IyNzT3+toqX1d8k5EDGByDIL5PKX1j5BFY7QpBTSSJ5OEtSJcIFFDfmdg8ye64TX3PLv
         eXlHYvPMLMQnWWwiIkWXdNj6JPfGJPhwz0y7N2lqO/Vw1E3pjfXk2WpwMXFyTQpOzN/T
         W2v9KvAD/FTHim6sGucTXIzLRRUaShGESP322HmDWPz+NhqM2cuCQecEOaoUkX56db80
         8inbC6StrIZXqEZ4BLCsrNJXYza0vKjKNQLB4z1xh+U28kSmOfodRCiQtDRUNulhOkYL
         CR0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797097249; x=1797702049;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3mgBr3gVjjo1FnCVmBfARS3kFmY4zIN7zuee16nI9yE=;
        b=M6TS6CfSiAao1wdJlOC7N8LMc8Y9AddcEO0VA1LJnFU0TIWPi9M4DZ7gGhAtzVYfoi
         apjXkgB/gUxJxRCh9X8d4zS7o4p7iKzeAzTCrFYyRgunjxHSlNdQGbGV9h++oLoqaXqK
         VFt+TssQkbYp92tJmS//+CH6o8+GYv4G3+nN0fMxemw7y5TnEn/QhdHZQbGwPKY7hcvK
         ZdrPKHg4CMg/thcZLrEezVj8+mIiNYmJ/GI1pA/8c/YsUeCKuQvP+QAQz4bFAnlV03jI
         w2dnK+n+OVkKC8cJbaBjjCALBLF2WUa5TRTeyG+sQ7fgb+nz6ZFMZDud4yw8WRlHdJfW
         iGhw==
X-Forwarded-Encrypted: i=1; AL+hErGDi/eWPROAci76FwUTYyJhvnfPMpFPREUNAjCTLQ6zXftfQLFocQebabFyMeQAn9ZwAnGmFg0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFgWsOSY3gLmm3E071K6wKm36CHfcs7oqFCuA4Hdz/5Pcep6/d/
	mYMKzhOWxHIy1T2LOI/IO0KSaYultKFiwBEAz4UKoyG3XBkFao1NPU0/
X-Gm-Gg: AZFdTZeerBGy1D1YQRiqbMeRp2vkfQOBp9vnofipOoM1EF0jRwVq6pemFSrw1FBbQ7o
	ZE+lZzZ82IvVkJHggRiZoNwMf6NFn3eCHiTex8knCBB3DTIAFRrvsoRZCSDpGKSMwg6Xo5+Tcyb
	TD5Da7PgbDAaoQdO13NL4Aurfpd56zzPxRhYCqSCh2xKizj8SD9wjfWaSIu9JoM/qA7/avLioJo
	xYBYfUfb96ketPw4zvuPgeRgFApoKSviba01Vm83LODNIGZHYYr6nesfzBUY4QWaY2cdO36QeDT
	3CrF0oGCQQeOt/7m/PwjqKmv80fAcIzaQcEXIkpux8SUQWU7CjN4dcxgHRu4lfEnIQ17JBRRD1E
	3pwNOedIg8X4te4TE+trVmEfRdVmFEO3sKQiJlS/Ax7383muXA3XY04Wa+hNmorwOqAzZWLHyXy
	NTtW6WYF1TP27I5p/IgcDoLOxHXQD3T0R8y95mxSxW18luMnUFCYSjPfSycyRbM/ZnINAmwnX6a
	B6b/J6vLizjtTJa/QrnyIAZHsYhif2Tt5XNZevVsGt1lwEnRxxoViAp43P0Kq6q0I3FwOaVNdx4
	xf9WyeQZFNDFzTQ1ep7DW51kQpCeON2th8vT3QZOa3ktOsNqPaQqPYh2LqMoXgLaP5SvwznTASv
	X2z7OyayInVa8HFQU1a0Epk5UWzuPzRiBHbZuZB/GJwy5bHVo/UYN5IqcvMQuOg==
X-Received: by 2002:a17:90b:5544:b0:3b5:35eb:5ea7 with SMTP id 98e67ed59e1d1-3b8e9ff56bemr1062569a91.33.1797097248727;
        Sat, 12 Dec 2026 09:40:48 -0800 (PST)
Received: from localhost.localdomain ([42.119.84.11])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc3cf6f5sm4495211a91.2.2026.12.12.09.40.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 09:40:48 -0800 (PST)
From: Lee Seong Hyeon <ihopenre@gmail.com>
To: alibuda@linux.alibaba.com,
	dust.li@linux.alibaba.com,
	sidraya@linux.ibm.com,
	mjambigi@linux.ibm.com
Cc: tonylu@linux.alibaba.com,
	guwen@linux.alibaba.com,
	wenjia@linux.ibm.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	willemb@google.com,
	netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	linux-s390@vger.kernel.org
Subject: [PATCH net RESEND 1/1] net/smc: check the peer DMB before using it as sndbuf
Date: Sun, 13 Dec 2026 00:40:13 +0700
Message-ID: <20261212174013.106-2-ihopenre@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.3
In-Reply-To: <20261212174013.106-1-ihopenre@gmail.com>
References: <20261212174013.106-1-ihopenre@gmail.com>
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

With a DIBS device that supports nocopy (loopback-ism), smcd_buf_attach()
looks up the DMB named by the token in the peer's CLC accept or confirm
and uses it as sndbuf. sndbuf_desc->len is taken from that DMB, while
peer_rmbe_size is derived from the dmbe_size field of the same CLC
message. Nothing checks that the two agree, or that the token names a
buffer of the peer.

CLC messages travel over TCP, so the sender does not have to be on the
local host. A TCP peer that has seen one CLC proposal of the host (it
carries the loopback-ism GID and the UEIDs) can replay it to an AF_SMC
listener, and send the accept it gets back as confirm with dmbe_size
set to 0. The token then names the server connection's own RMB: the
connection talks to itself, with a sndbuf of 65504 bytes and a
peer_rmbe_size of 16352. The producer cursor wraps at peer_rmbe_size
but is accounted against rmb_desc->len on receive, so bytes_to_rcv and
sndbuf_space grow beyond the buffer, and once the application uses the
socket, recvmsg() and sendmsg() run past the end of the DMB:

  BUG: KASAN: use-after-free in _copy_to_iter+0x180/0x1410
  Read of size 79152 at addr ffff888003940020 by task init/96
  Call Trace:
   _copy_to_iter
   smc_rx_recvmsg
   smc_recvmsg
   sock_recvmsg
   __sys_recvfrom

  BUG: KASAN: use-after-free in _copy_from_iter+0x16c/0x1250
  Write of size 144656 at addr ffff888003940020 by task init/96
  Call Trace:
   _copy_from_iter
   smc_tx_sendmsg
   smc_sendmsg

Refuse the peer DMB if its length is not the one announced in the CLC
message, or if it is the connection's own RMB. A regular peer registers
its DMB with exactly the size it announces, see __smc_buf_create(), so
it is not affected. The callers already handle a failing
smcd_buf_attach().

This issue was found and the fix was drafted with the help of an AI
coding assistant (Claude Code, model claude-mythos-5-2).

Fixes: ae2be35cbed2 ("net/smc: {at|de}tach sndbuf to peer DMB if supported")
Cc: stable@vger.kernel.org
Signed-off-by: Lee Seong Hyeon <ihopenre@gmail.com>
---
 net/smc/smc_core.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/net/smc/smc_core.c b/net/smc/smc_core.c
index a3164201c142..67a6a95593e1 100644
--- a/net/smc/smc_core.c
+++ b/net/smc/smc_core.c
@@ -2640,6 +2640,19 @@ int smcd_buf_attach(struct smc_sock *smc)
 	if (rc)
 		goto free;
 
+	/* The token comes from the peer's CLC message. The DMB it names is
+	 * about to be used as sndbuf with the DMB's real length, while
+	 * peer_rmbe_size was derived from the dmbe_size of the same message.
+	 * Both must describe the same buffer, and it can't be our own RMB.
+	 */
+	if (buf_desc->token == conn->rmb_desc->token ||
+	    buf_desc->len !=
+	    conn->peer_rmbe_size + sizeof(struct smcd_cdc_msg)) {
+		smc_ism_detach_dmb(smcd, peer_token);
+		rc = -EINVAL;
+		goto free;
+	}
+
 	smc->sk.sk_sndbuf = buf_desc->len;
 	buf_desc->cpu_addr =
 		(u8 *)buf_desc->cpu_addr + sizeof(struct smcd_cdc_msg);
-- 
2.53.0

