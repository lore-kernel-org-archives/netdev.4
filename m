Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798458773;
	b=O55DhZwdWgvFVe239Ix5Xvlt1UYoT4k4o6wBtp5dAk6Z/e3LXBglDFh0+1gzYweczwCa
	 PNucYYclzeQ/JuMPua4+PJPksVvG/N+L8yEV/2NmGLL08VinsdLgBluUkiCRwv22uHf9W
	 bEMpUiuCC1YUrU4VcJ0mx+SrpMYz8GFILsolEr4tw5/KJHGZkh0q+AMJt5NvEVHtclKwh
	 kkM6u4uE1ex05vEZL4KHOQ3cIJCAyFEf3IwOreD4tc7jUxZfV1t27FM/6DLNK50krIW2V
	 Eq8a5XEaCDhLfFEg8JtcsatC8xuPGaJpPBt8pv97BcgZBy4g00t1kL+o/1RpH8Ej11g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798458773;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LEpqvrXP+k2x0cEyiKobLSPsyg6lZbs2V0NmWWfbrWk=;
	b=jTyGf5qcXwOjOR3U43bqGW+KWYqdDHG0MBcho2BOrlsSs+8NGnXAOHLMY7qpGvK7a1Kb
	 jR0sXCwBAcWmAkPtKCtPpSqz058mVXRKgISwKTkZ2p9rIJtxiOBkuqTf17mP7ZVRi8Uh3
	 NJ2rNoY60/qbUzxmx8xO0MbopmEboc29WEM5baoj3DHZWLmM01Xh1QLUSyfVyahzYinAq
	 tzmOej9kBDwv+H9r5YHyt1Uj3qP4avRLlC6GW7noOqLMxOYzuc347CJeOrSIUz2vWcZGr
	 mmUPcLxaGc6d85aRSQ2uDfPGzuqaSSlO+aCoLgT5vciuXrozaN+P1BFiQdkReN+JdtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c67yqfDO;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C970E606A682
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 11:52:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C970E606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c67yqfDO
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3bc45398fbdso1325898a91.3
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 03:52:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798458772; x=1799063572; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LEpqvrXP+k2x0cEyiKobLSPsyg6lZbs2V0NmWWfbrWk=;
        b=c67yqfDODhrt46UltLYxqKFaXMYsxGNrh6VTgIn8cmZsnfRc81GywpvExfWDhH2z3z
         8kZVva1jggHUiIelQ3ahtg5+qp/NQup3Em/Tn3QEc0C6Pn2rQh3kqMSZr4RVag54cpfW
         IE5nt0L7MaY598rbgOXhgH0xMHBwcKwkG3YG2jP6mnHbIsj8+vIJFgJyD63zISq/JuQI
         lO9ua86g15M5P52FV/XmqRRCnuf7IOJGRVqX84VJEsFAkaq/3bEyIabDWhNpN578yGiA
         2PgwYsGCzvcaPcXZJWbKdVCEXjXP7iVpFgx59X57mS8srPgGniYEfO78xeb/Lwasmhp4
         Iezg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798458772; x=1799063572;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LEpqvrXP+k2x0cEyiKobLSPsyg6lZbs2V0NmWWfbrWk=;
        b=AjNZkW80coh75RujirsWHzr6v4/vNqBc4eeoe30ZmodDNBxAc5YGAHwB30J53dq0aE
         7gZQw8FrTWfzdqPNb0wsuWu68SdLWM/crV6HwBOVSCnvCTMwvv2zq+s1Hf/NDdfz7mTO
         K9P+NShKzfo66TBIWCFmzUi+pKe0bAbbons+3kwnSDv3j6HvdPnYihKQVBR4l1TyhRlI
         b9vwX1UW39kuzeyQP+m8CvMHzd5VVd0vXYtOov7HsdWmnQEOE8QN4V5SBsGvwxXCcehm
         kw8Eokd3TJGhPeLCf0we4vgumcN8u5SxHHuIptyiJSNMSorRmmWe4UgJIjtR9LICtg2B
         JcDw==
X-Forwarded-Encrypted: i=1; AL+hErGUueno4ODjKeqEN81g9l3YxaoySM8fmMWsPYL9buUvgjQMvLS26JuawY9xfx2iRXbd5v7kNBc=@vger.kernel.org
X-Gm-Message-State: AB4q+uED4EFSTCondCh4XzhrPuQJPvjlTPffRwG9Ts5IvtXxRfQGDBYP
	9X4oZeJfgIN/1fyvqqSwSmdjKFyrSyD0c9M+dDZME7LcaV5fk5taiFBb
X-Gm-Gg: AZFdTZfIaFcKzF128vIflOZMLf/KT6I1cM7hnBxR3HEVTHto2qrGVfZ7x/XpEoZc7oP
	5nFyJEdW/smdeGVgXMvdYCTkLbApxJpqKn05qpg3hQG2xS9AG0hGlvawuQl+YL7iX1cXZqYOGza
	+pWUwenGpvMyDW4wi+5uNvLpRySjgneUeGLRpPuQ8d6KTrrgJ+vTvYFbwHSUPRC8t6W3JZJiBn5
	VvFdflrCGNQBDJnE+qwD6oUlKU/rBl0vA5TaBddMPaqnlRUEOpRqR6ZrsYts6BkqKWK15ByQ+tl
	rQigwZuAgorvERnL908SPGZNEL2HAOCGBlvneCh+vxhkrGdvpRTzDrVT6tqpAmJH1noBs33y9WN
	7vlkr8m6G1tMHk1A+UDh+OKEQPcPoD/exuIHoZpnmVlQ4uxlnz5ayLdPyX2vQDE/lYzesMiHKQ1
	xB4mtjSwLmHkiyYKCVryqxGh9A0WSsmMH6vZTpeBToM29sxC+QmrWsoDrcYMRbX9vjdJ8sir7nS
	rQWq3QTTwKe+X9KAQqsRxh+pIlo9Dxx6S3GFVvfzL5BfieHcF6mL5la6xBGim43CBBUIf3hkTIi
	hrj/jivZwhwqMRFCKmXUJnsgW/bHuTSWY1dU8ZYMF0I/sXfeWnUE0a6SnoaSQIleuTLyHBEkWDK
	VRjAvSI8kr/0=
X-Received: by 2002:a17:90a:a115:b0:3b9:b6a7:5e93 with SMTP id 98e67ed59e1d1-3bbbb8e34a0mr11593281a91.59.1798458772078;
        Mon, 28 Dec 2026 03:52:52 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc23208203sm19938280a91.15.2026.12.28.03.52.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 03:52:51 -0800 (PST)
From: Minjun Choi <sbfmt06@gmail.com>
To: Nikolay Aleksandrov <razor@blackwall.org>,
	Ido Schimmel <idosch@nvidia.com>
Cc: Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Shmulik Ladkani <shmulik.ladkani@gmail.com>,
	bridge@lists.linux.dev,
	netdev@vger.kernel.org,
	bpf@vger.kernel.org,
	Minjun Choi <sbfmt06@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net] net: bridge: drop packets without an Ethernet header
Date: Mon, 28 Dec 2026 20:52:19 +0900
Message-ID: <20261228115219.875-1-sbfmt06@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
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

act_mirred can redirect packets from a device without link layer header,
for example an ip6gre tunnel, to the ingress of an Ethernet device. The
MAC header offset is then the start of the payload. If the Ethernet device
is a bridge port, the bridge takes the payload for the Ethernet header,
and doesn't check that it is long enough.

The ebtables targets snat, dnat and redirect write to that header. With a
payload of 8 bytes that ends at skb->end, ebt_snat_tg() writes the last
four bytes of the new address to struct skb_shared_info. One of them is
nr_frags, and skb_release_data() then releases whatever is in frags[],
which is not initialized:

  BUG: kernel NULL pointer dereference, address: 0000000000000008
  RIP: 0010:skb_release_data+0xc8/0x200
   consume_skb
   dummy_xmit
   dev_hard_start_xmit
   __dev_queue_xmit
   br_dev_queue_push_xmit
   br_forward_finish
   __br_forward
   br_flood
   br_handle_frame_finish
   br_handle_frame
   __netif_receive_skb_core
   netif_receive_skb
   tcf_mirred_to_dev
  Kernel panic - not syncing: Fatal exception in interrupt

An unprivileged user can do this in a user and network namespace.

Drop packets with less than ETH_HLEN bytes between the MAC header and
skb->data. There can be more, a VLAN device with reorder_hdr off leaves
the tag there. bpf_redirect() and generic XDP also check for the header.

The bug was found, and this fix and changelog were written, with the help
of an AI assistant (Claude). It was tested in QEMU on x86-64: the
reproducer does not crash the kernel anymore, and ping still works between
bridge ports, with snat and dnat rules, and with a VLAN device as port
that has reorder_hdr off.

Fixes: 53592b364001 ("net/sched: act_mirred: Implement ingress actions")
Cc: stable@vger.kernel.org
Signed-off-by: Minjun Choi <sbfmt06@gmail.com>
---
The reproducer is not posted here, I send it to the maintainers separately.

act_mirred itself can't refuse these packets: redirecting packets without a
link layer header to an Ethernet device is a normal setup, for example from
ppp to ifb.

 net/bridge/br_input.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/net/bridge/br_input.c b/net/bridge/br_input.c
index 74f8436dd90..4ec5b150ad0 100644
--- a/net/bridge/br_input.c
+++ b/net/bridge/br_input.c
@@ -361,6 +361,12 @@ static rx_handler_result_t br_handle_frame(struct sk_buff **pskb)
 	if (unlikely(skb->pkt_type == PACKET_LOOPBACK))
 		return RX_HANDLER_PASS;
 
+	/* act_mirred can redirect packets here from devices without an
+	 * Ethernet header.
+	 */
+	if (unlikely(skb->data - skb_mac_header(skb) < ETH_HLEN))
+		goto drop;
+
 	if (!is_valid_ether_addr(eth_hdr(skb)->h_source)) {
 		reason = SKB_DROP_REASON_MAC_INVALID_SOURCE;
 		goto drop;
-- 
2.43.0

