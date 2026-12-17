Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797529471;
	b=vdOXysjA8PskJnqmNpkwYZWZ8yb8sd27sezIFPe242A+A4LvtfusweHi2SwrHwh6JPrE
	 D5Jv4U4q+UXw1tkXDsmf7W4s297So8Sf/OXuAaJWsTlGV0YRhhPMaCDV5B2wxN7ii7UC9
	 BvHWjgaJGF+PuP3hjm5deignIoUmD5vlIa/0oF7W5aNi2rQ+I+WpI9/KVmdtcefX+FOAx
	 6g4rm5pmwfBqOsEYZTh81bEa5qA+M7ViYqtZ9MK1NsvgD17Na3DS/RwFpnG6s2sSR0kel
	 7neqBJ1OUXIB4+M9vgSF8n6eQhwt90faeoYKbQ6kAgnhTogCsAYrWf6XFWnpxXwPFlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797529471;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=1ZejPwrMSvidPb9ubQz+LTB+XN/4T0z0Q1LGta1cnSQ=;
	b=qgXxDbcgaCSNpo6Rn13IfDgMvVFxkDlMa2UV93uVgvrUcVFRoWTr2tLoB0wsRvvtFs23
	 aefcRz60N6i3CHncrFqwSXRef5S1tS6in14m4l3kMZqGmXsvM52My3qq8RMghuiGBERHB
	 YkBuOuLLbhgUXtNGw6sytW6qBTSblWhUJZQZkEUb+CoSkQEi00v2ukAeLAzcxtS6wfDDb
	 mcS0b3jmYShon6U6AUrxqpxrI7kFto3BWAClLZMg1ZJOBil2U/+pTA1XXuH+RE6IW678N
	 Cv9SyF1cCkmpPU8OW6JAVWXhNrsC/mWvw8T89rm/320QiBE+3dxPSpI/QuekRim+Szg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=dSmcKg31;
	arc=none smtp.remote-ip=209.85.222.169
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2963606A331
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 17:44:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2963606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=dSmcKg31
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-94c3441515fso113574885a.0
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 09:44:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1797529470; x=1798134270; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1ZejPwrMSvidPb9ubQz+LTB+XN/4T0z0Q1LGta1cnSQ=;
        b=dSmcKg31U0kR8ex2K4H1g5jNri5468OFOMXGg0gkOS+QwnP2Oh0kuw70CWcbVycfXY
         6vTFWHcbVv6o9465ECUyExqR8tytuk5iKAUR+l3A6zjKZ3aCHx9SkQW4Uf0LadKJYFIr
         WcDHwMt4sdxzam3rxKluT7TiUZ+1xQPRTi4AU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797529470; x=1798134270;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1ZejPwrMSvidPb9ubQz+LTB+XN/4T0z0Q1LGta1cnSQ=;
        b=aQtGMAYZqQzoLL0JgVAYFIqcjDL8DUqjJaynWDE0WMNX/f6SJhbuSv9HifhfXs/kuH
         1tymTf7APlNbbnUrUu37EATsll38n5kPh0hH55kAmBLmd0ib6IVK/u+elaFf9UDe+XYC
         OBCO1WjTmn+CGQkdDigw94aK8+wIo+Qdi/Y0ms+EaFnP//LTYinK0Kyvc0ztiMgWCkgk
         cejkg/cYiKr5ergFFKQEhOpzZKUSswWzp9CbZc9AEBKogcPyBEhlxED3ENLKIzYArsPx
         R5lsRh3AgAYvqSYJeY60vL1a1/gJQbjuaAeOBfMK0GNU3EtukzBbRzGjCR1GVv1i6sQH
         KViQ==
X-Gm-Message-State: AB4q+uFTC9fxUBW0XW7PQhearkGX4bMpXklSbI6eMdTqAiNkpoo10PHy
	Et84lOkY9dlXeseQ3zNjTUzDuvI6vR2PqJ8vn2PmjoACsNypBEj23mX5tPv/zAsm32+q5IoXyry
	vg8FaHQ==
X-Gm-Gg: AZFdTZeMKVtMiY0vbd+FmcCfZ6WnfLfQiA48nQjnihk0+aw5WB8WrrPGorT0gPmm93c
	adWJr+tq8BmmOodD1iSzjFp1/qZ2ZB0tkWZhEdAttwpdS+LXcujt1kdIjUtYa4QSkpO3TRWYjEJ
	Xbv7yLdS2pjQy1EGmJdicGeQ0WG8KrMzdgBdgq4OaOFoSfUJzmgFDj+9xOPxjfp9kI5Wc4PVkfQ
	ZBlku3Jw/7A3zciaTG7OuxiiUrYDtdC7NPwfPWI2LSJWJOzSZyAkpplyDGolfJYRndx8SfDSxce
	dwcGTLoJd+XXj/ej4jr8gAP/ieapD9JPlKFGG7a4hslR6kHexnwsPw9oeIM67RCAmdvqpkFaiGJ
	CHFk29YZEvo7tr2ADMNAf9e+DTIVuqPYRS1VsuXZ6+xH0PTPEdx7ncepeCCJevZNik+IelcUDLD
	cJcqIqOHV/flQrhzgj2Ef9/ZUPq0gn9JRxZLtoSHJn4+ROWtkjO7k1FKUP15BbowN44jkz+Ply3
	/WCf51ww5npjr1HXddvyWko570j17ZLqY0m6oHhkb1jThlGlp5EBR7D+pgl9WM3fPzQVerFQH8d
	z0w1s0s1sQoaiHWTBhCk+Yr/d+wDn9nBOTk6fMWb+TN0Scbr02eX8mJ0c6t9HmC3QUULFg1pblb
	m+GHmUTxBx45oigVFVVMfNPvQ/czIQFKhkSsrOEaRQizA03AzFvNNcjWceKI0sv4oEDKJKlMs45
	sSTT9SVbmazW3n6Yd5eRjY4g==
X-Received: by 2002:a05:620a:2a09:b0:94c:9eaa:3e28 with SMTP id af79cd13be357-94f12e8e1b7mr402907685a.27.1797529469832;
        Thu, 17 Dec 2026 09:44:29 -0800 (PST)
Received: from tg.tail33bf8.ts.net ([174.94.28.232])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3e554674sm461717185a.16.2026.12.17.09.44.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:44:29 -0800 (PST)
From: Jamal Hadi Salim <jhs@mojatatu.com>
To: netdev@vger.kernel.org
Cc: Jamal Hadi Salim <jhs@mojatatu.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Jiri Pirko <jiri@resnulli.us>,
	Willem de Bruijn <willemb@google.com>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>,
	cake@lists.bufferbloat.net,
	Victor Nogueira <victor@mojatatu.com>,
	Stephen Hemminger <stephen@networkplumber.org>,
	Vinicius Costa Gomes <vinicius.gomes@intel.com>,
	Sashiko <sashiko-bot@kernel.org>
Subject: [PATCH net-next v19 1/4] net/sched: cake: return the classifier result to the caller
Date: Thu, 17 Dec 2026 12:43:53 -0500
Message-ID: <QDISC-BA27.v19.r0.20261217123841-1@mojatatu.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <QDISC-BA27.v19.r0.20261217123841@mojatatu.com>
References: <QDISC-BA27.v19.r0.20261217123841@mojatatu.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Preparation:
cake runs an optional external classifier from its enqueue path and then
computes the flow hash inside the helper. Have the helper return the
filter's overrides instead, so the caller owns the flow selection.

This is preparation for the accounting changes that follow. Packet
classification and flow selection are unchanged.

Link: https://lore.kernel.org/netdev/179269577009.3135.5221412623031392098@kernel.org/
Reviewed-by: Victor Nogueira <victor@mojatatu.com>
Acked-by: Toke Høiland-Jørgensen <toke@toke.dk>
Signed-off-by: Jamal Hadi Salim <jhs@mojatatu.com>
---
 net/sched/sch_cake.c | 34 +++++++++++++++++++++-------------
 1 file changed, 21 insertions(+), 13 deletions(-)

diff --git a/net/sched/sch_cake.c b/net/sched/sch_cake.c
index af8d82005396..694d1c2f0293 100644
--- a/net/sched/sch_cake.c
+++ b/net/sched/sch_cake.c
@@ -1717,18 +1717,23 @@ static struct cake_tin_data *cake_select_tin(struct Qdisc *sch,
 	return &qd->tins[tin];
 }
 
-static u32 cake_classify(struct Qdisc *sch, struct cake_tin_data **t,
-			 struct sk_buff *skb, int flow_mode, int *qerr)
+/* Run the optional external classifier; true means a terminal drop with
+ * the reason in *qerr.  Otherwise *flow and *host hold the overrides.
+ */
+static bool cake_tcf_classify(struct Qdisc *sch, struct sk_buff *skb,
+			      u16 *flow, u16 *host, int *qerr)
 {
 	struct cake_sched_data *q = qdisc_priv(sch);
 	struct tcf_proto *filter;
 	struct tcf_result res;
-	u16 flow = 0, host = 0;
 	int result;
 
+	*flow = 0;
+	*host = 0;
+
 	filter = rcu_dereference_bh(q->filter_list);
 	if (!filter)
-		goto hash;
+		return false;
 
 	*qerr = NET_XMIT_SUCCESS | __NET_XMIT_BYPASS;
 	result = tcf_classify_qdisc(skb, filter, &res, false);
@@ -1742,17 +1747,15 @@ static u32 cake_classify(struct Qdisc *sch, struct cake_tin_data **t,
 			*qerr = NET_XMIT_SUCCESS | __NET_XMIT_STOLEN;
 			fallthrough;
 		case TC_ACT_SHOT:
-			return 0;
+			return true;
 		}
 #endif
 		if (TC_H_MIN(res.classid) <= CAKE_QUEUES)
-			flow = TC_H_MIN(res.classid);
+			*flow = TC_H_MIN(res.classid);
 		if (TC_H_MAJ(res.classid) <= (CAKE_QUEUES << 16))
-			host = TC_H_MAJ(res.classid) >> 16;
+			*host = TC_H_MAJ(res.classid) >> 16;
 	}
-hash:
-	*t = cake_select_tin(sch, skb);
-	return cake_hash(*t, skb, flow_mode, flow, host) + 1;
+	return false;
 }
 
 static void cake_reconfigure(struct Qdisc *sch);
@@ -1763,20 +1766,25 @@ static s32 cake_enqueue(struct sk_buff *skb, struct Qdisc *sch,
 	u32 idx, tin, prev_qlen, prev_backlog, drop_id;
 	struct cake_sched_data *q = qdisc_priv(sch);
 	int len = qdisc_pkt_len(skb), ret;
+	u16 flow_override, host_override;
 	struct sk_buff *ack = NULL;
 	ktime_t now = ktime_get();
 	struct cake_tin_data *b;
 	struct cake_flow *flow;
 	bool same_flow = false;
 
-	/* choose flow to insert into */
-	idx = cake_classify(sch, &b, skb, q->config->flow_mode, &ret);
-	if (idx == 0) {
+	/* Classify first: a terminal verdict means do not enqueue. */
+	if (cake_tcf_classify(sch, skb, &flow_override, &host_override, &ret)) {
 		if (ret & __NET_XMIT_BYPASS)
 			qdisc_qstats_drop(sch);
 		__qdisc_drop(skb, to_free);
 		return ret;
 	}
+
+	/* choose flow to insert into */
+	b = cake_select_tin(sch, skb);
+	idx = cake_hash(b, skb, q->config->flow_mode, flow_override,
+			host_override) + 1;
 	tin = (u32)(b - q->tins);
 	idx--;
 	flow = &b->flows[idx];
-- 
2.43.0

