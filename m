Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589376;
	b=a9tZrf6EHTuPaVCdgXHFdDOCRYkaC0pLEB2QFs0mG7cuKnmrbiTROXXQOWtDzVKYt98Y
	 dSCK38PSlHakogGX68SR1fCiWl9kiSTlQBg3USQcoHuRptPGZS6Ik9xy3nu1BC6whqdp4
	 lj5ykOuS3LHDkH15JXzzLhVggdhK/VevlHAL1H5xeQI2oUIKezf6IdByr2TPcrGy962BC
	 mw8bf9yyJulGP9lBWDDI6P7L6k268kTItK/hWNHrhfP+Ih4x//9D8beogn5aOKPGALn86
	 f5BtzqWz97GCsl7cPtFWHhLRjCiOSPnJtY+XG2BcZe522Gj6ky8qJCmr4fCYyATyM+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589376;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SG0ZtB4hf2x9xER8vyrMrB2J2t+OIS7eNEF2jjGZejo=;
	b=uaNPnOWW8K/usQm2cF9caKHQSoT/IYsf/vWigv+gmuQqOT+F26K4t1nmID4vDaPf/Qwb
	 GBvLU0pTVqcxemlKkDCPhuX3Jkf+9DPtH0SahwqjRxxi3qu/0TF95RRiuHC8fouIrtSYH
	 IarTxV7XOHNux/6z9ezQmRIjU0j5qink6lMyBkc/MMgVjAYM6jYxRcxX8EAzpxELssqKq
	 KhB/HVsI6NNz8NvqSTEPIj5ovABG9ljaH8I4RFNbBtIVPAUibLI8F69c+TL4KWBLIaSJc
	 laPb20Cv/h/zEW7sFbqEhZgGpfQzYjGJyRVDBWOmfq0HZsYlFwFFVGzTbDERhs+7k+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lv2E5sVa;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1C2D60A2613
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 10:22:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1C2D60A2613
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lv2E5sVa
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38a4f95370bso234012eec.3
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 02:22:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797589375; x=1798194175; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SG0ZtB4hf2x9xER8vyrMrB2J2t+OIS7eNEF2jjGZejo=;
        b=Lv2E5sVaBTlu/qF+fiTCbvVcfBB9qnNTVd/NHOVGSVzeNUXPnj8TqT+5zQ//qvZQzn
         vW/gfHiBwvSQwY6hJk9ju3tmN4kyRnt6GvnuGnri+rXHzz0LkiLF2kQbfoH4naisBqZa
         QqyItklwtDHRXAHiiLTCc+CKswsmoQRCmfD+G8qvcYusLgqd5TyeEp7RLF/702or7+W8
         pNsK2QuCnH9cJtn6pUeuOFxA1rLIriRZsOy0a7TfsLuSz+97ICQQYnzkWPHMmdX6wY11
         j9ILI+ZmnSaVHixnfFLc5ufaIouPf4XR2l+0mgHb1X+C27o34QN/3xmkakXX/FjxwByJ
         orgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589375; x=1798194175;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SG0ZtB4hf2x9xER8vyrMrB2J2t+OIS7eNEF2jjGZejo=;
        b=W03IVLl3qHuqxaeAaAAhAxh9+ioMV77g3kMGja2jHPNexn7Yd+1Evl9U1SKAo+phQ7
         SBE4t6eKPRAp1iPWjSMZCImW1jLIBRlbg7/MJOLoI7rBjAYSY8ZuTZIz5lGLdNw98E0Q
         UQOM02BBimVhrAvVaJ1xkSserN38LPcL038800gNBRLRHmgZIOZXS6Ppa0s7HEMiefup
         v15Pr2qoT49QAgLBiU+T9HqoK12AAZHYowBvhDDcYQ+GKqkGt5iCtXWoCxTEdHChuKLI
         99RtuqRdVSlB/XtxDrx9/kJ77dfiR0XMNUlTyP2xm6ZyErtRmF+UcH0kUdpwrcwd+CTN
         9utQ==
X-Gm-Message-State: AB4q+uEco8Bll+JJjw22FuBhymGOBdKrgsJZCwxmHPq6KKmQo6v85qkB
	DpO4cJJ+u9QbYey4G8JAi3F5NV6UMs1MfNe5rQZ3crHh6LL5RW3ySTrS
X-Gm-Gg: AZFdTZfWZOA9UtEvZ1VpsKadwOMnBC1bQzjxe/3O5Lc2ia79B5lQoHDb9hE3NikK/J8
	6ASoYtuOh/vUvNedzTYYwnv2toLOYsELACghMZRgjZ4xlcaoeAbY7JJau+wydsg8QB8Uz6i7tx/
	2JA148HKmSHrz3qhmtsbp7TelPGNqY+icJzrtj5StS7V8s1cpblCZui1F9FrlNqOAgZi9uGgUIE
	yaRXDBPwz20Atl3ZFziacK/dwkyqYhwWwPfPlPGqiz95xokKiM7AUqh9s1xpweZII1Sup+OPocg
	uf3xR4pp2Ctdy6EkNRoqjdiivhZxiB0iL0NF0u1X7mfXXlhDzUKasIKT/bjZd0/5lHvN//0bTCJ
	7E7oKWt5iSym730F0+10IuDgqqjqn77YgvTOhoQEjKdS6nw05tA/l7W6iVDBB16BlPKZRRm3FLL
	dzA+ebQBUfyhR3IGpu7DqxJtxotgzzAM2THEis9Gq8XOBXXMqxEWOyJ1CRiB0IbnRQpNABFC+IK
	j6RJFau6WiHMR/EiiL/82xi1OdeivyG8PMXZG5re2A2ofeGIS+0V27y4TB0clxK68zrMxFPUofc
	ISSr/4rYxqBG53jt52tgLAACtDSS98SaZiXgoXPtRdZExWKx8qDbRLpZyyd65EdOn/iexjQR1OT
	5NUlUTPp81Sn+ob/wiz4+iLZBm/nsUGNj78K0yXvxZNg4v5d9dh+mNgRKLg==
X-Received: by 2002:a05:693c:41d7:10b0:38a:8823:f557 with SMTP id 5a478bee46e88-38a8823f712mr1265212eec.1.1797589374703;
        Fri, 18 Dec 2026 02:22:54 -0800 (PST)
Received: from localhost.localdomain ([114.205.61.184])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a619ea61esm25202610eec.2.2026.12.18.02.22.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:22:54 -0800 (PST)
From: Sanghyun Park <z2ad0nam@gmail.com>
To: Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Aaron Conole <aconole@ovn.org>,
	Eelco Chaudron <echaudron@ovn.org>,
	Ilya Maximets <i.maximets@ovn.org>
Cc: netdev@vger.kernel.org,
	dev@openvswitch.org,
	Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>,
	Paul Blakey <paulb@mellanox.com>,
	Yossi Kuperman <yossiku@mellanox.com>,
	Zero Day Initiative <zdi-disclosures@trendmicro.com>,
	Aaron Conole <aconole@redhat.com>,
	Eelco Chaudron <echaudro@redhat.com>
Subject: [PATCH net v2 3/3] net: openvswitch: conntrack: fix skb geometry after defragmentation
Date: Fri, 18 Dec 2026 19:22:25 +0900
Message-ID: <20261218102225.148646-4-z2ad0nam@gmail.com>
X-Mailer: git-send-email 2.52.0.windows.1
In-Reply-To: <20261218102225.148646-1-z2ad0nam@gmail.com>
References: <20261218102225.148646-1-z2ad0nam@gmail.com>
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
comes back with the head, headroom and link-layer header of the first
fragment. The defragmentation queue is keyed by
IP_DEFRAG_CONNTRACK_IN + zone, which netfilter and act_ct use as well,
so the first fragment does not even have to have passed through the
datapath. If it came in on a device without a link-layer header, the
datagram leaves the output port with headroom bytes where the Ethernet
header should be.

Recompute the offset from the reassembled skb. If the reassembled skb
has no link-layer header while the flow key says Ethernet, or the other
way round, the packet no longer matches the key it is being processed
with; drop it with a new drop reason, OVS_DROP_FRAG_MAC_PROTO_MISMATCH.

The change is based on a patch from Jamal. The adjustments to it and
this changelog were written with the help of an AI coding assistant.
I tested it in QEMU on a KASAN kernel: a first fragment queued by
act_ct on a tun device and a last fragment sent into an OVS port is now
dropped with the new reason instead of going out with a zeroed MAC
header, and a datagram whose fragments both go through OVS is still
reassembled and forwarded.

Fixes: 7f8a436eaa2c ("openvswitch: Add conntrack action")
Cc: stable@vger.kernel.org
Co-developed-by: Jamal Hadi Salim <jhs@mojatatu.com>
Signed-off-by: Jamal Hadi Salim <jhs@mojatatu.com>
Signed-off-by: Sanghyun Park <z2ad0nam@gmail.com>
---
 net/openvswitch/conntrack.c | 12 ++++++++++++
 net/openvswitch/drop.h      |  1 +
 2 files changed, 13 insertions(+)

diff --git a/net/openvswitch/conntrack.c b/net/openvswitch/conntrack.c
index d3326edcab..6c8188f0d4 100644
--- a/net/openvswitch/conntrack.c
+++ b/net/openvswitch/conntrack.c
@@ -1076,6 +1076,18 @@ int ovs_ct_execute(struct net *net, struct sk_buff *skb,
 					      info->family, skb);
 		if (err)
 			return err;
+
+		/* Reassembly took the first fragment's geometry; the cached
+		 * offset and the key's L2 protocol may no longer match.
+		 */
+		nh_ofs = skb_mac_header_was_set(skb) ?
+			 skb->data - skb_mac_header(skb) : 0;
+		if (!!nh_ofs !=
+		    (ovs_key_mac_proto(key) == MAC_PROTO_ETHERNET)) {
+			ovs_kfree_skb_reason(skb,
+					     OVS_DROP_FRAG_MAC_PROTO_MISMATCH);
+			return -EINVAL;
+		}
 	}
 
 	if (info->commit)
diff --git a/net/openvswitch/drop.h b/net/openvswitch/drop.h
index cedf9b7b57..b3ceace817 100644
--- a/net/openvswitch/drop.h
+++ b/net/openvswitch/drop.h
@@ -20,6 +20,7 @@
 	R(OVS_DROP_FRAG_INVALID_PROTO)		\
 	R(OVS_DROP_CONNTRACK)			\
 	R(OVS_DROP_IP_TTL)			\
+	R(OVS_DROP_FRAG_MAC_PROTO_MISMATCH)	\
 	/* deliberate comment for trailing \ */
 
 enum ovs_drop_reason {
-- 
2.47.3

