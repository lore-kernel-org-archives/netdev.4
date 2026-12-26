Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798246556;
	b=OZPl3m4TnlOpC+iEWeUuxBGHr2Y5enItDFh9kSVpdaRNcbcTvA18aqIvXytEs/h3j0KN
	 pZ6LFDbdiYYFWCFl9edgwAmrvk7J59u76/44pia6sqo64v7TIuvnKrofiWDs1pmYkrK+z
	 XBFUDHBO0z00T3kPgkE0m892pLsg12I1ulfSMLrDqBOzerwtBJFhnxx1Hq5LYirg2BEto
	 QghApFOoZ4whNAGi6Bn3Nr04CxhmZm7o/j9y3sfJ0D+ZKroUVfXbNAN6CDliKcOAfr8Qi
	 VrIwrFwn6z10t8OANjuNbVMpxe1hQrYw6f1W2Yb9Dme7GzzQKkUnjCU4kHeCZIWhLYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798246556;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=JTMsUHGqEtDZ+jjgVOJ359Kv6UlDkLLEvuVvjonBSvw=;
	b=vxoCHWOx+T5yan8jeMnTAU9W8BPNOupPkpmw/sz6bLxn26xnPOWAKgtrEegs2VeGtKaa
	 uaMQLq5N/459YnMFDPE+FpwrtNXT+RVwsK5ryJm8iLq/+UigP6lQRQczvz3MyVcmmf4rs
	 EAC0oDz3BjbPIIj12hUskzAPPs68a08IoHm+De/SERGUwmfqYuAaNFogGmBXEDexdemob
	 2YQLeC/ELoqA3TbXDJ56aQjduaZHWFH/GtHGL2NWc9OaBapFV0cHgq2fW4tv7WB4o4C4q
	 D4u36+t58sstvEULzIXLs1AT2HFSfiRaMjlyrxywYIA/YrUaHCygbCYKEoHxYhAp8fA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VLVhBoCO;
	arc=none smtp.remote-ip=209.85.128.171
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64B92606A31A
	for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 00:55:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64B92606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VLVhBoCO
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b921bd4c31so29321117b3.2
        for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 16:55:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798246555; x=1798851355; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JTMsUHGqEtDZ+jjgVOJ359Kv6UlDkLLEvuVvjonBSvw=;
        b=VLVhBoCO2rpDr1AsNBCBkpjBMEuB80/fLYoROkMyR8kHgAUAeRz1XQKs54IWb0BHsM
         4Y9L/E2tAvlLuRGEMzQJIxm/mwSgzDEEKKr2X33GBFV78hB5LBwziDBOMw5DgVnsFkYA
         TOAGwp/5w0mTV6Ao9ZMiYzptearHYKEaOyWjTDA5hxbr9WcJ8PFSEi88gheBbc5geikr
         KoQx7j3SXFHtAzzSMD/70AleyFJ/vuC5xsf6t/HAZIiIvgo7RCqTJVaW8EpgXZYO8cEy
         0LEfYtkE9TonllDBT8LUsV1ykFToRpsZII2Kw0vYM6g1speDS1P59iO1jnTe0OIv7YPy
         27NA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798246555; x=1798851355;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JTMsUHGqEtDZ+jjgVOJ359Kv6UlDkLLEvuVvjonBSvw=;
        b=K8hJqr85R13nhKNKRUmOkIxYSiWEwN+oCmG3Cl+IiikjEiB7Yc/zaE1B+Z19+axcfk
         olDKKGf726QnLRXLt1CTG4r+pqLc1Nic8ucLCGm6VRAlgaPkhvZpRUc3ytDVozIqCs/4
         QIxkxL9oQ0BaPzzQo4GanhH6ZPSqRMmUccvOo1O8vGTw0EuuAVUSnfs8FAE9+KRL0O0C
         n3rYgRA2gOXx9V0Dk/HKphQ/yJJoVFpd6tPWQpJUQUktDob4R9Sc963e1usChw11jCdr
         hF+bic+BP5jhokZDV4+9R+pEYhol0w2tnJ9/74ll2v1rlH3wpUhsTmpq5zxExqdj4bDj
         7/Rw==
X-Gm-Message-State: AB4q+uF15/G4UBMAicRVwAytBKosvCq46r7U+Zvkek4ET/fHsINdiYDe
	x4qTZU9XLpVyBmFdqSlSlcspvoV386mpYNY5aAV6A9JHut9OEzfYcSii3OOl5CEjs5/JTA==
X-Gm-Gg: AZFdTZd05E/wZ0YF2S5ZiTuLwPsT0+2vtHTiDWXjXmgDb5lTFPbFiwUxZOI5JlIsR2S
	C2+CChLVvv2eQn3luMt3L/Cpjx+4gQUHItzMER6gyStf4x1IAD3vEwrv558ye+kKlm7fBRDIuDZ
	fKWHsDe+NTDIrcseUqrqpsLEgxm739ftzvwrd+EIhaAyZkGsOmzE1GJhOVnS6ZN/aRpIgh24bDL
	dXh/cbdZuHjI23Q39GNW30Tpbc0yhgnLtQsiHSaTrJrY3yaOn1oC3B+QfKpAN0b2+Bm5IVGCEtq
	+5kiFJ50mjy89y1c4W+bFRDS6EdW7Giu9/4ffg2d6dYWC5bvRSvC3Oirov0A6cac3hUUajfT8so
	dAR4t6+AUb+5j/syG0Rj1q4ROdjshzN/YxATrGdroJr4u6liNZ7FxgfMlEddg0gZmQVgnDyurB3
	Y3wP8mAnEtwS/vJnKmAAc8ge13B4JTuCYTEDs2v6hEQ43Mk0AgNPGxEOgKRZiTwTjRCbUFQM8al
	7Wrtb4JayuSb0saQh0TaiJn25+bh6thSk4W5lMw0uyRN8b0uiyrA5ijLBh3qBmHZ4Sw4YWGhcca
	sc1dAAJKA0tXAuHTWE7TOzmk4JNQUBTTAqPmsFSIL/HXizps/sE5mJgnudxql0Q+IZsS0ekrzvM
	+ruVd+AvaiFT2
X-Received: by 2002:a05:690c:c6c1:10b0:8b0:d785:b850 with SMTP id 00721157ae682-8b91928357bmr28786847b3.29.1798246555273;
        Fri, 25 Dec 2026 16:55:55 -0800 (PST)
Received: from VPN-156-211.vpn.usf.edu ([131.247.244.156])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2e84891sm94713647b3.16.2026.12.25.16.55.51
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 25 Dec 2026 16:55:54 -0800 (PST)
From: Juan Agustin Niccolini <juanagusnicco@gmail.com>
To: netdev@vger.kernel.org
Cc: edumazet@kernel.org,
	ncardwell@google.com,
	kuniyu@google.com,
	davem@davemloft.net,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	chia-yu.chang@nokia-bell-labs.com,
	Juan Agustin Niccolini <juanagusnicco@gmail.com>
Subject: [PATCH net] tcp: challenge ACK for SYN in SYN-RECEIVED
Date: Fri, 25 Dec 2026 19:55:47 -0500
Message-ID: <20261226005547.52121-1-juanagusnicco@gmail.com>
X-Mailer: git-send-email 2.53.0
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

TCP can queue a child without waking up the listener. If the last packet
of the handshake is a SYN|ACK that starts at the client's initial
sequence number and carries data or a FIN, tcp_check_req() ignores the
SYN flag, while the child drops any packet that has it. These children
stay in the accept queue. Once it is full, new SYNs are dropped and
nothing wakes up the listener.

Fix this by making tcp_check_req() answer such a packet with a challenge
ACK, before the child is created. Also, increment the counter for SYN
challenge packets, so they are still counted.

Fixes: 0c24604b68fc ("tcp: implement RFC 5961 4.2")
Cc: stable@vger.kernel.org
Signed-off-by: Juan Agustin Niccolini <juanagusnicco@gmail.com>
---
I left the drop reason unset because tcp_check_req() can't set one in
6.1, 6.6 and 6.12, so setting it would break the build there. The RST
check above it doesn't set one either.

I tested it on net c7e9456f54e0. The patch fixes it.

The patch applies to all supported stable branches.

I found the bug during an LLM-based audit.

 net/ipv4/tcp_minisocks.c | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/net/ipv4/tcp_minisocks.c b/net/ipv4/tcp_minisocks.c
index f2d0836ddb6c..2cc8a27ea89e 100644
--- a/net/ipv4/tcp_minisocks.c
+++ b/net/ipv4/tcp_minisocks.c
@@ -810,8 +810,8 @@ struct sock *tcp_check_req(struct sock *sk, struct sk_buff *skb,
 		B: sends SYN|ACK, seq=7, ack_seq=8
 
 	   So we are now A eating this SYN|ACK, ACK test passes.  So
-	   does sequence test, SYN is truncated, and thus we consider
-	   it a bare ACK.
+	   we go on to the sequence test, which fails, so we drop it and send
+	   an ACK.  B does the same, and each end then gets a bare ACK.
 
 	   If icsk->icsk_accept_queue.rskq_defer_accept, we silently drop this
 	   bare ACK.  Otherwise, we create an established connection.  Both
@@ -874,12 +874,6 @@ struct sock *tcp_check_req(struct sock *sk, struct sk_buff *skb,
 
 	/* In sequence, PAWS is OK. */
 
-	if (TCP_SKB_CB(skb)->seq == tcp_rsk(req)->rcv_isn) {
-		/* Truncate SYN, it is out of window starting
-		   at tcp_rsk(req)->rcv_isn + 1. */
-		flg &= ~TCP_FLAG_SYN;
-	}
-
 	/* RFC 5961 section 3.2, as clarified by RFC 9293 section
 	 * 3.10.7.4, requires a challenge ACK for a non-exact
 	 * in-window RST in SYN-RECEIVED.
@@ -890,6 +884,13 @@ struct sock *tcp_check_req(struct sock *sk, struct sk_buff *skb,
 		return NULL;
 	}
 
+	if ((flg & TCP_FLAG_SYN) &&
+	    TCP_SKB_CB(skb)->seq == tcp_rsk(req)->rcv_isn) {
+		NET_INC_STATS(sock_net(sk), LINUX_MIB_TCPSYNCHALLENGE);
+		tcp_reqsk_send_challenge_ack(sk, skb, req);
+		return NULL;
+	}
+
 	/* RFC793: "second check the RST bit" and
 	 *	   "fourth, check the SYN bit"
 	 */
-- 
2.53.0

