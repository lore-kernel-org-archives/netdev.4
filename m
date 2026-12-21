Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797891825;
	b=a5vua1HA93m1aqxw26ex1GRsJgC15kJdV06l7w1b+oIoB6ncPZLO6XEr0cHOMuqj6Nye
	 3fha3IcI8VnlCZkPqqmRgo4QNhSOpRn1U1ViEOUsZG/biI7+v3jlhQ5bslBAkf+mvnFaQ
	 xM8mHtMJm7cvmj058zRXUWfY6y7f1qZov6j3X//DfHn1Y0tHU853h6Zo2leR+uaKFVyUF
	 jhYbKXtGI7n8ONo/rs5yJ3R9onsgjziq+5/VmAch4tZwtxTQO1RYogk7SktClJOiR8A0D
	 xydr2jx4h4L5Rwgf8pEK9lAAKsH5SjTyNVEAKGlria+AwQLIGyGeJmX4xrWFEfqTC1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797891825;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=po3ZDvtS6y1PlV0SUQSFI/o2bZBnjBd+3pwmglwqJbQ=;
	b=w1mAgaB3mzIj7IE3hk+wji9p2mNUnyM+AvnFIq/suYvwP9Se7/UGjsz8XrQMWSI4luru
	 25I5ewPqkCrulPMnMd5BJ0HgkjM/35ins/anrewA0/8EmjuxA80iIhJxExZfXonDqHkb0
	 wes4Zw53mtlN/BdrKgCfkw+y0E5lywqjrz4zZtBPmJzFdRX3Gt3gE2sFvLmky/iWAZByu
	 Kso8Hi0LSTspvD1YTbasHIKpWsUYnl1NkFuotfltV2xRvrVDmjqzWxvnB/UUHxjbWakgU
	 UaymOoxd3fcSf22dG8X1bibvreBAPsVySp2V4T+nV986AfewyJ/58JE4sEOag/C6fKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ebyv7Cnz;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE25E606A31A
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 22:23:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE25E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ebyv7Cnz
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38ac3ce644dso32529eec.3
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 14:23:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797891824; x=1798496624; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=po3ZDvtS6y1PlV0SUQSFI/o2bZBnjBd+3pwmglwqJbQ=;
        b=Ebyv7CnzMFBj8VSh9D9ZVfrVA1C6S7HeoFQOmzveRYwHiatE5NTOGkik+ndJlerHbZ
         SgANbFaUfyUZysKz6tQP0br0rWKD1xa5smAhrlsPFLsu2y9W3G/JSRKpYLmYbg6n/y5y
         Cgr2lzM8FkqKO++0lMAeXZSSnStGc5sOTZ96Dirf3sRUm3je+OsssJSKHHOgRVAWxbDQ
         sGW62crV/j69UKt69EVFoG2GK56Ky7/fXU3B/JOuD87crj3v70XhJsaNWUglUdFOTuJZ
         lOx2DVBhBxvB2CNSF0AUa5850k9wyVVCY+V6x0xJOCSGEOWU8UJBDFqByiJ3+7QmTX/G
         JYGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797891824; x=1798496624;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=po3ZDvtS6y1PlV0SUQSFI/o2bZBnjBd+3pwmglwqJbQ=;
        b=jwn860/CinoFJPkB9GTipaepPGcxBjA59WnqeNqyW4iP+XJI1XBtFWDibCvuV3oSbM
         3jMKRw05f+QekoKUvGmqySm7OShRrNYy6l6TSHL49F+AMJHEVt+cB3KTNFNqR1//eM0V
         Onkn5OR1dtD421191JIDwnYbe/EDq+5FvxgNwQZPypoR/fGkwLR7hetZa2Uq7nGjcqmd
         W0FVTYICUpRSrgjB0FSXT/dznT+GbU1+svRyJjnWQ7ZyWF1mEcLU470V0xCfGfPabTS9
         vibylizvBu19eYx/Sn1Dvav2AlYnob2DY/1Yx5dyssh3Nh01QX9WL1s3HSmB/MbxeBBJ
         AO2Q==
X-Gm-Message-State: AB4q+uGEBI2V31WCOtD3YDWFFE3BQmA46Uas95oDXp5Wf03vXscxJsm/
	Qj0wqFV1f7YFgQyQpEyfffW4U/Z8StEAGZyB4IGcvtYEk8Oos7B3FO0n
X-Gm-Gg: AZFdTZd7v9AwHZt6BSl4hEGyPBcYNOVksKsxH4NmeQVLso0yvDTpZIWkLlEk/Pb1rsc
	htf/zUj/7Zm0yORvjQAQvuE+xfas+aG0uqR9/Zd9zUpmMm9L7skT9IiLzl0hGNd2Q9v0iLakv/I
	RqX5xyfCnvb+ncHAEivQNMf0SdJ8YrkHDtTKKSQG2/sh1OeYKXecPzLeDEZQcHuSuPlv8iVt77k
	9gaJhkJWoeW6pQVHg976TWikBQO04UD6wL8bUEewnYbgZWXjX/Oc6sOhdSKT25Hhc+DppZIhXCp
	xItEHXE+uaW1a9NcWAGCtOiwGLGasBhJE+Q7YnBBEpwCzYlVskZK4/uqxGn49zI/bcUwlDmJal2
	n0gVMqCT2NEWW1Ue01789X5gbVjLjXXLRCIqu5qM3SasMLygjW9U4jZWCGrTDRlHDsQ2MDTM2JG
	VykhAZSsJ9tpd/3N7Mv0Okorb0knzbHy07NqKnMDKgtd65EloGipw+sOLoNH+MgrASynpJTsZqs
	xm/J+sk+nyjV97lsMmNzOd/sWTvNpvN+qpa3ll2RAuPfuZ8JFzRBKM6zjmXV57e2C1f0Ym6jUXV
	jcf7F9uOTr7bdgrCbWhIMFeS93ZDO11xJ3P0oaTwU4zhLhiGY0debjOT623AhuKbidO547wnG7W
	Cyg1I7x/xsNNLjw0JiJ/L+V2AmTik6ml/oCiAD92ZWx7fG5yc0d7O5DJC
X-Received: by 2002:a05:693c:a8c4:10b0:384:a0cb:a6d0 with SMTP id 5a478bee46e88-38a9a34180cmr9979766eec.1.1797891823898;
        Mon, 21 Dec 2026 14:23:43 -0800 (PST)
Received: from localhost.localdomain ([114.205.61.184])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a338226sm27643671eec.14.2026.12.21.14.23.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 14:23:43 -0800 (PST)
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
	Paul Blakey <paulb@nvidia.com>,
	Yossi Kuperman <yossiku@nvidia.com>,
	Zero Day Initiative <zdi-disclosures@trendmicro.com>,
	Aaron Conole <aconole@redhat.com>,
	Eelco Chaudron <echaudro@redhat.com>
Subject: [PATCH net v3 2/3] net/sched: act_ct: check the link-layer header after defragmentation
Date: Tue, 22 Dec 2026 07:23:17 +0900
Message-ID: <20261221222319.9125-3-z2ad0nam@gmail.com>
X-Mailer: git-send-email 2.52.0.windows.1
In-Reply-To: <20261221222319.9125-1-z2ad0nam@gmail.com>
References: <20261221222319.9125-1-z2ad0nam@gmail.com>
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

On a hook where the skb data starts at the link-layer header, i.e.
clsact egress, tcf_ct_act() pulls skb_network_offset() bytes before
handing the skb to conntrack and pushes the same number of bytes back
at the end. When the skb completes a fragmented datagram,
inet_frag_reasm_prepare() turns it into the head of the queue, so it
comes back with the head, headroom, link-layer header and mac_len of
the first fragment. The saved offset belongs to the fragment that
completed the datagram and can be wrong for that buffer.

If the first fragment had a shorter link-layer header, for instance
because only the last fragment carried VLAN tags in the payload, the
push moves skb->data in front of the first fragment's MAC header. The
frame then goes out with bytes from the headroom in front of it, or, if
the headroom is too small, skb_push() hits skb_under_panic(). If the
first fragment came in on a tun device, there is no link-layer header
to go back to, and the frame goes out with headroom bytes in place of
one. If it was decapsulated by an NBMA GRE device, its MAC header is
the outer IPv4 and GRE header, and outer header bytes end up where the
Ethernet header should be.

On clsact ingress nothing is pulled, but mac_len is still the first
fragment's. A first fragment queued on egress may carry any mac_len,
e.g. 0 when it was sent from a packet socket, and mirred redirecting
the reassembled packet from ingress to egress pushes back that many
bytes, so the packet leaves without its Ethernet header.

After defragmentation, set mac_len from the link-layer header the
reassembled skb has, and if a link-layer header was pulled, drop the
packet unless the reassembled skb has one of the same length. The
openvswitch conntrack action has the same problem and gets the same
treatment in the next patch. When all fragments have link-layer
headers of the same length, the header is pushed back as before. A
datagram whose VLAN tag is in the payload of one fragment and offloaded
on another is now dropped as well.

The change is based on a patch from Jamal. The adjustments to it and
this changelog were written with the help of an AI coding assistant. I
tested the series in QEMU on KASAN kernels with packets crafted to hit
each case above. Without it they end in skb_under_panic() or leave with
a wrong link-layer header; with it, the egress cases are dropped and the
ingress one leaves with the first fragment's Ethernet header. Datagrams
whose fragments have link-layer headers of the same length are forwarded
as before, and the existing tc-testing tests in actions/ct.json pass.

Fixes: b57dc7c13ea9 ("net/sched: Introduce action ct")
Cc: stable@vger.kernel.org
Co-developed-by: Jamal Hadi Salim <jhs@mojatatu.com>
Signed-off-by: Jamal Hadi Salim <jhs@mojatatu.com>
Signed-off-by: Sanghyun Park <z2ad0nam@gmail.com>
---
 net/sched/act_ct.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/net/sched/act_ct.c b/net/sched/act_ct.c
index dfe4a94eaa..f297a3efac 100644
--- a/net/sched/act_ct.c
+++ b/net/sched/act_ct.c
@@ -1044,6 +1044,21 @@ TC_INDIRECT_SCOPE int tcf_ct_act(struct sk_buff *skb, const struct tc_action *a,
 		goto out_frag;
 	}
 
+	/* Reassembly leaves the skb with the head, headroom and link-layer
+	 * header of the first fragment, which may have been queued on another
+	 * hook or device. If we pulled a link-layer header, go on only if the
+	 * reassembled skb has one of the same length to push back. Either
+	 * way, make mac_len match the header the skb now has.
+	 */
+	if (defrag) {
+		int mac_len = skb_mac_header_was_set(skb) ?
+			      skb->data - skb_mac_header(skb) : 0;
+
+		if (nh_ofs && mac_len != nh_ofs)
+			goto drop;
+		skb->mac_len = max(mac_len, 0);
+	}
+
 	err = nf_ct_skb_network_trim(skb, family);
 	if (err)
 		goto drop;
-- 
2.47.3

