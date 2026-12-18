Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797619544;
	b=e7lEkoweFl+dzKruJ/rsFmBTG77YrDGQEc3Prn6RTuvnD+EvsSevff+m2BYDj4GxJPkS
	 ao8E4skzDW0XaGa+EjwVD/HIe+mLjXm4FBP2f+TkokzDTQ8oC87T2XzzOpzuM6kxMogXY
	 K/db8k4DeTo+pTjmbHDKWAv2Bj8cfb2vWK+IELXRa30w/5+nAx9nD6nOdlKtXawKJBLT8
	 S3lWmp48CWaY0Tfa44r5NicEBCld1wg66axS85jfn46/J3Rcvo0nIGT4t25Zxld2pWyXJ
	 V2lCXKZikfJdMcLcGRV9RJDL0WJ2gP0vkOFfNL4R0Jr5xRVhyXUt6A6C6puUWJmlVSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797619544;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JWLOgZC2uZ4Xbvk4lKOnsZluWpDTVAk6X/sKCVBjb50=;
	b=oxk6w3W3jlxogLv1prUZBFPcnYLh1CvH75rCRAdc3PGNtmT6dxaBJsYo7lMn28fODG/W
	 4ElfUFDKOTDKH7BkjOqBG37gwc+Gk3akSDo5C31qtIguuiCX2MRCP97aplzx+QJxiFugN
	 +7gZOnkRU/Rcn/PS/vIPxQLE39HIltTxf4CqGZvTAYEk5HzHJhMgNGEfwiHKwuh0pfOLE
	 /ueZhYFbFpUkBUbnlQqbXH2M3xrX+uJIKdikaMmhDDkDxwyn71yC0LBOI7is9w+DXzYxK
	 Kxx7aDfQB/A9N2bEpQBTPtQUhrSRfmrufsOOuaB3p1NiwHoSbq0w9odZQ+5lI3AIAgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=hhe4rCs6;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD22D606A32D
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 18:45:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD22D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=hhe4rCs6
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c5690bc00e9so388066866b.3
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 10:45:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797619542; x=1798224342; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JWLOgZC2uZ4Xbvk4lKOnsZluWpDTVAk6X/sKCVBjb50=;
        b=hhe4rCs6RjnUkwrqi98FqxVo1Yi3+K7islrQtj6xGjSWh4qKndI5JYsMcSQ/Cj5vaj
         174SIqHSlApePRuhjcOmyHMRGFwoRKeRHAcMUWQ3EGmEVrRGSjLci+Vktxib8UZKF9Zn
         7iyXz7tZ6fCzXbegKXnW0YZenqHXzDb2cbWmv5toARj3YCtwK/XNfGVxKdNlaSdz66Oz
         mUnQ6yXt+2ecnMbOSAPmg++fa2O0Li9WP9K0Y5PaM9SBivw6JUwRYOGmdsZC7p7kCR7Y
         hV/B/tuLhN5sX7YnvMBCgkYs5BLu3aILCB97tH3jQBUzS6hvU7NkzbnCOmcL1RdHBQFh
         gGIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797619542; x=1798224342;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JWLOgZC2uZ4Xbvk4lKOnsZluWpDTVAk6X/sKCVBjb50=;
        b=TvK8AujnwwN5Qdv55+t6IH/3AnqOWHEUwzekbuFObDLrNBVc8oseJPauyy7mC5otqW
         hMfLL7qyzJ/MPTK87WGx4sGQNynxHn5IXhQBx7vyPsR2d8zuBqcAFSotuAe9k/9lsx5h
         uYoHQDAGRkEsZhRLxktfAzFm8SJUvXhWGfuOTWwgv98JFuMJiFNn3A6eBjZ/xmRd7F1o
         8IDH/JZgRM9QCxYKIjCfUCCRFxFIYlkEGpKy8QP5rakWzEF77NfsU0VbCc7+wVMm+zMb
         HupiK691I0/knv1cwf7iqLWF+cyitzXSpFmpSsLHaobjh+43Q1LNz5Gdh8xzdBJrbIpZ
         Rc2g==
X-Forwarded-Encrypted: i=1; AL+hErGGeV+1ANr6S+5NKrmh1vvhBEiSLw8Dlbli0CyChNaiJYRIkBHS3qshSbtQkxydbup4GiPDOI8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGH0VQIl+kb4zC1xi/1ZXWwNa+Xsd+7y46NpZdr0lVL5z1AKZeL
	S/50oScELFYg58+Rx+g3/cSuxIJ9jMUJsWb77tx6bbdgo3+xrD3OEJjPREGdWG04VQ==
X-Gm-Gg: AZFdTZcml9hcc+I4nuYB3MG0FyLd3G8wknc5QHIMqg5PgoE7DBH1XxFGSPYN3shgD+M
	EI53omXbDmm5lZt030QtWhJDgA59KGdOYda4LCCml3eKg8E/O6gxoE1fvJndXI590AjEPqdL6qd
	vMvCJdOTRAum8iZfK6y2cKGlrfAWb/COYAobbn//4W11bqmp6BgWOn2gkAxE1lTYhFL0yneRTv8
	Yvcs6JoUQiKt0qflJPqP8e2S7XBHiCtmE0XZpv4v89Ps+O+/XRB2q4YDKAF3MUzoVfGlCx0untT
	Zhj/fhfV1o6M8w6lsLwDf/jGC6VtHuOTpYL0XmPFYuUiQ+65Ok8t+sb29FRO+6cN/80zYl6sVWQ
	oCUO6fcCcDIweI6iTNYjzrQuahHG/RD7hjjRE9fjhBjgUT7WIzTSfXPXjufYIIldwaTSOLvsPvI
	AZPPTf0nMOxoA1i6zzxq6ZLUiRAw0ub5h+iyMR2e2lLBCDJyUsBe/hiEKfeNG+vvljR1Wbux3Sv
	ZVQYLM4t65ncCEe15JYRGQ5/J7RP63lqMiKPy3ccmlMc+8keHNeIKiVk8xf8A5xmwc4+0hIN9XM
	Z3S/9qWOthpbw4YIVLi+ZVr9qKs/VfJjFvPHDJm/TnbyNOT1eWpCpMUVxdm/B8hSLCo5GzuNUNw
	D3mfc15EPW+BWVoDXdOeyiqaSFOd3Mcztx0XpvgFj/nLvT7OHNDtxDO8xeCfJU8a4YTT4Boi4cQ
	LNUt00l/8FrMkUhwIKjiR+n3wSj3K0teqoJF9ariPcqMRENULGxYs6fkuNnSy+Q703eryKOEwSh
	goBTY90XzEVzu3VEoNiUxddJepNaRU9W1NGyXjlaeKhmrfrTW36mhUDLAydoOVIg/NybPPilzlR
	d5n781CMo/JWVLcfE+X8MMtG6aycnJVsk1o=
X-Received: by 2002:a17:907:b420:b0:c56:b3da:c0d1 with SMTP id a640c23a62f3a-c56bfc06112mr272044366b.19.1797619541928;
        Fri, 18 Dec 2026 10:45:41 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.144.124])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599117b734sm15305866b.34.2026.12.18.10.45.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:45:41 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: bpf@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	willemb@google.com,
	ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	shuah@kernel.org,
	posk@google.com,
	dsahern@gmail.com,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH bpf-next 2/3] bpf: lwt: keep the inner transport header of an encapsulated packet
Date: Fri, 18 Dec 2026 19:45:30 +0100
Message-ID: <20261218184532.1340667-3-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218184532.1340667-1-julius@bairaktaris.de>
References: <20261218184532.1340667-1-julius@bairaktaris.de>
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

bpf_lwt_push_ip_encap() resets the inner headers to the current ones for
every packet. A forwarded IPIP or SIT packet that is GSO already has its
inner transport header on its innermost TCP header. The reset moves it
to the transport header ip_rcv_core() set, the header after the outer
IPv4 header, which is the middle IP header. qdisc_pkt_len_segs_init()
then takes the data offset of a TCP header from the source address of
that IPv4 header: below 80.0.0.0, in 10.0.0.0/8 for example, it is
below 5 and every such GSO packet is dropped as
SKB_DROP_REASON_SKB_BAD_GSO; other addresses give the packet a wrong
length. The reset is there since commit ca78801a81e0 ("bpf: handle GSO
in bpf_lwt_push_encap").

Keep the inner transport header of a packet that is encapsulated
already. Its inner network and mac headers still move to the header the
program pushes the encapsulation in front of: GRE and UDP tunnel GSO
find the next level there, and IPIP GSO segments the middle header as a
packet of its own.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 net/core/lwt_bpf.c | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/net/core/lwt_bpf.c b/net/core/lwt_bpf.c
index 34eb62da18e29..7cbb701c8c90c 100644
--- a/net/core/lwt_bpf.c
+++ b/net/core/lwt_bpf.c
@@ -685,11 +685,18 @@ int bpf_lwt_push_ip_encap(struct sk_buff *skb, void *hdr, u32 len, bool ingress)
 	if (unlikely(err))
 		return err;
 
-	/* push the encap headers and fix pointers */
-	skb_reset_inner_headers(skb);
+	/* push the encap headers and fix pointers; a packet that is
+	 * encapsulated already keeps the transport header of its innermost
+	 * packet as inner transport header
+	 */
+	if (skb->encapsulation) {
+		skb_set_inner_network_header(skb, skb_network_offset(skb));
+	} else {
+		skb_reset_inner_headers(skb);
+		skb->encapsulation = 1;
+	}
 	skb_reset_inner_mac_header(skb);  /* mac header is not yet set */
 	skb_set_inner_protocol(skb, skb->protocol);
-	skb->encapsulation = 1;
 	skb_push(skb, len);
 	if (ingress)
 		skb_postpush_rcsum(skb, iph, len);
-- 
2.53.0

