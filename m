Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594236;
	b=Sf7l9Sa4J4BYftaXJLiJo8CFsnsplbiBTvZNLi2jw3YhKJIVP5HYu+owkf2XlYOMZCI7
	 wKPXQw6BcsKI5g6DcBKHyYOQEsAOXmWsqX0S6lGohrU7lqrwDZxDrUuAw6QoKxxcS9WA3
	 7LnXNIDFSq6jEeIPuJJiPivy2OP2mI80PhoRRg+b0TT5X/rEOKR9D1kWHo6q5VNmaZLYK
	 zJLKpFlj7Uzy791qTv/UVNnFThQ52xMQ1SoLZEZhFsiLufilpAs5l4DyEvhPiYNv/9qYH
	 fGLey9hmsJk7QejkU+gwMuYdki+b475Zzn+5DigU1tPp59Rp45Pj/vQYDHZeqLN76KA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594236;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=9g5Vr+RUKwgy3kL9bqRbICUveraCdWlR8ipZzw2CnuE=;
	b=NmL+8zAEQtUoR1aU2seWjcI0WGj6fyLsVu/PBlq+mTqxfyC42/AlQ0DQKzxMHRBvwyw0
	 WofJPoRjieZjlglJqO7uMBgVEdFrZW51HAAjLJescGDK8POqcezaX7ud7a9W92vQRBiTv
	 02A+mV6UFuYaJtuxxKTzuXd/qFnPE1CJMUBvJkCosKf3troDEagSthFS5s/Vez3Gd2woB
	 KZ0Iqc/FzoJSPJCFT6jYCp/BPx9n4j5K1Sl57v22PrGwB2tD2SZKwsqy3IraNSV4JxMIh
	 tY/b5GbXdkO1AORJSrKcZ1qggBXiIpxPsLWhivF54HCMo9Nf+gOqjObZPoBEGYNzNXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=QQEyqusH;
	arc=none smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89696606A32D
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 11:43:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89696606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=QQEyqusH
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6c92a83cbb1so2741640a12.1
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 03:43:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797594235; x=1798199035; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9g5Vr+RUKwgy3kL9bqRbICUveraCdWlR8ipZzw2CnuE=;
        b=QQEyqusHBs1Pqw2z6Tmz5KfPGKypxkE8/eurTiBe+GbVc2tE68AGIclJ+xOK+i2gFD
         KBARoaHlpUV8ap2iS3TgJUvin96HiWgHfYv5Rjmm4xBs7pc2JV6WHwbEZ5YNSZnHL3Iz
         ay1CdoUYLKD0okxuQTylqCK/ildkwLRDfeNHwbHykMEmFvWWW2NCCOo5xJyifHxxI4O6
         /jWdAgSXYkXkd7bpEULCLyC0lbNHmABTeW7P15UPfkHGWbXWTEMkASLhHYva0cviobvq
         eD9tACPfXxBINOvQFUMth9c53bl4L7yCK82F3ivSHktu1LaQhH7gxIGX+HsAAU2Acbr1
         YIQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594235; x=1798199035;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9g5Vr+RUKwgy3kL9bqRbICUveraCdWlR8ipZzw2CnuE=;
        b=Hxt8IW+R3viDEBRk45vmgieVRtrJjhxjS5+hER7B/VLEWretSc4UQxWfENyXXJblaU
         yfYpLilpke9gNCt+pDj+a6XaToYVXS7CgdGeTbLKWQuFjdF9o3YMPyXM1IBldoENRsxr
         iDvxy8nkCJgX0zZLBiCyvsO3Vhr0gJYxfAF5AjhOMJ3ZwCH6gxnGOcIpk8XwLGtqs7wr
         NS0jELD5GZJV+8cibZCfWqAxNWXB9I/p5FtcAOioD4cLD2vUAvukiecdl3KrtLm+JaxU
         UNMDuYtdyBkC5nkCdttvNHONKfwuRlt2Hvxob580dzAozlQGpm1br5mgELW9djgdGk0W
         34JQ==
X-Gm-Message-State: AB4q+uH1MKnWV6JugdOQ4eSctmjH37JMZ8iwLrTc1BvrcitinLTrF/hV
	L8p+45gQ8rhaZcW92VBveCDG01q22xcfCKnXFMaDq1GtKbI2V3JLn28NCPX7nHgHmA==
X-Gm-Gg: AZFdTZcFfGY4ushbiedC2ESCT0xr09K61HyOsaL6UJOteYI9WjGXglU7NwE/JWgze/S
	+6SJu8kLjpLGKzJeL6zGgKzplZaL1OL7grCM/6BctiznfvbEjiXSDoftL3/H1i/4bHNKzoUBQYw
	QS5+gWZ4wzbujpGWb0eMkJEDI+NipSkbKYFaYbXPWcmzycUE3T3BXjjHGrD30rXqaZrnz7F7SgE
	aJodkc6OmUeTMVa9UvKlTlxBbtEw0MqIuzkNecdHHWh541V859Dv4XvVCsYK7G1CidHakuPbfBQ
	a9sgf9v7ul00oS+XRLk9NJQuUYHI4EJ5fvfcoAJRE+J+6rsI+2GdmW2ylorxovL/oSO7B/OcIDd
	Td8mLFm2OXQgv3IcM0RllKu38UsKI4M2T2BnRraiB/B+CTuLgg3fzlHOTgLrTjl2FnXwnN6b0Xj
	GhM0xvvbKSRX0vXgOSAJAQySScDm36CkOJptDe8jrbDj3K8W/4EOoHH+QeGMzY8bOlq5bewgFMD
	T1cNrfLH0IECTgPLtl+zV5F7M24ShYiMey/R8WTncvNQU2AKtXP1lm5uCTiNO0SiBAdZRM4N+QG
	f/XV97ARE66Fl8ejRnvMlgjTEno0na6N5SK+s8rO/93UX6eueUUaAwn4lysMCnQf5IXN52jN86C
	Zjr/F53AKGuva81fY8CeRAK/2tCLJmzdi5CrJrar7yUahveA/I4hahaJiOfoWYA7NXIOV/XC3NK
	4jPbdlVv+Qh0aBa7NrM1pS2pf+r8feeUTB5eEpS9CWROuJknKKryv8mhANef5bgQ/GjQAl1AaAJ
	nawu+H4qLlHaqkVW42DJiDIf34I9nTeVOBN8nHL0kuSBoLG2VW4VWHCqCAf+IiRwWnv0qhzOJ4a
	Abf4rT6t+waHjUCTODLQh1MedXyThN33BiY=
X-Received: by 2002:a05:6402:2113:b0:6c1:e2d9:c7ab with SMTP id 4fb4d7f45d1cf-6ccb013b79fmr1056318a12.30.1797594235057;
        Fri, 18 Dec 2026 03:43:55 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.144.124])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c971a5955fsm2809935a12.27.2026.12.18.03.43.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:43:54 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: olteanv@gmail.com,
	andrew@lunn.ch,
	razor@blackwall.org,
	idosch@nvidia.com
Cc: netdev@vger.kernel.org,
	bridge@lists.linux.dev,
	willemb@google.com,
	kuba@kernel.org,
	pabeni@redhat.com
Subject: net: bridge, dsa: a TX-only signal for TX forwarding offload, a proposal
Date: Fri, 18 Dec 2026 12:43:54 +0100
Message-ID: <20261218114355.1184710-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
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

Hi,

skb->offload_fwd_mark has two meanings. On receive a tagger sets it for
a frame the switch already forwarded (dsa_default_offload_fwd_mark()).
On transmit the bridge sets it to ask the switch to forward the frame
(br_switchdev_frame_set_offload_fwd_mark()), and tag_dsa, tag_sja1105
and tag_vsc73xx_8021q read it that way. A received frame that reaches a
DSA user port without going through the bridge's forwarding keeps the
receive value and is read as a forwarding request: tc mirred redirect,
an ifb hop, the netfilter flowtable, nf_dup, OVS. So does a frame the
bridge marked that waits in the port's qdisc while the port moves to
another bridge; it is then forwarded in the new bridge's domain. In
QEMU with dsa_loop and the dsa tagger, the 28 frames held that way in
one run all went out as FORWARD frames for the second bridge.

Clearing the mark at each of those sites does not close it: I found
more paths each time, and clearing it in the bridge for ports without a
hardware domain makes the bridge send duplicate floods on drivers that
set the mark without switchdev_bridge_port_offload() (adin1110 and
icssm-prueth).

Proposal: a separate skb bit that only the bridge sets, in
br_switchdev_frame_set_offload_fwd_mark(), next to offload_fwd_mark,
and that is reset whenever a frame is received or scrubbed. The DSA
taggers read only that bit for TX forwarding offload; offload_fwd_mark
keeps its receive meaning for the bridge and switchdev drivers. For the
frames already marked when a port leaves the bridge, DSA would send
them as standalone frames when the port's bridge number no longer
matches, which needs the bridge number in the skb or a reset of the
port's qdiscs on unoffload.

Is a new skb bit acceptable for this, or would you rather see the
bridge record the request elsewhere (for example in skb->cb, which the
qdisc layer reuses, so the qdisc case would stay open)?

Thanks,
Julius
