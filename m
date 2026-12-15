Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341407;
	b=ejJiTKFiM6AwuXdG/xhiO/6efOvnanaaopRFJBS6acLQfrkH9iAP8pMROjgjz9M7uvWD
	 jjUzGBGm0esWGdtvVa+BLvPLQYRoNxwyafwqYjf1KCsQlFatQcmgRXEmido8uz+B6Ey9b
	 qjZWuxWZ7Lq++DeXkCG5vh1LZLfyh7r2nYJULkbuFKBkqsiuIB/479+b3d5quMBIVuhc0
	 MllB3YkqUfi3aimJgzcd/BZFD9MRDeumCLutSlh61a7c6HfxG9qC57nc6Ra8n2TAA3HXe
	 /x5z53VjGOzs95aWVZfZJHYHFEtn3Buu6HwBwU24Wji6XG4Ky6tGrQyM/wmO3mmpS4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341407;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=bC0jFISxZfql0rbGhpvU1QOWbpl5QjC1ek5E3AIEXBU=;
	b=zwupRFdemlpK/5PYKLZ8OgtB7JGE9bBGVxeMb1YKpxIHwISN373cyuLI4BCliGttDa3k
	 NuGE+xIcfe/31D/4UvjGH+OtQVHXCjDjR4dJizn0rRsnR1ACbN5Bs+phh6cRRAlEWqzsk
	 HzgggQxqGp3fOOWN0B1vpxyiJJCbTpK5SA89s5vlgvU5fqIN6Qv1Dkz46b8QecEe7H37i
	 Ax/bN85eXxF/TcFMACwQalLVwBzL3BHXIoBY7CK0uvQ78Me6yl0EAgV2scquvyMf7Q8no
	 xTGwzA9uT59TEkOnjupABjf5quNXqd3pSrZU13+TGwezArD34Ge1hcAfLoxTj1nsAuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gclr8x82;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2222606A32C
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 13:30:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2222606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gclr8x82
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b8b7bc139fso323238a91.0
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 05:30:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797341406; x=1797946206; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bC0jFISxZfql0rbGhpvU1QOWbpl5QjC1ek5E3AIEXBU=;
        b=gclr8x82bqO2Zs5oyQNdciv0OcMfhDKva9IYXoT0a7VQC2HiuniHgDg7YtuhEd0vGy
         N/zVlzKVoAODdE3mtnTq6DnZ0utf90bckfmdN0Hu19C88EwtlByGLO6G2vre8jEqYaAb
         w7tbWmxNl9CbAypkl9Bb+cvvL/c4h3TDn41t8TXq2umQI0utk9TpBWFk0qb7RHyEopfC
         h26Nmkfl2f88zOqeUPWgSsGZJLqWFjkQA9qWPVthpMBE2aOTtcQH4aR4zInHKjsoUSU0
         4aBTuLPw0cXrutUj5p0+9eWzL6yyAKo5mnOVwNNPjJGhRP3Xc6YFWRnjt04gCZ02c7u1
         6xhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797341406; x=1797946206;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bC0jFISxZfql0rbGhpvU1QOWbpl5QjC1ek5E3AIEXBU=;
        b=0jRaHM6d5SpbN7l1CMXEj2Dzh7xQFnv4aJR7aCyZptIDg2zQ12GibYN9pIR1+rYuLX
         I7YczyfER9vIfDusmDUFrqMiQE+ATr9n6EMs395LbWW+pMhYRI3qIJYY3Uk/z4JTXe4G
         NN7nHcPM//MyB/F8Y/teL9en40u6qx5PDMwYdeGtmDhaHL7BXsflZvLZJ6o6WJwnf+uY
         i8PaES1i2BK8qQirVB8IhYaz8S6A1alT4WF3mBgHChotddC/XR7BmcBKuxujMooHMgID
         +yaODE82UM7oKXPNpE1lSvMpu7/X/bmBi0GE8S3Lt/LZZP9y0DS3ja/NLZ90kJJF96+E
         Lflw==
X-Gm-Message-State: AB4q+uFpw4W/UWSJ7a/b9+MAgICu3pmdgP7H1fnYfvNk9pS0Wjfp1mC1
	dEXBoMnVO6EjJ34T1Xj7nDexWvKEkwkn4pRhbDXKBSudRz5LK2e9Vce3sING
X-Gm-Gg: AZFdTZd9/wVgFDoTLu6hEu5kCnukTgBoTJ97nnwhVQwu+53R03V0D2CIcvCk7c8S5TZ
	WUkVsQqITA0NmWXln4erHmWXQ0dcYb22IVhcci1KchbB4TD533413/TJdwRSpjsqePccaMAhx6L
	27u/VfK82OELu9plPCJ0WlFHZMk5C74nbCrqKzpNpaHjtft9hNm0eXDcwg3Q7iZZsKwRnzsbtK7
	/PRGkGruV+GFRzIUHrBCKY7OAAWgFyojMYrhwTbkRNhmhyCaXXWfHrh9+anUYtJRCWTcSKdjuG4
	zL7CzYwPpSCLFhNSN0mOJbolQapEN8mVPRjFkbR/CsziTKVcsadGGwSw/zEfPqD9Rx+1MunJi15
	VF8F4th/OUcYvsqQgKrRiuuGBP5UQ/HQlCXZU3zPx9z08PfilljexWBpogYYJu84dPWqHcQUlLP
	QsNR5xzcnmrcuFS8KgF4UP34xVihDYRntOOlbj4hRtdaNZTyDXZdv24xcI15QUJE2e26mZ7x5vJ
	OODcDKUGYNRzCRo9pzVjzk9w9PzzYyNnhxXCSIlwx5FgUWYHiujfyw2gP+/wVxEEMsVsNqhkIt7
	tSQMVcRUiMrVKKPDN3smXLKo8Av6evMxJeptvwLuh/HX5TZHYmK8QDp/Z0MBLniekyjl8xW9CgE
	SPvOrTVpqPuZj
X-Received: by 2002:a17:90b:2e52:b0:3a4:ca46:840f with SMTP id 98e67ed59e1d1-3b931af3619mr2058540a91.8.1797341405819;
        Tue, 15 Dec 2026 05:30:05 -0800 (PST)
Received: from MalHyuk.localdomain ([211.201.32.99])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934a153aasm4478002a91.1.2026.12.15.05.30.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:30:05 -0800 (PST)
From: "Jonghyuk Kim(MalHyuk)" <malhyuk97@gmail.com>
To: netdev@vger.kernel.org
Cc: willemdebruijn.kernel@gmail.com,
	davem@davemloft.net,
	dsahern@kernel.org,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org
Subject: [PATCH net v2] udp: restore the network header before the encap error handlers
Date: Tue, 15 Dec 2026 22:29:59 +0900
Message-ID: <20261215132959.950952-1-malhyuk97@gmail.com>
X-Mailer: git-send-email 2.43.0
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

From: JongHyuk Kim(MalHyuk) <malhyuk97@gmail.com>

__udp4_lib_err_encap() handles ICMP errors for UDP tunnels. It points
the network header at the IPv4 header quoted in the ICMP payload and the
transport header at the UDP header behind it, so the encap_err_lookup()
callbacks can match the tunnel on the quoted packet. Both stay there
across __udp4_lib_err_encap_no_sk(), where the FOU/GUE error handler
runs.

gue_err() dispatches to the inner protocol's err_handler via
inet_protos[]. For IPPROTO_ICMP that is icmp_err(), which calls
ping_err() once the byte it reads as the ICMP type (here the first byte
of the quoted UDP source port) is not ICMP_ECHOREPLY. ping_err() then
queues a clone on the ping socket error queue with ip_icmp_error(), so
the chain is gue_err() -> icmp_err() -> ping_err() -> ip_icmp_error().

Those handlers are otherwise reached from icmp_socket_deliver(), where
ip_hdr() is the received ICMP packet and IPCB(skb)->opt describes that
same packet. On the tunnel path the option offsets still describe the
ICMP packet while the network header has been moved to the quoted one.
The clone keeps the stale IPCB, so on recvmsg(MSG_ERRQUEUE):

  - IP_RETOPTS runs __ip_options_echo(), which applies the ICMP packet's
    srr/rr/ts offsets to the quoted header and copies an option length
    read from there into the 40-byte optbuf on the stack in
    ip_cmsg_recv_offset(). The length byte comes from the sender, so up
    to 255 bytes are written past the buffer:

      BUG: KASAN: stack-out-of-bounds in __ip_options_echo
      Write of size 255

    and on a non-KASAN build "stack-protector: Kernel stack is corrupted
    in: ip_cmsg_recv_offset". An unprivileged task can reach this over
    lo once fou is built in and ping sockets are allowed.

  - IP_RECVOPTS runs ip_cmsg_recv_opts(), which copies the ICMP packet's
    optlen bytes from just past the quoted header.

gue_err() works off the transport header and does not read ip_hdr(),
and only the encap_err_lookup() callbacks need the network header on the
quoted packet. Put the network header back before
__udp4_lib_err_encap_no_sk() so ip_hdr() and IPCB(skb)->opt describe the
ICMP packet again, as on the plain ICMP path. The error handlers and the
queued clone then see a consistent header, and the echoed options are
the ICMP packet's own instead of an out-of-bounds read of the quoted
one.

Fixes: a36e185e8c85 ("udp: Handle ICMP errors for tunnels with same destination port on both endpoints")
Signed-off-by: JongHyuk Kim(MalHyuk) <malhyuk97@gmail.com>
---
v2: Fix the mismatch at the root instead of clearing the options, as
    suggested on review: restore the network header before the encap
    error handlers run rather than saving, zeroing and restoring
    IPCB(skb)->opt. This also closes the IP_RECVOPTS consumer and stops
    the handlers reading the quoted header. Corrected the call chain in
    the commit message and mentioned the IP_RECVOPTS case.
    v1: https://lore.kernel.org/netdev/20261211115456.3306831-1-malhyuk97@gmail.com/

 net/ipv4/udp.c | 11 ++++++++--
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/net/ipv4/udp.c b/net/ipv4/udp.c
--- a/net/ipv4/udp.c
+++ b/net/ipv4/udp.c
@@ -752,12 +752,21 @@ static struct sock *__udp4_lib_err_encap(struct net *net,
 			sk = NULL;
 	}
 
 out:
+	/* __udp4_lib_err_encap_no_sk() runs the FOU/GUE error handler, which
+	 * dispatches to the inner protocol's err_handler. Those handlers are
+	 * otherwise reached from icmp_socket_deliver() with ip_hdr() on the
+	 * received ICMP packet, and several of them read it. Only the
+	 * encap_err_lookup() callbacks above need the network header on the
+	 * quoted packet, so put it back before the dispatch; gue_err() works
+	 * off the transport header, restored afterwards.
+	 */
+	skb_set_network_header(skb, network_offset);
+
 	if (!sk)
 		sk = ERR_PTR(__udp4_lib_err_encap_no_sk(skb, info));
 
 	skb_set_transport_header(skb, transport_offset);
-	skb_set_network_header(skb, network_offset);
 
 	return sk;
 }
-- 
2.43.0
