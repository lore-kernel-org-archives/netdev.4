Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798264239;
	b=wTbQ6gydW0KNdn89AC5cbYzdY/5H//d1DupNIQbwE7qChVRbVRIoToinA7MAfNHAkOEg
	 PZd2Tmy8MOFKL2EQFO4bGgjkMuyGxleVbSmgj2rPJ6/gDfjQVUGNO7mQNYyptejl7d7YV
	 8W98OPQxHnaL5rd3LiFzFBCiM5GbVMNg1eVgacxUHwtw+b4PhMlG2YM0/uErdwKS9N16X
	 gOMIxexXubqgUxgWLIK362O0ex4udkSA7mO5aA5tSy/7WckOB5HKBNU/MoJxgclio3iLH
	 TfpkpucdJE3q3DLfdAOPh2LFsFLqjjHVvQxmEZZ4p5x59uuAXfMdJPzCZUX2dxKu5Wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798264239;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=arXGlUeDTdD2ulDCBpZ97eJVVWYPd4scnSEfdSjYTCs=;
	b=kd2XT6GQuMkqdW1D9nSQDCIBcFxyTuEZUO/r7lM2pq2ud8anFr1IBSYW9cV425PmTgPf
	 HDpBR52IToMmv1gjKWqV2UmG2R3vyxj7txEn4+JH5SJrQnhXvTFi0HHF3izNN+pPUZn3k
	 NTDb1I16SCWkB1l00dGuHBou9F7tAgFxlTqnGRgsH36Fqd/ZGFGaHgkUqNwgm3zd0yHKF
	 VtmqrAqvcQIWP9p+UHFmJAepW85H43uh1iIS0uJ6szahKNTITPAgI2oeJEaWBherKNPn7
	 CfmLUffGivKrLuvXWhA62eJk/E0v8bOBGey8ZsG7um55lsweIOeJoPWgAOvV463N3Aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q2BfR+D0;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E769B606A31A
	for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 05:50:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E769B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q2BfR+D0
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-33c10faf6easo440445eec.0
        for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 21:50:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798264238; x=1798869038; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=arXGlUeDTdD2ulDCBpZ97eJVVWYPd4scnSEfdSjYTCs=;
        b=Q2BfR+D0AjvqdLcq1IX6B7uRNVsoPWLc/HsOispDaZrqjdlMzi7xCZcpGF9Z1FLyBi
         2BFRhxZanqXY+DcjFsmM6TeAKkgNU9WKfXibCcxlaEZwVtieUtR7LLTpk+CA9bM2HGQR
         /zr4QOPHg71ossENyIszzFeSCZme03G8nbZW1ehSxyRsMVmfSsqYJ7MCnghepmKS5CPZ
         gM/BkY4crhvFyb2jDBzRsq9qrWAeb+SrkzQDIkPIZBAmyOxzPXeEKI5WtY48UZOa/Jau
         T1X/PU3L8GsYnRnZe4A5RyxO+vQJnpMYjr/VrFxO4UIAHyTD7ZoPSmN223PFMbhUZVqV
         IemA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798264238; x=1798869038;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=arXGlUeDTdD2ulDCBpZ97eJVVWYPd4scnSEfdSjYTCs=;
        b=0ZUJcNd8W/i3rf7o1dEdMebe++KleVgeFxAwAxL9mUJwR6o4bnYbGfRtNjnCN3yg2P
         1YW65I6rmSdsEoTm4/tVBs6YOPBkOwEPFbCG7lQ6aGI8vPq+WHsvQH/kBrhqLdXEGqCt
         3u8XsE2PKO3NdxAGk3VdsAtC0enTJc9E0OyzxNWDoULM0baf84tdmibIkn5Aft3SFnh+
         Pkjn9TSv/cTW1hAhlIzwEEFcbXIsfnlg7edatlZ++kNiRXcDiiprk3FRCCN4SRuBs9oE
         zvipq9P0yqZZDOR4sblSaxprHP27cKOqsQHxO87R6FgceLof3eX3Eaxqcz4+Hu6r+E74
         LaOw==
X-Gm-Message-State: AB4q+uGe0kbjoV0cnVtJxj8H3Tuc8pw9O+fqJkYVP5uk7Gx2XGa2MVtX
	NXilSbN4F7cemRXtuRlOAneBPLWD8DyaBQ1F0qvAGjXz61LPit+Yv4ws
X-Gm-Gg: AZFdTZfcRsuBLdOvteDVexEjZxuhPeOdFhe48FgiJg53HS6yyNYVAyeAgzDy2ci8Wj2
	H4IDbDh6t4cJBRPTE/bfioNDrtSMsCZH6CnQT7wLPbBvoQmOb3YcHnb8xW6p5li/3YrErqfu/Eo
	b24EB0LVYZCWMsoCtQbzO12v7Nje8TmPClu6KbnsijYQUAnBUTLlXBlQY9Q9iMqcupKnjlcUQlQ
	FY0PMtScfDPpz/EO60w6KhTqwcb3iLFdtv7vZwuLOXssHmsCDXwkN0EZ27TZOZmQ0y/hCJyhR8y
	/DFM4iVyRWNa/M3ATSyCUM9mOR334dEDHFd1+Q/n7dwkXn0eYY14pe09pkDgBds2Ta6dOj4NCcd
	+p0clNzO7XHk0b57mEvrg+egD6L6Kc+bgP7afFLzOeIk7so6VDEx1G0aCwFMRDTQSj0mWGcxuR+
	LEh8PRp3PZW6FO7o5mrYSQYsNhBGKXKa4fWl/TA52B1MvrjN6O5wT/4bpv64wDhsWue2z0W2Y+v
	CY+S06LOgh1mDisNGXcUKBvabqp0jsf2mW1mb0yEOc43mviKgiXxHtenVfvmPKSH8/kg/gNbyTu
	K4gdY2GZeNgN8wUYDqChTI3wFSzSvcqvFe8DA2ZKrYR3jGBnoSliSzzdr/iQ9iPY5XtxZK0Fo3s
	ZAAW5KX5HU9kkeE8+LYSsadLs1rwfj03Q/iFGFteAWEWu2Bx9/MWJ57JGOV+vOYdhNs8QC/OvTa
	zv+Q==
X-Received: by 2002:a05:7301:6492:b0:389:9ecb:135c with SMTP id 5a478bee46e88-38b145aaecemr15870726eec.0.1798264237846;
        Fri, 25 Dec 2026 21:50:37 -0800 (PST)
Received: from localhost.localdomain ([114.205.61.184])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d10adacf8sm28076904eec.8.2026.12.25.21.50.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 21:50:37 -0800 (PST)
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
Subject: [PATCH net v4 2/3] net/sched: act_ct: check the link-layer header after defragmentation
Date: Sat, 26 Dec 2026 14:50:10 +0900
Message-ID: <20261226055012.2343-3-z2ad0nam@gmail.com>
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

On clsact egress and in qevent blocks, where the skb data starts at the
link-layer header, tcf_ct_act() pulls skb_network_offset() bytes before
handing the skb to conntrack and pushes the same number of bytes back
at the end. On clsact ingress nothing is pulled, but a later mirred
redirect to egress pushes mac_len bytes.

When the skb completes a fragmented datagram, inet_frag_reasm_prepare()
turns it into the head of the queue, so it comes back with the head,
headroom, link-layer header and mac_len of the first fragment, which
may have been queued on another hook or device:

If the first fragment had a shorter link-layer header, for instance
because only the last fragment carried VLAN tags in the payload, the
push on egress moves skb->data in front of the first fragment's MAC
header. The frame then goes out with bytes from the headroom in front
of it, or, if the headroom is too small, skb_push() hits
skb_under_panic().

If the first fragment came in on a tun device, there is no link-layer
header to go back to. On egress the frame goes out with headroom bytes
in place of one, and on ingress mirred pushes nothing and sends the
packet to an Ethernet device starting with its IP header. A BPF program
that runs after act_ct on ingress sees the IP header where the Ethernet
header should be.

A first fragment queued on egress may carry any mac_len, e.g. 0 when it
was sent from a packet socket, so mirred on ingress leaves out the
Ethernet header even though there is one.

Save the link-layer header length that mirred would use before the
defragmentation: mac_len on ingress, the network offset otherwise. Drop
the packet unless the reassembled skb has a MAC header of that length,
and set mac_len to it. The openvswitch conntrack action has the same
problem and gets the same check in the next patch.

Datagrams whose fragments have link-layer headers of the same length are
handled as before. All others are now dropped on both hooks, including
one whose VLAN tag is in the payload of one fragment and offloaded on
another, and, from reading the code, one that comes in on an NBMA GRE
device with outer headers of different lengths.

The change is based on a patch from Jamal. The adjustments to it and
this changelog were written with the help of an AI coding assistant. I
tested the series in QEMU on KASAN kernels with packets crafted to hit
the shorter header, tun and packet socket cases above. Without it they
end in skb_under_panic() or leave with a wrong link-layer header; with
it they are dropped, except for the packet socket case, which leaves
with the first fragment's Ethernet header. The existing tc-testing tests
in actions/ct.json pass.

Fixes: b57dc7c13ea9 ("net/sched: Introduce action ct")
Cc: stable@vger.kernel.org
Co-developed-by: Jamal Hadi Salim <jhs@mojatatu.com>
Signed-off-by: Jamal Hadi Salim <jhs@mojatatu.com>
Signed-off-by: Sanghyun Park <z2ad0nam@gmail.com>
---
 net/sched/act_ct.c | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/net/sched/act_ct.c b/net/sched/act_ct.c
index 342c6a8d49..7b2c80b44d 100644
--- a/net/sched/act_ct.c
+++ b/net/sched/act_ct.c
@@ -984,7 +984,7 @@ TC_INDIRECT_SCOPE int tcf_ct_act(struct sk_buff *skb, const struct tc_action *a,
 	struct tcf_ct *c = to_ct(a);
 	struct nf_conn *tmpl = NULL;
 	struct nf_hook_state state;
-	int nh_ofs, err, retval;
+	int nh_ofs, l2_len, err, retval;
 	struct tcf_ct_params *p;
 	bool skb_is_ours = false;
 	bool skip_add = false;
@@ -1022,6 +1022,8 @@ TC_INDIRECT_SCOPE int tcf_ct_act(struct sk_buff *skb, const struct tc_action *a,
 	 * We also try to pull the IPv4/6 header to linear area
 	 */
 	nh_ofs = skb_network_offset(skb);
+	/* The link-layer header length that tcf_mirred_to_dev() would use */
+	l2_len = skb_at_tc_ingress(skb) ? skb->mac_len : nh_ofs;
 	skb_pull_rcsum(skb, nh_ofs);
 	err = tcf_ct_handle_fragments(net, skb, family, p->zone, &defrag,
 				      &skb_is_ours);
@@ -1036,6 +1038,18 @@ TC_INDIRECT_SCOPE int tcf_ct_act(struct sk_buff *skb, const struct tc_action *a,
 		goto out_frag;
 	}
 
+	/* Reassembly leaves the skb with the head, headroom and link-layer
+	 * header of the first fragment, which may have been queued on another
+	 * hook or device. Go on only if that header is as long as the one this
+	 * skb came with.
+	 */
+	if (defrag) {
+		if (!skb_mac_header_was_set(skb) ||
+		    skb->data - skb_mac_header(skb) != l2_len)
+			goto drop;
+		skb->mac_len = l2_len;
+	}
+
 	err = nf_ct_skb_network_trim(skb, family);
 	if (err)
 		goto drop;
-- 
2.47.3

