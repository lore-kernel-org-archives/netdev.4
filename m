Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798806142;
	b=UNdpe74etsv5Vbq1fQImcZFHhA1PaAV7x/OBZ1AJtVGiC0K1KgEMCWhITRiFFxYbMMzy
	 trQlk/F32ZhO4P59Qf8U/uOBDwMJe8UXoHCq8fkTAL9oPK/ndUdoM/wwIpD94IJ0xwvQy
	 0sKPZoI2mejLv4wECv5H+hrGgnWLTqI74Ygkhy8+3VrQCOGb55Gii4PEZwB6RFfow2+RJ
	 tm86gw5uRGSg+zREJEBFvZ6brY2fR1nQKgjLCt2rqdZ0+V8TBMPyWogw3hBNYY0BWbfhP
	 mQH6qcZr39ZDt3Olhq1lhJSfVvmlUXoVH1qTueM/+mJw+dSoclBG6xbf/VMBy8GHrpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798806142;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FWKU2zEciSoHHattIYqjqbLN3oYtlB9I1ihW50OvugI=;
	b=d7aQ49uvJksOA0CHKA8c22lEtSbx17qtKv7480gF+1GFYUoFXaWRaIc9wVnJitSj7XVV
	 QGLivG3MbFOVVJUCckSmT8OvoUxc0oRD1pg3IcCH4MMc0D98o2K2B0hmEMu5UthPFqCfK
	 Y5p+ktcDZwCl7P2bixX8D+IAOul/+xB+lxXezUef93xYEt4NTxhe/u42rcC60yB6YV71m
	 8S3fyLDteBjtCWpUAYhd+vx7C2bFJDUf0ZwoWHST6ZkaxUoQLcUnM70cUsKR3B8BjE2ch
	 +tdRxMkXLFojDeMHNz9F63sVYyvCFObd9tvM8Zd0B2qvrSuwPdFMXExIhhOX0rXoq9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fv+8eff0;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B30F3606A31F
	for <netdev@vger.kernel.org>; Fri,  1 Jan 2027 12:22:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B30F3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fv+8eff0
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b5ffcf1681so11652686c88.1
        for <netdev@vger.kernel.org>; Fri, 01 Jan 2027 04:22:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798806141; x=1799410941; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FWKU2zEciSoHHattIYqjqbLN3oYtlB9I1ihW50OvugI=;
        b=fv+8eff0+fthJPQZNuqQQY9XFV1JflZosVgAGRX8rmHlDDP8J6ZZmcxvkqzOyNo3lR
         fNgeBQHSnU6uV0cI99cAyNeVSYI3KKiW2tiG4cZ/ip6n6YsusTWSbnl1bNJU6ccHuD/K
         3X3fpzMlO6Ls8HZLkcyDC8scOpQdR+akXAWA/Vuk0Vu5RJUsfeoAq62M0Nv0/6dp7LCd
         o/BHQDmZn97DDOTGbFkTsB59EwkK+gFFIlZyD1KkdQI6RJQ1qxd5qcmR7Ej9dedvHdhO
         cyf0ysFhiwetIuQov3OsTg7m52ebfHczwiIJ2RjPe2bDl4dDc7qD1Mg/J9KlAeEEDY5W
         Ed1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798806141; x=1799410941;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FWKU2zEciSoHHattIYqjqbLN3oYtlB9I1ihW50OvugI=;
        b=2kg2r8juQB6S6OAOR6HhHGv6EqrU/8GdqNi1uTMwRf34tE78DbYRXrB0flz7voHxwx
         Z1A1lePGFjktmdXG/625OFhHrpuBYyKPKiMNrI4UnPo1peb+eV6wekD4lpaLc+XE9FQs
         /zxAfXB1MBLXybr4ueNCjALanstE1IJFjY9aVtcTgtVchWA8W7cDXy+ZP6RyBWVWOC0f
         Hfzb4mtg0Sdil6xhJxOD1VKfQ1+n25LwDWcFMEHM+E0wowWRIBBbTyjg1tejx+A0hFJ+
         UG7bN6xLcEE8N7Y4IZpEgcM8ohzviP/DYSljOE/iY62Tnnl0KeIOn6IwphI0lHWoresw
         DTjQ==
X-Forwarded-Encrypted: i=1; AL+hErG//whgv6HEe//MX3SuFJQTa1Q1dSKMKQwQIVQNB6jZZazqL8f/LapbTWPOK4BVXHco8GGESlE=@vger.kernel.org
X-Gm-Message-State: AB4q+uH3n/MoiBjQ1mtxkOohRYk6qX9aZhfpD6457imo5ei7+NG+26pM
	lNNc5soQjcC7eWcE3L3oZCT4Y70yUt7iIJTAe8JP+HtKWIAuCQupHgIf
X-Gm-Gg: AZFdTZfbql/WIeZJWNf7vhHbmjcmoKa7r59iJMetYWzL+kGIj6CVvXouZgbS19U8jPU
	+hdPTopIxpOwjJUdRH3aPcVRQN2T4eL6bNxIF9yPyFdoCaNWT32PJG5gUjWS8b7DaGL2OKqg/hi
	E/U07/bNODFaOUn433Th2qh6/nBxaLZ9DWb2MdsKXzE7kiouSeYwqIHgDn+9CIUJXM8RSaAZdg+
	JumvaTLDLUg884OgSFR7aSL1eZcDfRYfVG6vvKMukDbhtNr7OffywXbbXAejnu+ycBc9DFtMlYv
	hAqMTkUzebG5DKKk8kUN3TlyH7Kw53/VFvHY9LnR40ymNMfsDdNcRAIL1Ibyr3BDqH+AEyMC1nC
	uswOE8HjsW/zGmjbceAICaOpahc9f9YPmQZI7lXDMMggMhbiXV6I5cuGMFDUj6IjkXuAudgwaUZ
	AZUox7IK7M3hSLKhbrcaARleotzzlkeRlTRg8wMtTZIQZ+x4/ag2Hmn7PYmyocbnVj5YtDP3N/K
	gBukagy0RrLR9RCxrOkF0ihpJ7z34MDRF58jS/kXmJ4ZrYAvek0OfflbLwKyfrPVKf0In2q9VWj
	QRoWeAq0DiLKlV468Q5qsY5NUcsUkxr3QGERbweLVksAkS40AHM2ln2ZIqiWNzdQHZ6lKPLv0/n
	MRwYHHg0r8luk8Jun/JZ6
X-Received: by 2002:a05:701a:cc05:10b0:1bc:def4:fde0 with SMTP id a92af1059eb24-1c9b98bd919mr32030335c88.24.1798806140512;
        Fri, 01 Jan 2027 04:22:20 -0800 (PST)
Received: from w2lab-server.comp.nus.edu.sg ([137.132.220.132])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb45204sm116617872c88.6.2027.01.01.04.22.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 04:22:20 -0800 (PST)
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
Subject: [PATCH net v2] openvswitch: check key->eth.type in execute_dec_ttl()
Date: Fri,  1 Jan 2027 20:22:15 +0800
Message-ID: <20270101122215.303723-1-zong.carry@gmail.com>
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

The problem was found by fuzzing the Open vSwitch datapath actions and
checking the TTL / hop limit of the output packets, followed by code
inspection.  Reproduced on v7.4-rc5+ (d14d00a5fea1, no modules loaded,
with local coverage instrumentation enabled) via OVS_PACKET_CMD_EXECUTE
on double-tagged (VLAN 10/20) IPv4 and IPv6 packets with dec_ttl +
output, and on untagged IPv4 packets with push_vlan(30) + push_vlan(20)
+ sample(100%, dec_ttl + output): the output packets retained their
original TTL / hop limit of 64 (and unchanged IPv4 header checksum)
instead of decrementing to 63.

In execute_dec_ttl(), when ovs_key_mac_proto(key) is MAC_PROTO_ETHERNET,
refresh the flow key with ovs_flow_key_update() first if it is invalid
and dispatch on key->eth.type.  The refresh is required because actions
such as a stacked push_vlan leave the stale key->eth.type set to IP
while skb->network_header points at the in-band VLAN header; for packets
with more than two VLAN tags, key_extract() sets key->eth.type to the
third tag's TPID so execute_dec_ttl() continues to skip them.  For
MAC_PROTO_NONE packets (such as after pop_eth, push_nsh, or L3 MPLS/NSH
pop), keep dispatching on skb->protocol without calling
ovs_flow_key_update(), so pop_eth on an 802.3 LLC/SNAP frame does not
have key_extract() reset skb->network_header back to the LLC/SNAP
header.

Also force clone_flow_key in clone_execute() when !last and the flow key
is invalid.  Otherwise, a non-last sample(), clone(), or check_pkt_len()
containing only actions considered flow-preserving (such as recirc())
clones skb while sharing key, allowing the nested recirc() to call
ovs_flow_key_update() on the cloned skb and clear SW_FLOW_KEY_INVALID on
the shared key while leaving the outer skb's network_header stale for a
subsequent dec_ttl or ct action.

The IPv6 branch never updated skb->csum for CHECKSUM_COMPLETE packets.
Since double-tagged packets now reach it too, use set_ipv6_ttl(), which
does.

Tested by running these action lists through OVS_PACKET_CMD_EXECUTE on a
KASAN and lockdep kernel, for IPv4 and IPv6: 0 to 3 VLAN tags, stacked
push_vlan / pop_vlan, MPLS, NSH, pop_eth on Ethernet II and LLC/SNAP
frames, and a recirc() nested in sample(), clone() and check_pkt_len()
before dec_ttl.  The TTL or hop limit is decremented, or the exception
actions run when it is 1, and the IP header stays valid.  The
openvswitch selftests were not run.

Fixes: 744676e77720 ("openvswitch: add TTL decrement action")
Signed-off-by: Zong Cao <zong.carry@gmail.com>
---
Changes since v1:
- Force clone_flow_key = true in clone_execute() when !last and the
  flow key is invalid, preventing a nested recirc() inside sample(),
  clone(), or check_pkt_len() from clearing SW_FLOW_KEY_INVALID on
  the shared key while leaving the original skb's network_header
  stale (flagged in review).
- Move the key refresh inside execute_dec_ttl() and restrict it to
  MAC_PROTO_ETHERNET packets; keep dispatching on skb->protocol for
  MAC_PROTO_NONE so pop_eth on an 802.3 LLC/SNAP frame preserves its
  network_header offset (flagged in review).
- Update skb->csum for CHECKSUM_COMPLETE in the IPv6 branch, which
  double-tagged packets now reach (flagged in review).
- Add discovery and testing details to the commit message.
- Rebased onto netdev/net main (a3aa9c4fb370).

v1: https://lore.kernel.org/netdev/20261224113636.647440-1-zong.carry@gmail.com/

 net/openvswitch/actions.c | 29 ++++++++++++++++++++++++++---
 1 file changed, 26 insertions(+), 3 deletions(-)

diff --git a/net/openvswitch/actions.c b/net/openvswitch/actions.c
index c8503901c..7b68442d6 100644
--- a/net/openvswitch/actions.c
+++ b/net/openvswitch/actions.c
@@ -1214,9 +1214,21 @@ static int execute_check_pkt_len(struct datapath *dp, struct sk_buff *skb,
 
 static int execute_dec_ttl(struct sk_buff *skb, struct sw_flow_key *key)
 {
+	__be16 eth_type;
 	int err;
 
-	if (skb->protocol == htons(ETH_P_IPV6)) {
+	if (ovs_key_mac_proto(key) == MAC_PROTO_ETHERNET) {
+		if (!is_flow_key_valid(key)) {
+			err = ovs_flow_key_update(skb, key);
+			if (err)
+				return err;
+		}
+		eth_type = key->eth.type;
+	} else {
+		eth_type = skb->protocol;
+	}
+
+	if (eth_type == htons(ETH_P_IPV6)) {
 		struct ipv6hdr *nh;
 
 		err = skb_ensure_writable(skb, skb_network_offset(skb) +
@@ -1229,8 +1241,10 @@ static int execute_dec_ttl(struct sk_buff *skb, struct sw_flow_key *key)
 		if (nh->hop_limit <= 1)
 			return -EHOSTUNREACH;
 
-		key->ip.ttl = --nh->hop_limit;
-	} else if (skb->protocol == htons(ETH_P_IP)) {
+		/* Also fixes up skb->csum for CHECKSUM_COMPLETE. */
+		set_ipv6_ttl(skb, nh, nh->hop_limit - 1, 0xff);
+		key->ip.ttl = nh->hop_limit;
+	} else if (eth_type == htons(ETH_P_IP)) {
 		struct iphdr *nh;
 		u8 old_ttl;
 
@@ -1538,7 +1552,16 @@ static int clone_execute(struct datapath *dp, struct sk_buff *skb,
 	 * Otherwise, try to clone key from the next recursion level of
 	 * 'flow_keys'. If clone is successful, execute the actions
 	 * without deferring.
+	 *
+	 * If the flow key is invalid on a non-last clone, force a key
+	 * clone so nested actions such as recirc() cannot call
+	 * ovs_flow_key_update() on the cloned skb and clear
+	 * SW_FLOW_KEY_INVALID on the shared key while leaving the
+	 * original skb's headers stale.
 	 */
+	if (!last && !is_flow_key_valid(key))
+		clone_flow_key = true;
+
 	clone = clone_flow_key ? clone_key(key) : key;
 	if (clone) {
 		int err = 0;

base-commit: a3aa9c4fb37098bc972a552399045aedb911300c
-- 
2.49.0

