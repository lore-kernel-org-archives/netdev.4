Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798112203;
	b=M2JdkpJphKApZUXSEht5IEoZooRnd4UPAwQx5z4q4WRcXnZvnpCcoHH73Zh1wvT1oLkO
	 rlJJepW6X3qypQkD6MKxMpkq18gShhCK3DEe2uOPgC/gvuqbx0DQFq8aJDxdVec/xFUF7
	 n0uaet2MbS8JeV0QsYdIv6cvnc6F+VXqAvHVoIgjAqG6/ZoC686E6nWGQxQmbOmjPF2jY
	 EI+Urnuf+9TY03t6FJj8vgFyVYIeEU8gJahgZPJa9ePi/pm+4nweXrKbrqEQbJLuCMj9I
	 VnksdCfQy+75io0nsHvJyqXZyYHGwkufCHuiTYhf1SEaLyG27d7KEoi0rq3RcRvqXWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798112203;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PVHyD7VC4cvebQZX2KJcQ9Caa3wM8oSvZguS1Fof3c0=;
	b=HrlFB9Vx9z78ppJLKHLs3uOxitPK58mNPFeIdC+sNiTlaNgIzoYdFANF5jlQeFvMw/RM
	 olIZ8j2wkmtSclyktA+3GZzf4tBxiSAiUJvgDGEmsPshUWguKzR0p7abAFlvJH4WCWCTa
	 TLSSixMWibQd9AiApHMhse7ySObMKLh4F1iTF9ko3cUF3YSZ5beLpoCYgNBWXKBXil4Oo
	 In1eQU3CrIlhkOqEWPcoeKnwbAKxI98yDeNqzAkbqocbFHnk/2DfRm/77W8i+7Uc5jJs+
	 nlwe7/hV75rMVnaxACa5rG/jbsK3kyZnplEsSesNliT3OBvlbe+tvqBM5xFyZz6GQyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VBsKKkVq;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B7B1606A31A
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 11:36:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B7B1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VBsKKkVq
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f7656669f6so16547855ad.3
        for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 03:36:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798112202; x=1798717002; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PVHyD7VC4cvebQZX2KJcQ9Caa3wM8oSvZguS1Fof3c0=;
        b=VBsKKkVq1SQgOcKnxNiU7/5yTRZDTSzdIwAQOgy85Uz+I1BrjUy5dHuwmK54hefuEB
         pm3HHEE5J51u8duER1FBKR8YnGREqbxkJYeBPKSUp/HdthrMVl0FdNIF9HsRF7E8hbXZ
         0KoSDJZjnMeKn4Cfjl/kKnddXQA1wIA0ty9w477iiZonD7RzJqZ0ThbdCKeEYekWoEsT
         yDDG0fO2cdFwebAGgcXvMhHLW9Bd0zV80tlclJY8nJYQat82rOqsYHTTrdvLcbGMW8Jh
         wfofQj+z7j9NLX9ewIIbuYiwY7nTkRRqgyQI9iPeg3kqTDEqsZ94qBsIb5Q4R1ud3tLk
         KfoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798112202; x=1798717002;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PVHyD7VC4cvebQZX2KJcQ9Caa3wM8oSvZguS1Fof3c0=;
        b=BsY+iE2hWvRr8m7k21i9YrHd0Rk7uUXXNfVOZwRsXVqytq6kSI10+/9vfU8Uaec66+
         KYuEArkbJOs+J4720VdS7Ptjyq9wq/BK6uejrmfoR7uaY62BrLZA+RkLyRFPcUyfPFOl
         nKdaH5PGHyWKhQ6g2h5iOEmo+bnV9Fg9W+eq8egn2HCBZD393kKfxpg6Kp2C22hCfec6
         xPFGLrzvtLZXVw3nNelXZ5iZwHczlv+imVn34aD9VK1UGJrxntXKeqwWwLXuayxqSvaU
         Vlqa7+H3DG8KVFqI2XOEyiJoErLx0/NqtDXyfMTXDMxWXaR2CsHdehI/K9zfnE2rtliz
         j1nA==
X-Forwarded-Encrypted: i=1; AL+hErEIH3A383DWyMf2NbbIzcgnexiNmDU6uPSLuH8H3oxxfVAefVIxevNn0pgeqUOm547cHQBbjm8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGjyFCT1tw39dy+VlGj7TMZofEHFTaHfKxB9+eIFm3ambKZJef5
	dS3abvLEg8R8//3LtOlRUv14WtDNgKnPA7nuAWAXM2KdZPIMg+l/BVmq
X-Gm-Gg: AZFdTZdXw6/kAfNDiypDI2xXt1DYu49V+XcNt0rrQ6Zs0q6GAHv70YxDn/QcCr8U+9b
	cMhzNYkmQ9DsB6bTqrxX929T6s0OMOv/3DQGoCehQRvjcfTwI0f39f6HnPgYo+p322QoK9K//r6
	TGLdBZSIrpe0bAMyUAVC7xI8G6WPMPTgEz9skZdWdKb2LnuixUEb8b6UKvLrYk2+WmR/Bgx9bqr
	vb2JCDmEJbVdCN026RJBEDGrDYwQuXMG8bVuEo7UncdZuH16UDJ9v51w7Z8R/2ycQldlssN2L3W
	/lSdPfOcVmnc+Ys8nbh1iUdCoX0Zpe/HBF1gBFgUvuKXERAEGQO7tH8NleZSuBY2FCMwd++LxrL
	4GgJ1gCDyLr6NFru5KrqnAv/jrYEkQsBeHpwc//Kl+ZarRFTNoQZJcDGBH3BzuzOjJjb5rdprMK
	HuqFzhmxDwycTRrw23SwwbfIh4Go7MtKzLk8+JvficPP5UkWEAT8K1djYDeMTJ1gcuNuXL7uUUt
	3xHtDL427QgNs/QIXEP7CjheOgd7J8LKRFIzhU6Ecgaq2epHMSucshzxEsgLFjPcrIMUl+odG2U
	gE6CdyyDex4eYM/+iYzyBofdXzOcyZuyxXPPr8+rHOJCtekXqB9/lkh0V3w8liXY9aGyEXX/DUx
	g/WSKUuztYT4gtmK3tkC2
X-Received: by 2002:a17:902:e5c6:b0:2f7:62bc:ff82 with SMTP id d9443c01a7336-2f77237b3a6mr75147035ad.22.1798112202266;
        Thu, 24 Dec 2026 03:36:42 -0800 (PST)
Received: from w2lab-server.comp.nus.edu.sg ([137.132.218.132])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246097ed7sm12960365b3a.7.2026.12.24.03.36.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 03:36:41 -0800 (PST)
From: Zong Cao <zong.carry@gmail.com>
To: Aaron Conole <aconole@ovn.org>,
	Eelco Chaudron <echaudron@ovn.org>,
	Ilya Maximets <i.maximets@ovn.org>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	dev@openvswitch.org,
	Zong Cao <zong.carry@gmail.com>
Subject: [PATCH net] openvswitch: check key->eth.type in execute_dec_ttl()
Date: Thu, 24 Dec 2026 19:36:36 +0800
Message-ID: <20261224113636.647440-1-zong.carry@gmail.com>
X-Mailer: git-send-email 2.49.0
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

In key_extract(), double-tagged (QinQ) packets intentionally keep
skb->protocol set to the inner VLAN TPID (key->eth.cvlan.tpid) to
satisfy skb_vlan_pop(), while storing the parsed inner L3 EtherType in
key->eth.type and advancing skb->network_header to the IP header.

Unlike ovs_fragment() and conntrack, execute_dec_ttl() dispatches on
skb->protocol == htons(ETH_P_IPV6) / htons(ETH_P_IP) instead of
key->eth.type.  For any double-tagged IPv4 or IPv6 packet, neither
branch matches and execute_dec_ttl() silently returns 0 without
decrementing the TTL/hop limit or triggering the ttl <= 1 exception
actions.  The same silent skip happens when a second VLAN tag is pushed
before dec_ttl, because skb_vlan_push() then sets skb->protocol to the
VLAN TPID, and after pop_mpls or pop_nsh to an Ethernet payload, which
leaves skb->protocol set to ETH_P_TEB.

Reproduced on v7.4-rc5+ (d14d00a5fea1, no modules loaded, with local
coverage instrumentation enabled) via OVS_PACKET_CMD_EXECUTE on
double-tagged (VLAN 10/20) IPv4 and IPv6 packets with dec_ttl + output,
and on untagged IPv4 packets with push_vlan(30) + push_vlan(20) +
sample(100%, dec_ttl + output): the output packets retained their
original TTL / hop limit of 64 (and unchanged IPv4 header checksum)
instead of decrementing to 63.

Dispatch on key->eth.type inside execute_dec_ttl(), and refresh the
flow key with ovs_flow_key_update() first when it is not valid, as
OVS_ACTION_ATTR_CT and OVS_ACTION_ATTR_RECIRC already do.  The refresh
is required: after a stacked push_vlan, the stale key->eth.type still
says IP while skb->network_header points at the in-band VLAN header.
For packets with more than two VLAN tags, key_extract() sets
key->eth.type to the third tag's TPID, so execute_dec_ttl() continues
to skip them rather than modifying VLAN bytes as an IP header.

Fixes: 744676e77720 ("openvswitch: add TTL decrement action")
Signed-off-by: Zong Cao <zong.carry@gmail.com>
---
 net/openvswitch/actions.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/net/openvswitch/actions.c b/net/openvswitch/actions.c
index c8503901c..ab4be7939 100644
--- a/net/openvswitch/actions.c
+++ b/net/openvswitch/actions.c
@@ -1216,7 +1216,7 @@ static int execute_dec_ttl(struct sk_buff *skb, struct sw_flow_key *key)
 {
 	int err;
 
-	if (skb->protocol == htons(ETH_P_IPV6)) {
+	if (key->eth.type == htons(ETH_P_IPV6)) {
 		struct ipv6hdr *nh;
 
 		err = skb_ensure_writable(skb, skb_network_offset(skb) +
@@ -1230,7 +1230,7 @@ static int execute_dec_ttl(struct sk_buff *skb, struct sw_flow_key *key)
 			return -EHOSTUNREACH;
 
 		key->ip.ttl = --nh->hop_limit;
-	} else if (skb->protocol == htons(ETH_P_IP)) {
+	} else if (key->eth.type == htons(ETH_P_IP)) {
 		struct iphdr *nh;
 		u8 old_ttl;
 
@@ -1477,6 +1477,11 @@ static int do_execute_actions(struct datapath *dp, struct sk_buff *skb,
 		}
 
 		case OVS_ACTION_ATTR_DEC_TTL:
+			if (!is_flow_key_valid(key)) {
+				err = ovs_flow_key_update(skb, key);
+				if (err)
+					break;
+			}
 			err = execute_dec_ttl(skb, key);
 			if (err == -EHOSTUNREACH)
 				return dec_ttl_exception_handler(dp, skb,

base-commit: 4fce10a18a46651e1994b112e8fb44038d1c02b3
-- 
2.49.0

