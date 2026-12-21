Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797877591;
	b=f6gwtMoIir1JRNHDS+OWlqvEOg4s04F1DrHtwHOpi1cOTtdTN1nCSGUezB6dt6Ag8jCi
	 byUmgI1rs+0Ul1xLPr/uNJUrIdg4B3vy20hL9lIgwKXOcjJCK/acmKGbujyFsRqG3IApJ
	 gMXdZ6MfrRYG+Xp6bCvwCVsZmCcvOuGW7f4UM/tRaNNO/xgWVb27JsaipBpI6miaqm+12
	 6bk4JwImeCTbotlFgaMNNbAFsytsX9KiDAgOEdraWW3jkv+sXZ47dvKg4EDJTGhDsn0by
	 BghIxnaHVtzYxJLQnLy72AhpSkvft8wa9j0SBY2JK1ALd1SgHXfuqAKRyUz/ltZ02Pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797877591;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mzpRJ8cHnH1Dc1wQMzFjdp1Td5Pj9batkZsRSa/e1cs=;
	b=TXGELF6ZP5XpooRGJYZnhhv7aic4ZjRV2rnXWANAhBj1sm0oorb77fJeZr+JH+2t0JZk
	 zUhGFcfF+yI4U72wfs2+wVbexR559TxloTlKgWFLKV5phxZE6FlRoaK9KOWjl9hs596fw
	 dvIssYZ+7ZuVfI9hatc8lurz4SYobUzO5Y7Ha6x96jAa9uRkZCEWA3BDuoYHL1/6unGqE
	 wL+0GrrPPH1XPbfriF6vVg4X449dOFVSg21lQx2HzCZVUw8nfjEPco0M4HSvq4R9HJoPd
	 KGx4xfdL+pyleqC0kQ/JWDmM/dCVFyzGoL+xTzX8sln0Vd0F0o0Xe05up+dzEatoVGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zRnh+GEO;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C008606B871
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 18:26:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C008606B871
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zRnh+GEO
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3bb815fec7bso583920a91.2
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 10:26:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797877590; x=1798482390; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mzpRJ8cHnH1Dc1wQMzFjdp1Td5Pj9batkZsRSa/e1cs=;
        b=zRnh+GEOK5C0Gwl5T3Qyecj9obfRB5zor6+JvkznSTEdlMH+VJCp6DMoNaNtfSrgRe
         n7mp0eRj/zbwE7QwDEcuYWwzMv22UieZwuvmTX6LFl/vHyOsu0+9SY4D4jeIZxnTpBKj
         PxzkCncxqmSz5e/986SEYVAGYmW3znjNMiIsljs9sm/MMxbTqLtH8iDJBJxmTR4mMuMN
         sCLkJlDeS5NVC6yATjh800OsA3DwWqVDJ2WX/k95XaM+DGs14B3Zg4EpZUTbLzEGC3DX
         gSiIy/NP3eVRQng3XN1zzxLmf07pwVdQ84aMhaOi+RGJc6irerZ70b/Q4ZFD72pIalX+
         H4UA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797877590; x=1798482390;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mzpRJ8cHnH1Dc1wQMzFjdp1Td5Pj9batkZsRSa/e1cs=;
        b=HXyXl9x9YRRsctbxPdBuNPCaxHM/OdzK/fjGLExA2EQwwd5A5imlRtz0DlpNgxO667
         a6JvUZlFt3aLnNJYQq6o6Yjr4VOZl9iBb1jveZWyNtVUnLqcWtT/9B4SqE7lYka9J4ZP
         69aq98T16ms+UK+30G9cMY8DkjuDaWx4GYiirDhT4d6nTId3wOJeBOolmjg6EujU1pco
         0CRIBo7DKRfk/YMdQKZYlDCHznnfQJ5+z4/hmOmB+FcZqy8y2/tT3vri8gKyn5gSRYZj
         ZN7omFlS8IgGNB491n/CJXKzgpgA6m9Sck5DuxL81FP7RZsFlU/3Xf1iqMEQIksz4Z5k
         DBFQ==
X-Gm-Message-State: AB4q+uGAQmdghRMi9VRo9GMRdr7NUF2+NbF84/ygN9H0TGtGehOf78KA
	Zjink/C0XuOcV9H5xczsaS9k3toUcF7dEjepUXLWTlq8k3rdqoGNkdMaubJJLhs=
X-Gm-Gg: AZFdTZcM31Q8fTOtSsW23mXigRFw4deah1Nlex4YDcbzGiQcEn+nh1+eXDNulmBawhL
	IZKP6edj3ZQNFET0Us5kTpv+a4MtFogl6WGkwBkoG/aJJz0MW9ez1vMT3BTd1ReZ9Dzx7ZEsCZz
	mNFXymX68LeMLkGsp3xfucmfbFg5dSkZXlSIwtLs9WQV5Jgwr/vaOyCve4GjbuQP/CXyQZXXMIN
	Ip77hYKbmAZmXjoFTHdo2jUT1LX4U9yrFQN7exrqMZUY6pVbqf4HSWjDjU0Nvu36gQOmgpq2kiF
	STZ7gn+oIhWz9zaxqg17LVPPY06C1+a2LFK+zNAqro6qunQ1JQVKl1q4OdykfGg0Z1dFy1PVE1U
	wQQDTd7xGX1RsyJkO8bCj0gkEWH0PN1P8+XxV/HJhSe2p7wfirK3/iYdOSiHADxdgpHKDEHnlMo
	NbF6SWTk/wh3efC8/Ohts4hYVogpPSmnEUO9owo5oHchl26rSzU3X0qwgnW5nipIzNh313BlpGb
	3+s+a+dzSns7Zgr7EzWt/Jz0rpl3NIJpE32iOYRK0iL8RDc+wdaAU6f5TBfPym3BkJoCQyO8cvB
	6/y3YNCAK9W6iatKMLFst4G5hikdqnuSV73NEf9MVZYOPnMzwltJNyQsxMqOJBdP8vsVwVjCZPy
	wxwpzDsxWdDmS
X-Received: by 2002:a17:90b:55d0:b0:3b9:7cd0:2ebf with SMTP id 98e67ed59e1d1-3b9b42060dbmr6215257a91.45.1797877590195;
        Mon, 21 Dec 2026 10:26:30 -0800 (PST)
Received: from MalHyuk.localdomain ([211.201.32.99])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9c5242847sm10504433a91.9.2026.12.21.10.26.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 10:26:29 -0800 (PST)
From: "JongHyuk Kim(MalHyuk)" <malhyuk97@gmail.com>
To: netdev@vger.kernel.org
Cc: willemdebruijn.kernel@gmail.com,
	davem@davemloft.net,
	dsahern@kernel.org,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	frattaroli.nicolas@gmail.com,
	JongHyuk Kim <malhyuk97@gmail.com>
Subject: [PATCH net v5 1/2] udp: restore the network header before the encap error handlers
Date: Tue, 22 Dec 2026 03:26:18 +0900
Message-ID: <3b40365b9f78501308ece360385a7ba3c225b40d.1797877463.git.malhyuk97@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1797877463.git.malhyuk97@gmail.com>
References: <cover.1797877463.git.malhyuk97@gmail.com>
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

Fixes: e7cc082455cb ("udp: Support for error handlers of tunnels with arbitrary destination port")
Signed-off-by: JongHyuk Kim(MalHyuk) <malhyuk97@gmail.com>
---
 net/ipv4/udp.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/net/ipv4/udp.c b/net/ipv4/udp.c
index a736f0483f22a..5c707c6bfc1b3 100644
--- a/net/ipv4/udp.c
+++ b/net/ipv4/udp.c
@@ -916,11 +916,18 @@ static struct sock *__udp4_lib_err_encap(struct net *net,
 	}
 
 out:
+	/* Only the encap_err_lookup() callbacks above need the network
+	 * header on the quoted packet; restore it before
+	 * __udp4_lib_err_encap_no_sk() dispatches to the inner protocol
+	 * error handlers, which expect it on the received packet. The
+	 * transport header is restored afterwards.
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

