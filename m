Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436708;
	b=Bg/DNmou1slGSjEcKIBlaoCewZKdzjVbruWG/WC+nnplQzikw4uvzd+SVH+uTm17OLkW
	 myfkENj7kROsmH+gob/8Tp8x+Fbc3TTsR2rtXPPHZeq17W49PQHvJwvhSpcoFVnb5iu1d
	 7K5keelCeTjUDbbkayIIuooo44gAxzYAtDRQsrQNjGlrLIP5+CjXsPaLmIfIX6w/4WJBi
	 z7dm0bHGci/cgaZdHOWGfRtQOGOu9UEu7ctEIC7xMZMetkB2qFsttMQHO7+ub3Axfivy0
	 mwVd/7pdVmblLJLlnBNU1p75RlbxIEBjh9fkAt5m4JY7oVQz3ntYy4rKz0wW17vkNtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436708;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uypz1qvJHTVCltL1JS/hRmgrT/NP1xZookMbV2X0W+k=;
	b=lDMmNJYdS+6zFFljA1wcJou5qjxYIC2RUgb6noSfiHSqei10/ByQL9Q2M6iUghLThRac
	 uWH39m6n1kqZlcivqu7D19OLXmZecQA9ss1kgZTR2B6mqSk2KMq+PhGkSynTd6PZN4s5s
	 +dKoqM5nMI9l60xToIGfsIEpGtwyG+KpKb2cx8ezdisZnd/PQ8XXmQFROUHpetSmI9yPA
	 VieCy0Aqf3JJ6VkK7XrcWL4pnTwVjeZyyPvKQOC+8UmrAzmMGX4J31kXSc11KlpZZxZTN
	 sVWXVI0pGUA4ZdV8d+eFcZf9NG2IH1No/sSRUvcDm9do59JU6tBrimsC/jruzJ6sh3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zkdHaEu4;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D48DD606A31D
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 15:58:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D48DD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zkdHaEu4
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1aefd1bf74aso123445c88.1
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 07:58:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797436707; x=1798041507; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uypz1qvJHTVCltL1JS/hRmgrT/NP1xZookMbV2X0W+k=;
        b=zkdHaEu4FHIQhtTddXHeaKYR29cdRJ0wWP60jkVfGHn0CvBhDKRHhaa66daT2M4NX9
         QfCMoZdYvG1NdjsLBW51bkCCXHkxYZ0xlFu48mPbyX66IOXyaqC/DtRkYrjNT0qSoihN
         4IyN5HGsfozO2uBNzdOdiBoiTjEcyXEINzeuLl8j9ulBLG3MJdMRnTydecz3jziqZA4Y
         sc+LACTtXLXa3PCbCObBzYNKHwQj+yLt2aVYih3TUoDNQIxgCyJyyyaxDtYTZWEjmdCa
         J71JkZyIb0ywAxqpkNvd7q/CiIVOFVgUvklAxKAw5ctW/Yc8rc78e9j+fSeEa7MINuEB
         G8ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436707; x=1798041507;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uypz1qvJHTVCltL1JS/hRmgrT/NP1xZookMbV2X0W+k=;
        b=nsab1CZbZM3fwpQ5qgP/G7BoN171unIniPA+HaEHq1uNpb1JJjc/hauL1eHxDUF0tv
         XH8bYvDgepgSN4CL452tFnjpepG/XuZKiA1v3B2vWcOlCRv5GHOFeyqoMDSRzjaCYk+6
         RbYCh9nrhGYnhot8OKYw62ghdQaB+qCMg7E2dkZGjFIKss2/j4wCr2YL0mfSPGBN6yUa
         p1QMVKRwp/XzKQ0AN/mHNkH3v9/tK6UE2fQcb4BtlxnER5+w6dG8FmDrE+W+teSUpbUz
         QFsY3YgSnSUHAkjBvdH9i/Kjqw1plC9gaG+kBI40uPTtjNV1Avx2On1VdnVX3dhnjJcc
         Cswg==
X-Gm-Message-State: AB4q+uFX7nFHUx9IcTFqSR1+c3ecvUHwLA94B28yBoUgFoDpGovIlXpr
	Xwzm+DD5zXj7dt9fx2YfWgrnMT/pfFT2AlPnzK1d1O1eEOkLJHEX1aStgi5p
X-Gm-Gg: AZFdTZc7L58ZNJe7I1eTrgtlTm2lCrc8he3CcOweYxLPO/IISNyhjhRGjutciU2bz9h
	hpV88zDjIcELgxCZcvcKXTnkcBxYcfckcuHR1hyenhYe7XPBlRzRxB2hKW0reQBd+hcEYuJ052E
	KgpU4yR13Bku6tg2AjheCSnB/d8WIYxCBzmtJlNAYp44nuwn3D7cb/BFAToi0NycizimVNdIQAi
	3jrF0WW5XMc/Q8B1vLn34QyRxqkQ8EFH3oYQXSAOBCIPxAke/aeWPFf1uOS9Wp/YZl1Ez0n5CU2
	iBQC33Ju0YG714IG58Rg0PEmhM1H1s/dR96wddTTNdOzcQfCfFRP25MbM8vjJwL/Leh+6ADtZqx
	u0nnwqT0Fe8lBw3jGW/GWmTtfc+ZtYlphKkfuI/gKOPYI+zYnQlrBOZbUw/SevqK2WOHTPBAlha
	6JfPR0jWvr1OC+TJsrrc5tAx8BLqA3J7iLdm/Y5FsvgHyRRx3T8sgfUO1iX88qfgiJQqwlgCxDX
	hQmURRzpUJxxyuJCvA9kT8kewnFtFnPHu4lEYDDh2VrU+KapaE/WSpVf9qxT29kqifC+lTeeGQM
	DVJy9PGqvVyqsm6xUSv3r9g34TvJz+WDp8fW5LZ2ucOBCx80xQyadFnqStR2OehEkoLMFqviGDr
	xrsm43lIlhfr+
X-Received: by 2002:a05:7023:d209:10b0:1b2:42db:8a5d with SMTP id a92af1059eb24-1bacaab4bb4mr405467c88.3.1797436706852;
        Wed, 16 Dec 2026 07:58:26 -0800 (PST)
Received: from MalHyuk.localdomain ([211.201.32.99])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841d8409sm11066196c88.12.2026.12.16.07.58.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:58:25 -0800 (PST)
From: "Jonghyuk Kim(MalHyuk)" <malhyuk97@gmail.com>
To: netdev@vger.kernel.org
Cc: willemdebruijn.kernel@gmail.com,
	davem@davemloft.net,
	dsahern@kernel.org,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org
Subject: [PATCH net v4 2/2] udpv6: restore the network header before the encap error handlers
Date: Thu, 17 Dec 2026 00:58:12 +0900
Message-ID: <20261216155812.2796911-3-malhyuk97@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216155812.2796911-1-malhyuk97@gmail.com>
References: <20261216155812.2796911-1-malhyuk97@gmail.com>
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
 net/ipv6/udp.c | 11 ++++++++--
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/net/ipv6/udp.c b/net/ipv6/udp.c
index f6717b0d037d0..bc1bb54717308 100644
--- a/net/ipv6/udp.c
+++ b/net/ipv6/udp.c
@@ -604,13 +604,21 @@ static struct sock *__udp6_lib_err_encap(struct net *net,
 	}
 
 out:
+	/* __udp6_lib_err_encap_no_sk() runs the FOU/GUE error handler, which
+	 * dispatches to the inner protocol's err_handler. Those handlers are
+	 * otherwise reached with ip_hdr() on the received ICMPv6 packet. Only
+	 * the encap_err_lookup() callbacks above need the network header on
+	 * the quoted packet, so put it back before the dispatch; the transport
+	 * header is restored afterwards.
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
