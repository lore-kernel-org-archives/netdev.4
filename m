Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589367;
	b=R0ZltYakGWdBYHTS+v1ae3T/MqyU4JVIpIfjv7BMI+mZ6BrPCdnbxch7pyTflH4erBf5
	 dM4F82gAJmrY+7wtLAn6E6Txsx674cP3BlSsiboWxANN4LpqKsRdp1hrqcCuwrvpZ7pIH
	 kj0XYjWm06Jdl87NP9qX0KjcixGT+pUrJ2u658J9OeMpdIkfDH/sNyYdM1OJu+VkAOidJ
	 1yCU1RFAhwVTSI8rC7NZQjGt/LAE+ZQ6VhxZjdAvxBQx0poIAfk9EpJSeBkylY7A+Xern
	 aWmt06MBO4tQHDQB3RM2WTx4MUWKkZydGX9OeFEt9WDJAJC/jbPlyvzHQpjG3py19iA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589367;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=z9TUp3m1tyMY8Aq8BMUBAloljgFa/HwyKdpTLddIMMo=;
	b=D6F0fKfwp2BDMObVxZXOMzlkHaHJan8qT1UN4BsYGlOT/g70FzuwhfrkMId4zX2UkHFz
	 ZC/2wDPFJN9sBGO63cDw4VQAFIna+mlI2Mp/23tVsvsEGnjDY+EKVA9q6XyDP7HtBaYNc
	 O/B2XJFSkBv2kmoAZva7iFQDYfdtlN3DwL5StR9ioEiT4IBAr2dzyLvHXCBdG/56SiNab
	 kf09BvFlPcYV8QXxGL5qzgq+oGg/PM+2IpyldEet664CVy0R2KkA6czHKngMKZgiDj9aq
	 hHjoRct+lnt22Wzc06Zy9XK+dB5TRbvw+SWHAwA2XOckKXBebMQQYaFejElnZDOAv1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rn6I8zln;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63ED1606A33D
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 10:22:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63ED1606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rn6I8zln
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-386b3524415so212365eec.0
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 02:22:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797589366; x=1798194166; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z9TUp3m1tyMY8Aq8BMUBAloljgFa/HwyKdpTLddIMMo=;
        b=Rn6I8zln0pIH3tBejKV+saG9YRDxOzENNUMHXkhgD4nySNwbn0c+ICGyRNSCNrCQWm
         YCBRSBMB5eaNrArPX2ohDFX24jPj9EC/vULuzLUo8hLg5qmF/DuH3CuvXbqgQ++LPBlB
         IeAfYhqrslCvsbgLDbcquqaVz8CjSqY3G9UCiLIoP/1Ni5nQqOqkMKZIh+0L1u7Owbz7
         JmH1aROF/rrm2hUPe+cNdmgExtcjhD3bC0LtbRuDKrtNmDZf3mZnJoRZ9bBVOL2uSn8Z
         riRxVTjmMhE3qR7vU30qg+uyWgsXMDGk9zrmlxfPML09A17O+m846iJLxNBfVamxZrFn
         BbrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589366; x=1798194166;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=z9TUp3m1tyMY8Aq8BMUBAloljgFa/HwyKdpTLddIMMo=;
        b=xfzfE4c441AUrPrBeN6OCkbA59oNJrR8I9S8A9hXssElSNQbPhpTAgF09UOwD8j6vq
         bthmxwbMF+GhToQmTvjuVGdDQP0UcUDalzS0EnV1upqMtujnBB5VYOSTLRhLMZJ1Ul9R
         88441WoMgvMsdXmjUYV3/3mVNcqW2scuYO6G9hta7CPP86fdsEl5lbB0HNnM4lPrEils
         zCNGQddN0ZHGVX/dA+zdTqV724BH+5SyiVjcFJf3KkPJFor2n16+OP3FMQN0F/u/Egwg
         E8/e799nhxcCHkluaxhP7OCyd/zIh3duUyy++htz3oUwvL3oGGC0V/k/z/L0wNzDm+Qu
         wmbQ==
X-Gm-Message-State: AB4q+uGOE0o43CzBoT8A2o7W/4ijrybkaklEXc/kFMdM9mA1Y3SC1rEU
	AOG6QG8GypNbqxxp3A3ybbWLg03EnIUy+rbnBH6umWmpCgfjUdFNKZD8
X-Gm-Gg: AZFdTZeQDzyY71YRwgAmHZqTXsuxHKy72WWpLuqK2DA46xM3iulCmjRXHWjfLduV7/I
	Be6dwT41wycBmHwVl/+yCN4dPkHwkBEAgZmpvlwt3TLjD/L0ESQ+l3gAcvTUbKbhs655hNBtQ2y
	jOWPn3ob9azMnCF7ClcalxDfCS6pCQdpJfSAw06M1DQyQvOrZyjtTyoWr+Yqt7MYV6lBUzMFK+h
	Ex1YgeYy5Mu//2lChXmvuneY67UfhCf9yZcYtxeEziCgtFwvtTItp0tKUlCz1ILX6Nhf+vXHT6G
	XF+Zc0E4juk5Fag2oyMI6B7VDvQ7bz5Q3SwTV0lUzXVv+6oShh5Wecp/nDJ6c8/nxWIvWmW5du3
	d1ASxyvAryCSWXmwF19MDKAj/ykpm4IZ3HzhzVetZpMMtWV158CZXs1SIizg1pebG/Py9Nzeeu9
	k67Hm5/ysCeGavo8EBmMaWMQXNXGz/mGLQud1D3ckl8NROWyN6gEw45BmwYJtBP0etJ8GVp+aAv
	Ag1rOumD0K5KI946pPcQ9fPPRWqY94u6s5WRAxQLY56GjSEZcTQyIa5jlm1KsLZS6/ORx9OcZec
	QasgcKkrNRAzwg+Ewiarg83YgLyDNJtLq5ozhaESQVo8x6qcH6WEhEpVfUVabIKe8wHNaM4Gj5s
	KMhT8h+5DtivUlEI1VH+9v7rqyM8RDDDWg0T0ucMVK7og33Z7l/7FH+9C
X-Received: by 2002:a05:7023:c9c7:20b0:1b5:d170:5b5a with SMTP id a92af1059eb24-1bc09a5c86amr6019654c88.2.1797589366345;
        Fri, 18 Dec 2026 02:22:46 -0800 (PST)
Received: from localhost.localdomain ([114.205.61.184])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a619ea61esm25202610eec.2.2026.12.18.02.22.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:22:45 -0800 (PST)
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
Subject: [PATCH net v2 1/3] net/sched: act_ct: restore tc_at_ingress after defragmentation
Date: Fri, 18 Dec 2026 19:22:23 +0900
Message-ID: <20261218102225.148646-2-z2ad0nam@gmail.com>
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

When a fragment that is not the first one completes a datagram,
inet_frag_reasm_prepare() morphs it into the head of the queue, so the
skb that act_ct gets back from nf_ct_handle_fragments() carries the
header fields of the first fragment. tcf_ct_handle_fragments() puts
the tc control block back after the call, but skb->tc_at_ingress is
one of those header fields and stays as it was when the first fragment
was queued.

The first fragment may have been queued by act_ct on the other hook.
If it was queued at tc ingress and act_ct on the clsact egress hook
completes the datagram, the skb leaves sch_handle_egress() with
tc_at_ingress set, although __dev_queue_xmit() cleared it before
running the hook. A mirred redirect in a filter of the device's root
qdisc then takes the ingress path: it does not clone the skb, passes
it to the target device and returns TC_ACT_CONSUMED. The qdisc
classify functions do not handle that verdict, so the qdisc enqueues
an skb that has already been transmitted and freed.

Save the flag before calling nf_ct_handle_fragments() and restore it
together with the control block.

This was found with the help of an AI coding assistant. I reproduced
the use-after-free on unmodified x86_64 kernels in QEMU with KASAN,
with a reproducer that I can share privately. With this patch the
reproducer shows no KASAN report, and the reassembled packet is cloned
and redirected as it is when both fragments go through the egress
hook. The existing tc-testing tests in actions/ct.json pass with the
patch applied.

Fixes: b57dc7c13ea9 ("net/sched: Introduce action ct")
Cc: stable@vger.kernel.org
Signed-off-by: Sanghyun Park <z2ad0nam@gmail.com>
---
 net/sched/act_ct.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/net/sched/act_ct.c b/net/sched/act_ct.c
index 7602733d7f..96df055d80 100644
--- a/net/sched/act_ct.c
+++ b/net/sched/act_ct.c
@@ -852,6 +852,7 @@ static int tcf_ct_handle_fragments(struct net *net, struct sk_buff *skb,
 	enum ip_conntrack_info ctinfo;
 	struct tc_skb_cb cb;
 	struct nf_conn *ct;
+	bool at_ingress;
 	int err = 0;
 	bool frag;
 	u8 proto;
@@ -873,12 +874,14 @@ static int tcf_ct_handle_fragments(struct net *net, struct sk_buff *skb,
 		return 0;
 
 	cb = *tc_skb_cb(skb);
+	at_ingress = skb_at_tc_ingress(skb);
 	err = nf_ct_handle_fragments(net, skb, zone, family, &proto, &cb.mru);
 	if (err)
 		return err;
 
 	*defrag = true;
 	*tc_skb_cb(skb) = cb;
+	skb->tc_at_ingress = at_ingress;
 
 	return 0;
 }
-- 
2.47.3

