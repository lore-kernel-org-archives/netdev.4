Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349061;
	b=IQ8mlmyBYudNunzpDE90z3NLT/yOiy6SX1dl6HWf/klDOnw/EHZN3b15Wp9h6T0zwOGJ
	 1rubVjB2e+/+CURUyZ2K+0lUNSZGYTybhutbHfUm0gknTzrwWGf5fONDNmZIbW1qCPWkE
	 1PcNMWmza2O8d/kPSgfibHrEA6P6UKfuurRsMRt/Yj/Sdbo0gvqGsD9wk1KC1A4JY30bo
	 i4h3CXUOwGJ2WncrfQpC3+XoO9ecjdEx/Ov18KnW0dsnVLSfYnb/nWf6DBfYzUTOZF2cJ
	 TvVcUToBy9ALtOGN7Ye0UxqnbtUvUKqc5VTkfC/3qG29ojfi31z6UdQ85KOZos2XQPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349061;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=21THtDQUPW6H9N/tG5D9ctuK4LBvb1G4FzPc/hrwQxo=;
	b=U6eeJ9rcsIYJpyOvrxNsCTTlDZBehIQ6xz/xYhCkQeCAa7GvwYcemp7TkwHiPGdxudb5
	 Qefu2BQSFSHZr5HVHREg34CI23K9ugfgcdBG04p37PkKgsedndJf3kdLOWTiUfQ3r1GZT
	 4o6GhDcvYXN5ijZBkM1RTVGoFiTZtovqpP/5M292en86PyIPkqTIq6DoNoc7lfa9pS+Fl
	 xeml/1qpk1kCgioDaqDoHxPWY7PohkGoXKTs3kbMerSjmOTmxN5tCQDCaLxmys6IHvv2l
	 I7Rf4hn4v1ZvSEry1WskTGIO5X9Vi49YDuRKzp2mwvOGo+nickvMxqC7YTAJ7KUVQpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kvvNqelU;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B245E606A31D
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 15:37:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B245E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kvvNqelU
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38a2dca7d39so1361991eec.0
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 07:37:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797349060; x=1797953860; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=21THtDQUPW6H9N/tG5D9ctuK4LBvb1G4FzPc/hrwQxo=;
        b=kvvNqelU4Bq9pqJuKBk7KDoxkzTcEoQux9fJcZoqfiQWX7sqhGa17Hntvg+NlMWFyZ
         bV1YCxEiMgEz42dorhGbyI6r/51ADpJgZkEYz4LJM7SmTtjI7V+x9IkkOH268VyOiMU4
         YK3BGsa6FMVV86PftA3gsZ/0wQPF+Voieqgz48Fw93zxlFgOcf8mz55vWst3+mJG3if0
         VJoesjAhTgWOmZwwOlxpBmecFBgyKMR2pnZPoH22dOiRonVJzlYA4NW7JvTvyKOTV3IQ
         Xu8Ik3jHMscqQxSQHOkKfxny8ERChXVXPdcR9iExXpMHcoMOXAtO9dv/cZLRfpTG6fLj
         h1DQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797349060; x=1797953860;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=21THtDQUPW6H9N/tG5D9ctuK4LBvb1G4FzPc/hrwQxo=;
        b=qzZyw1cN5abIejr1y8LNbHjYDV47Ok/s6S5NuJTgEIRoo6UsPNc+0kzaIzY2xkN96W
         aYUZcMhuctW3FBLPpQbW0nk1XY3iwBf1UJ6xIvoRSPHUwnUAusF4kqNYwDapn628kAt8
         pgxaWGSl9GNK5f0+MDAreFnQMouDqphTCUcPI1yC/BKcxZT60ZT2afPKpjV8EWxklUWy
         /Q0MT2vSbzY0vffAkj9VKM1Hczn3md8aHni1p/gKdMM7/PSN2s+9RcmZM16zxAUaZ3rl
         oH/g9Z8Xp7An9jJXNZrWgp5NVIwhc/0HalehlkMKYdVWwHoRqRjBZag9hGoYQst3VCth
         Rdfg==
X-Gm-Message-State: AB4q+uFZr/eNp2P2uMjzCD8kE17jsp+mI7P1jgCFHtGaPWtLmFm4jGPh
	9dA7aJ6ZWiSq9yCu75Q3uxfARGM8eDEgGTFg93ND1+bM2UwZny9ckajM9PUJ
X-Gm-Gg: AZFdTZeYcHXxYRlbtUyI9eL3TE2nZhG0t887lC7dbjTtXXeG8y6zoJI+ohxFVwMoTfE
	Iv0TWjgD+P3oSd6D17mlUEREKqD7KffC5OmhVwrqZkiN6jLjcrjEuKeo2pV4cS4C6D+r7wHq/oa
	zZ9LzwEFcaomGWaueD34O5tNa4+fh96eD5gCSaITJpPSgVYssZpRQs6kttAAP2w/R4HXcBdkStY
	OpeSaigrqyJPi3/vOHDuMpHkAtCmZCpMgC/izJwLlyHFGVoJ6djvRtVtleMQD4Sq/ejJOHR3pEX
	NGNGZZYJBcGo/6GbkgaavKlBj4fN3bmEV0q8BODAYybQ47g6hwVLQLPDO9W+7hpHRG9O7drqSjF
	gaotI06x2jSOF88CvNmdWM/ZEpRL5WUVGey1CgXH4N1Xs8E2as5PqwYEh27DUqPqtK8t59s6rtD
	PY+wAv5oxreoKjqxdlkd7OM3hreIsMpn2QK65MmMit5Q1RGItAEykPfKPQVQOGn6IrRZZvkannG
	o3qx1EtZk8LgyfQ6rTgYLb0DSc3REqywDbmW2wuol9XjzGJ6TDjgF9/74YS7fafg/X5ztYD78E7
	dIUHee/46QUGDWX9T/CTe5iy0E0fN3Fl9z+9OoLmqUycJBwThTU1EsmWqogLsD7KmtufKc3EEE8
	7cO4XNsuwEYOc
X-Received: by 2002:a05:7300:df04:b0:38a:5213:fe8d with SMTP id 5a478bee46e88-38a52140052mr49100eec.20.1797349059531;
        Tue, 15 Dec 2026 07:37:39 -0800 (PST)
Received: from MalHyuk.localdomain ([211.201.32.99])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a4bf343b5sm1885601eec.15.2026.12.15.07.37.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:37:38 -0800 (PST)
From: "Jonghyuk Kim(MalHyuk)" <malhyuk97@gmail.com>
To: netdev@vger.kernel.org
Cc: willemdebruijn.kernel@gmail.com,
	davem@davemloft.net,
	dsahern@kernel.org,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org
Subject: [PATCH net v3] udp: restore the network header before the encap error handlers
Date: Wed, 16 Dec 2026 00:37:33 +0900
Message-ID: <20261215153733.1103405-1-malhyuk97@gmail.com>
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

Found during static analysis of the callers that hand a stale
IPCB(skb)->opt to __ip_options_echo().

Fixes: a36e185e8c85 ("udp: Handle ICMP errors for tunnels with same destination port on both endpoints")
Signed-off-by: JongHyuk Kim(MalHyuk) <malhyuk97@gmail.com>
---
v3: Note in the commit message how the bug was found, as the checkpatch
    bot asked.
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
