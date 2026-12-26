Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798264243;
	b=nKA2v/MkDmACslbSQnLj+K4gfDoIiUWJBmNcav6fi7OTZ2QazO5Q79nY1jITKVcFobs+
	 pecvy0VEiTR1dv9TTwZSNTlS2Z2eVqhvTmfaY7NLsVPezcLRzUL86jkN7tzmy2I3/22v9
	 lVj//T2l6iE8JB0CHqPKgtqbRNIM/YfvxOGPMIAp968rDazid4dfnKJ1iisR8UyIKVg3B
	 Tu8+hXH/6dUmWGo8oz1x8OPe3YOrq1zWpUxcJeacooFXV+1400Qq4OTNVGZtrPz4tQ6OY
	 Kbjyh5I9FrAw2UPgdg49bqOkpGtRak7bDHpjTvnnR9NF4HyjCw1Re4C47HVmKAAhtMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798264243;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OM7un4IS8Itt5TgApIp8MJ3j7vDPGoOwDNCpIQ5kACk=;
	b=O4i6MH8mILDQDxq4707RzKhJLLCAkbEsI1paT8KIe3AEp0CX/YHNacW7ALYj1HhKuYge
	 /RUzpKmRMpZF74YtwcrgFKLPh+a/B+5nqFFi6FaEm96oKVUCfBXxRxN8sNKyLV+w/lika
	 ZuiENledS6Xi+Fws1n5AETj9z2jQ/uOPLCpRxz7l9nwfELSi/uZmxRDcL1hnN5O4Q1djB
	 G38xz42GenJq8SKgKj0XixoIHrf1xrXBQNp/rIunuXUdY2YHIqLTV2wZuTH80OTMMsFqN
	 J+tFDyfLqzYSdoc6O54VdWYSHoyQnGwT/doUoPWpNrCu5pz+sQYMg6Bd6e7F7TQMq9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="SwK33/DP";
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 337AA606A31A
	for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 05:50:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 337AA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SwK33/DP
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38ada185210so444931eec.3
        for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 21:50:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798264242; x=1798869042; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OM7un4IS8Itt5TgApIp8MJ3j7vDPGoOwDNCpIQ5kACk=;
        b=SwK33/DPlvznOgALPBCzSLQDa5NezwouvfZtzTLrniSCw7nyhL8IT/Ryl08lqZuB0t
         6GWxWBZZecaEFgjRtl8hiWpwTzxuyXbryal0uOuGrb/ZAAcVkdzFP2UK/QFCIPK4kTHE
         /m42VY0BeveWwU9A5j2rmKov7xdp06CuEzPmqaXVyYnUiRGOEoK4TqWgayIs6SEl3AOp
         o+/OopQBi85ddfDtvhBWQmTemjd2ojvEpw+4LqWELlOpRH3MztVlUTAVIXwIt7zQKUtz
         MiccaZiooQkWkkGpksO6DD0qMcK5ogyGDSrf41YCJlV45vNu0kNNooq6tntfbEtZ76lQ
         HD/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798264242; x=1798869042;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OM7un4IS8Itt5TgApIp8MJ3j7vDPGoOwDNCpIQ5kACk=;
        b=KBVg/H3IF/jx94LJLsGvjZCRDJoU2WNVy2VQKGsdcpUYGgzLkISG8s8xUq9pZnLSvt
         kT14W/HlH968RXRXdz76l9Kc0b16X6jS8GnOaurZwCvqb6EJWtT7Hp8gP2MN5Jw3yI4t
         rboASsS3/WM+RxsoKEyq7PshVQkyLui/15OoMr+4Z/Na/0TDS2XDmNw8fTQZ7FYUK3iZ
         FXPgcBxJauVxoOsjdfT7WVowNCIiXtdoaIinoZbhg+joDB7TXwYveAQe0TcWnmJUhS6u
         q4rl89jQEO5TjpYv9WfNo3JNzkFKWpQ0qPyA12vfOZL6k7O2LYuil379jtPP+1WC/pYw
         R4gw==
X-Gm-Message-State: AB4q+uE4dbfm6YrtwJDgpLiPIcrVGZtARCMb0ejzMoBH8Q8V44BD4QiR
	ekpY6VblS/2GrFAP6JGqEuYsR39LFwbV50r3WU3VyLIeoyqJs09Oxmgm
X-Gm-Gg: AZFdTZdm2GQa1ebthybfO0SpNHHBw0wHwtJf4SAV5CXSko+3i915SEwD0x5p9/cZl6K
	rhuU9V2EYeJyjS6JKnFDCQtzps5+kbCY1QnU2/jaSgwFrVNFbeTCwoSw5JAYM4G56E2Wg+09DpC
	FnWOKv6IkP94J3DHUoTbg/gQb7nE4jrpE9Za+/w6nzY04SjBjnzsVggvxEm1+vM/k0S16OAFDWK
	l29yDWOZ1tysWpZrTSSLD/i6G8q9ZKGr/mD8SvAgRXSd5lWim2+Ny+BdXIEAJk19blkB/Ax6OfP
	X0wfDWmSV9eJ97Am5L1Hn5ELnTFF38L7zN286F0MUPYvKqQCmYOEz6jZAQhkhZ6X7kMhsn7rgJD
	7Y+VNdG7sAn28QBxthgoOe9y0XQpKTCOtna9JWlkIHbSkKrYd6Y7WNAy/9BiLzW+gpBL2cptJEE
	cDb0oIvVxKRGSC9PKZjKa+97R5QNa6fVbWvLzRzUxloPVv9L3I1yjtzKqyVSnsqXsmp4CprdmDo
	3xD7HzwQRmv9Y51I91f63mcoWpA5p4yRe83/3Bi1TQMrzkLRopByhhmqZ668CUMRr9zi8lza9vY
	XwTUn7oK1toPJbNIEiCPE3PIOplIOBAwrdav1TC3QYKbz2iCNi+RSB9yOnRDKJT2nKBG5pv69Ed
	5l7sJjs4s9Lnux3HsjK3fUkTf6FtEEOsDjfK0gADNU3U28m0bch0IrVaK
X-Received: by 2002:a05:7301:428c:b0:38a:b758:a26f with SMTP id 5a478bee46e88-38b27838a6cmr17394722eec.2.1798264242321;
        Fri, 25 Dec 2026 21:50:42 -0800 (PST)
Received: from localhost.localdomain ([114.205.61.184])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d10adacf8sm28076904eec.8.2026.12.25.21.50.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 21:50:41 -0800 (PST)
From: Sanghyun Park <z2ad0nam@gmail.com>
To: Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Aaron Conole <aconole@ovn.org>,
	Eelco Chaudron <echaudron@ovn.org>,
	Ilya Maximets <i.maximets@ovn.org>
Cc: netdev@vger.kernel.org,
	dev@openvswitch.org,
	Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>,
	Paul Blakey <paulb@nvidia.com>,
	Yossi Kuperman <yossiku@nvidia.com>,
	Zero Day Initiative <zdi-disclosures@trendmicro.com>,
	Aaron Conole <aconole@redhat.com>,
	Eelco Chaudron <echaudro@redhat.com>
Subject: [PATCH net v4 3/3] net: openvswitch: conntrack: fix skb state after defragmentation
Date: Sat, 26 Dec 2026 14:50:11 +0900
Message-ID: <20261226055012.2343-4-z2ad0nam@gmail.com>
X-Mailer: git-send-email 2.52.0.windows.1
In-Reply-To: <20261226055012.2343-1-z2ad0nam@gmail.com>
References: <20261226055012.2343-1-z2ad0nam@gmail.com>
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

ovs_ct_execute() pulls skb_network_offset() bytes, lets
ovs_ct_handle_fragments() reassemble the datagram and pushes the saved
offset back. Reassembly turns the skb into the head of the queue, so it
comes back with the head, headroom, link-layer header and mac_len of the
first fragment. act_ct uses the same defrag user as OVS
(IP_DEFRAG_CONNTRACK_IN + zone, IP6_DEFRAG_CONNTRACK_IN + zone for
IPv6), and so does the netfilter defrag hook in PRE_ROUTING outside a
bridge, so a first fragment in the same family and zone may come from
either of them and does not have to have gone through the datapath.

If the first fragment has no MAC header at all, there is nothing valid
to push back or to work on later. This happens when nf_defrag_ipv6
queued it after an SRv6 End.DT6 behaviour decapsulated it into a VRF:
end_dt_vrf_rcv() unsets the MAC header. The datagram then leaves the
output port with the end of the outer IPv6 header in place of the
Ethernet header, and a push_mpls after ct() works from the unset
mac_header, which DEBUG_NET warns about.

If the first fragment has a MAC header of another length than the one
the flow key was extracted from, for instance because it came in on a
tun device, the saved offset does not match the buffer, and the
datagram leaves with headroom bytes where the Ethernet header should
be. A push_mpls after ct() is affected as well: skb_mpls_push() checks
for MPLS_HLEN bytes of headroom in front of skb->data but moves the MAC
header from skb_mac_header(), so with a MAC header further back than
the pushed offset the move could write in front of skb->head. I did
not manage to trigger that write.

Drop the packet in both cases, with a new drop reason,
OVS_DROP_FRAG_INVALID_MAC_HEADER. Otherwise the saved offset is right,
and mac_len is set back to it.

The change is based on a patch from Jamal. The adjustments to it and
this changelog were written with the help of an AI coding assistant.
I tested the series in QEMU on KASAN kernels: datagrams whose first
fragment was queued by act_ct on a tun device, or by netfilter after
End.DT6 decapsulation, are now dropped with the new reason, and a
datagram whose fragments both go through OVS is still reassembled and
forwarded.

Fixes: 7f8a436eaa2c ("openvswitch: Add conntrack action")
Cc: stable@vger.kernel.org
Suggested-by: Ilya Maximets <i.maximets@ovn.org>
Co-developed-by: Jamal Hadi Salim <jhs@mojatatu.com>
Signed-off-by: Jamal Hadi Salim <jhs@mojatatu.com>
Signed-off-by: Sanghyun Park <z2ad0nam@gmail.com>
---
 net/openvswitch/conntrack.c | 15 +++++++++++++++
 net/openvswitch/drop.h      |  1 +
 2 files changed, 16 insertions(+)

diff --git a/net/openvswitch/conntrack.c b/net/openvswitch/conntrack.c
index 2b5f6b9ec5..56b95cefe2 100644
--- a/net/openvswitch/conntrack.c
+++ b/net/openvswitch/conntrack.c
@@ -1077,6 +1077,17 @@ int ovs_ct_execute(struct net *net, struct sk_buff *skb,
 					      info->family, skb);
 		if (err)
 			return err;
+
+		/* Reassembly took the first fragment's geometry, and that
+		 * fragment may not have gone through the datapath: it may
+		 * have no MAC header at all, which later actions cannot work
+		 * with, or one of another length than the one the key was
+		 * extracted from.
+		 */
+		if (!skb_mac_header_was_set(skb) ||
+		    skb->data - skb_mac_header(skb) != nh_ofs)
+			goto frag_bad_mac;
+		skb->mac_len = nh_ofs;
 	}
 
 	if (info->commit)
@@ -1092,6 +1103,10 @@ int ovs_ct_execute(struct net *net, struct sk_buff *skb,
 	if (err)
 		ovs_kfree_skb_reason(skb, OVS_DROP_CONNTRACK);
 	return err;
+
+frag_bad_mac:
+	ovs_kfree_skb_reason(skb, OVS_DROP_FRAG_INVALID_MAC_HEADER);
+	return -EINVAL;
 }
 
 int ovs_ct_clear(struct sk_buff *skb, struct sw_flow_key *key)
diff --git a/net/openvswitch/drop.h b/net/openvswitch/drop.h
index cedf9b7b57..015fee0346 100644
--- a/net/openvswitch/drop.h
+++ b/net/openvswitch/drop.h
@@ -20,6 +20,7 @@
 	R(OVS_DROP_FRAG_INVALID_PROTO)		\
 	R(OVS_DROP_CONNTRACK)			\
 	R(OVS_DROP_IP_TTL)			\
+	R(OVS_DROP_FRAG_INVALID_MAC_HEADER)	\
 	/* deliberate comment for trailing \ */
 
 enum ovs_drop_reason {
-- 
2.47.3

