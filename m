Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797877594;
	b=fDDDrQU1znPZ0MszbbqrN/tvY9WifMM0O4BtVFga1LtSKt2uGZYBgIJapRISZTwBQxnu
	 rgDPvDZXdlwJfLGL3Dm+kwUFAZ/cCvPZ/52n1n+qheplSW0wYtysz7zeICYLAqgXg99KL
	 YNecYSblnjnuH+wn1qcd2OBm6A5YF+r877G9CGuzNKPhVT802n4yBFuJ98N1O0pp1nsso
	 g7HuCWvlNjDSyJSxscndbOhQhcC2ma0oMH3aRR+XUMbr6EUcdICtrtbaET9FlQVUofOZs
	 VyuVBwXp47E7Pi80f4xMvjcfuSQuRVwmfJyXXhLvEvvR76iuA6sUUWGnhXMtxzTHIqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797877594;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/ws7PkRjRxW+w1rogEsAHyTlfTEwqP/mnm078sFLLeA=;
	b=DehvVrB06xKbWXgISas0wB3jEFkcjtjAPWx8GSWmuX54M0A2GCiUPl4UPXj3Yq2H0J/o
	 xWOcyMfAV6jFKD2vq8Jp1J0qh3nYmPGK+HIzoDhQI7eIzfliYO2hXh4SV8n+xyLsbapim
	 UrExuvqP6hYO0+Artqw42UsMrEL4Gh8nwvq6sKL8vPeAzsafPEr5nqYBGX80ffgEtoMlZ
	 nD5tCUuV8aZwlW08YYu/bHg5eVV0xV8MpU0UEUwYrbezZI/SSHdB5Gy1JghoyEbArBPPt
	 81tG1KnKlbi5tZDjGs7Q0eWMLd3nyWN2aZ/0ivJuNO12ebFOpw5BIca8BOquD2pFC0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cCZa8uQK;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A508606B871
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 18:26:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A508606B871
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cCZa8uQK
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b9c302ec1dso914365a91.3
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 10:26:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797877594; x=1798482394; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/ws7PkRjRxW+w1rogEsAHyTlfTEwqP/mnm078sFLLeA=;
        b=cCZa8uQKSStd6hia320md4Tq+VqYsM+Rte7R+S2xTfMaeqcRHWNZEICoMc6ScRRnM3
         GOUU+UEDQIx2f2OLzfZulXWU9vZk66nvLpaChFx+5JASKfLCobWZGEOKXIt8Y6TCQ0b3
         FdnN2mjtGjpRTk510IJOGhyqwLMbkrAuudNX6tFnhM5OHtndNOEMmQ7mzSeeuQm5Zz6o
         du28y5erxEscIgvRTkm71Aw0UfSGwxXIhfMjyUGDzXDBIiW2SRyTcZwwv1Q0jk/7oLfy
         e/kzH2QNkiHHzWpPqmCRqbkEFTv0NDB0CRBYlsYb2Hbs7X4A+WoJjZDdT2QE9+jH6//U
         1Zyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797877594; x=1798482394;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/ws7PkRjRxW+w1rogEsAHyTlfTEwqP/mnm078sFLLeA=;
        b=KLxOCqBnuligk5TkCqM6VOc2JoAzO2p9kgdKsxrx3oxj1FQQHYqLLbGZgwQd+QV4RO
         NUIDAc2ZxJqg2k906JaU2bXY3MtlF21QZMObKnlug8c+cNxXUUDprPWSQT1W/vLBGw8Z
         XRC7EaCWbkyGhVzRsdRTm2I56dq1UCGsSv7V2NBEtHljuMBDDIF5MnCY8psEI2MvbPWJ
         dbprtlJVOd/h4ZfeRjW5aSEaWgXh4pe4gcDa8yrANfgetMiHazhxn1RoKYp6GrgD0Yb1
         1JiaBp/pbpHy7PFqpCTvETuYyHTnpAhhV4BKgeXzK8GaBZz7K16a3XnKxWw9N4UrW04V
         RGNg==
X-Gm-Message-State: AB4q+uFHbGZTpNqxQaeOoSv0yb97th4lL/bVNFd8Onyr/AhBUq/yQuu/
	PJQFwZgxrP8iQA5fqQWtujPr8gesbHV1EesuiaM2yjdEj+YSmqQd8GG6hg6xvJE=
X-Gm-Gg: AZFdTZenmttELihbB7cEy7Rgdnr0WwOkon2FtPkw7sjWtF2JQ5PLxjzh8otLmRuvNO6
	j2iYwEMgXc4NLVr3obu4KBNTSdVSdadG9gXS7Xurgx95geonGB2sL1thjSHr5VwuF7wbmcihhPg
	SA15Z5h/6MMirp5BNzX2emPOJGnoIj4AreD6BbwvNivUuUU53awpDBpvqegzsQcFm+zmcem17cO
	/z6YvNFkJ2x5t0bGCkGj4Nea9gQ8ykEFQWEVfzIMw6zu0LFVaongUAzBqya5d01tTJfzjiJa7+c
	QRNLG/jCXsCltB5Ncmv+fvfX0kleli6UOlqZl1a8TTFhpJ+jNDsqNe7fU128dMc5NP7Evqe2+qF
	JQXClBcMtE4miU4SJc3zK111PEkPUj3fjyyBD/OHXduZvbR1WabLbo1kgIPbUUgDAbQTryYCajx
	9rc8FYD6+bw4qmsC3Tb85XGPz0meOQt/lzLZmvxZ9hAl0qvmegFA+n3TrodhBjB1ES1bfKGreT0
	JWuzqyrBHiL0I1SI1zV6JS4LY47Mxoud1dbGi3jA+jAmOu1JWp+e3TzK9xkvRs4vL95Lt8ji5Cw
	ejvkkOcO9TqxxQDFz9L2UD641bkEE7LdxVjOYn9ecMhSirWOtbP0J0omFKN+DMJVprj9gcyS2TI
	P6Htg6KoLzzE1
X-Received: by 2002:a17:90b:380e:b0:3bb:7cb7:a754 with SMTP id 98e67ed59e1d1-3bb7cb7a9b5mr3646120a91.33.1797877593675;
        Mon, 21 Dec 2026 10:26:33 -0800 (PST)
Received: from MalHyuk.localdomain ([211.201.32.99])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9c5242847sm10504433a91.9.2026.12.21.10.26.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 10:26:32 -0800 (PST)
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
Subject: [PATCH net v5 2/2] udpv6: restore the network header before the encap error handlers
Date: Tue, 22 Dec 2026 03:26:19 +0900
Message-ID: <e22431e388a1de06e11b0d44b96db54546ea04cc.1797877463.git.malhyuk97@gmail.com>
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

__udp6_lib_err_encap() mirrors the IPv4 helper: it points the network
header at the IPv6 header quoted in the ICMPv6 payload for the
encap_err_lookup() callbacks and only restores it after
__udp6_lib_err_encap_no_sk() has run the FOU/GUE error handler. The
inner err_handlers therefore run with ipv6_hdr() on the quoted packet
while IP6CB(skb) still describes the received ICMPv6 packet.

With fou6 loaded the chain is udpv6_err() -> __udp6_lib_err_encap() ->
__udp6_lib_err_encap_no_sk() -> gue6_err() -> icmpv6_err() ->
ping_err() -> ipv6_icmp_error(). icmpv6_err() reads the ICMPv6 type from
the quoted UDP header, so a quoted source port of 0x8000 reaches
ping_err(), and the clone queued on the ping socket error queue keeps the
mismatched header. On recvmsg(MSG_ERRQUEUE) ipv6_recv_error() reports the
quoted source as the offender and ip6_datagram_recv_specific_ctl() builds
the cmsg (HOPLIMIT/TCLASS/FLOWINFO/PKTINFO and the extension headers)
from the quoted header.

Unlike __ip_options_echo() on IPv4, these consumers are bounded by
skb_tail_pointer(), so the result is wrong error-queue contents, offender
address and ping socket matching rather than an out-of-bounds access.
Restore the network header before the dispatch, as on IPv4, so ipv6_hdr()
and IP6CB(skb) describe the ICMPv6 packet again.

Fixes: e7cc082455cb ("udp: Support for error handlers of tunnels with arbitrary destination port")
Signed-off-by: JongHyuk Kim(MalHyuk) <malhyuk97@gmail.com>
---
 net/ipv6/udp.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/net/ipv6/udp.c b/net/ipv6/udp.c
index 83268f92b06c7..30e093ec063d2 100644
--- a/net/ipv6/udp.c
+++ b/net/ipv6/udp.c
@@ -680,13 +680,20 @@ static struct sock *__udp6_lib_err_encap(struct net *net,
 	}
 
 out:
+	/* Only the encap_err_lookup() callbacks above need the network
+	 * header on the quoted packet; restore it before
+	 * __udp6_lib_err_encap_no_sk() dispatches to the inner protocol
+	 * error handlers, which expect it on the received packet. The
+	 * transport header is restored afterwards.
+	 */
+	skb_set_network_header(skb, network_offset);
+
 	if (!sk) {
 		sk = ERR_PTR(__udp6_lib_err_encap_no_sk(skb, opt, type, code,
 							offset, info));
 	}
 
 	skb_set_transport_header(skb, transport_offset);
-	skb_set_network_header(skb, network_offset);
 
 	return sk;
 }
-- 
2.43.0

