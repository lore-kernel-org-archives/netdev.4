Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797891821;
	b=FAx9Fv7yndNmObn0AoLI6iOSkZkPVHMrvtsw1ZBQ4ycq5gFmlhEt35HCkxMCn0iAv2Ps
	 0/y82my0fsT6VES3LLTruEUtBoq+YtmFdeXHcJpMSLL6YjZf856SikVYRTx5Ft3cFX8hQ
	 eUN+wgPutrITEBAkDnIFYRZqoBSwQnrukCRYegfJ4jkvU73qLju8buM4es1Cbux+y313c
	 u10ia026YV73+6LqrmwkIvNk2vQGKosYv4dK6W2rdXLtReRHidyhuzfKDxyAFZt1HCDWe
	 JCdvbJd9oeMpGMtRWBAz3PPBPqxy9oT7Fq1MMX7dxYQtL3ciewvJZgnkgZ19QiCtXbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797891821;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=D1e31IFhcwd6NHtHY1tL1UAJRa+0mpUB+rbxdx1UBEw=;
	b=DqSeQx9SjHShBLeWyy5nvY3WmQnzWGG1BBy7zf7nz3OlBHKqkIteVOaXWpAn5Yk355Mv
	 e1xSej2bQKMpLXm7cLncV5L2Tmf91GWrUc+H9/nuj1AYpuLGpQQ6P2J8mqfxLdyK9Zvns
	 K4GFRqKGAMSbkRw3OmxQI8EsvqGHYM4Qbv/DhFPK5vQM8Cw66EKOtShR0dD6TYeCD7tDz
	 auFPyp+crMzsGKZpqjh39QEsm4OGID+DzxRmVtyj9r2heeaoDH0iyRzMA7uBb2LsqBDFV
	 Ur1sIROeoVPR6ljI1D8GP7tZHrT3/TspCcvvpvLYrvX02cRwavPl6ANOcFDn5eaJ3uA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X5JNhkdW;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AE80606A31A
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 22:23:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AE80606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X5JNhkdW
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38aa67866a5so25866eec.2
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 14:23:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797891820; x=1798496620; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D1e31IFhcwd6NHtHY1tL1UAJRa+0mpUB+rbxdx1UBEw=;
        b=X5JNhkdW7xpZh5iq/AZf30E90dxN1CJU16itJ66/vCynXGlo/zquSlr9ZNm1YBFroW
         a5ha4GLX/b1JJQxi99dGuFDp1CLdwb4XYW7cujipCZlJBab382LB2WlzO2w3hLz1c2zb
         BhbYy46GfIXUCMRMIux40GbPY/F3VWFdlwatemY9zDX9GoXit+OmpORUtrhphTYYyQty
         vWIp88SpWU1iC7b0L1G3lL5gcqdDPLdSjMxikIqnkhCE4PJJQ82MoCCT8sRLTlNp1L9a
         eJ41qp3Fl5h2o72Dj4geGnzobCyBp9xPWPvQjoXQmL1F6wpj26xMqOI3V5T33I6pq2Ix
         3buA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797891820; x=1798496620;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=D1e31IFhcwd6NHtHY1tL1UAJRa+0mpUB+rbxdx1UBEw=;
        b=fOse04V69SPlzSQ0LLC+KllLYzC41HgObmMTHnfIJrv1nIhGoEWKF4JcnluntlpbkO
         fvMD8YzpQgestUWgCLa58OyZNtU8yTf16TD7a7cZEb2gGosUUi05v7dwDg4+soADPOX4
         4xRANuid3obmUOrO1mq4cSL1hwu9GnFuHR3zNZ69Cj7EgvWuHQ85uyuMhf6mENX3IAUr
         hK1Ckbx7xh/vKJB1Si1y0tUgGKQoPWgvivCCRN7yugscJN5e8u8fylfRCGpWA6uZ2Bxd
         nGFLbFnbINW6IMzL8AyHKS/tB0XXD0OlgYZvC1MQfGt5bgeB9nwwUO6b0TLGcoCdHxdW
         nBUQ==
X-Gm-Message-State: AB4q+uEyMBDw5RYaqnLjJVWGrsksVJWfkx3vSNq9jRt1HVNigzPAjg3z
	LJ0x/hsNC6nxuv7ATw6tC6cs+GI5UNrGwrx60gJi9rJriWpse2KWI7t+
X-Gm-Gg: AZFdTZcWBkXkOrXD0DsRaNpud6ONAoazxXXynmbRPGhg+Lh1wJ/Dhzy5YvwvqNKbE45
	LTXb6HwiTUngBXMB9GfvnQDyLQagDajinT7K0SxDq/os7r7Is4yI5nZkbF3pGQkVkq3mvllzXu9
	JUl5WUDIU4YzMel79DcJOx/GOQkKmkAH8hADet7WfSZts11XSB6fgrnr68jakMVPD/UKufErzZm
	DODsoabNJsclN/hPrlFJEw+MpE1+o1Y1XmFQmBxrxER8+5uckNJCE9dLjJtPNOdf5Rp0jBw8QWF
	yi6bxYpGu4eijcMHYUQ1vrgLLS5XtPwdZbE2/Gns59jnxMOlYKeCGVXt9jX/KM+JC1rRV5wlss5
	3K/PMyqFfySwBl5oiBz39Lb7Aapu9p1HNaL0wlHCWcJtfEWoJiFfvToZ+5pyL8G8hzZv/wwZg1x
	9yiP9XyA2opP5lXgCsoMx5iFvndOC7OPvsiiYA1RB+vErFokWUyrlPrI3iBGfScBGcxhDv5ZhIG
	vzhEuvv4kMirCMx/VRZTicjcJnVzcWKPZ6HJC6XW2OGtEZUaUdBx+FP88u5bXXdGYc9eQ/8vwEL
	Whbr1d5/DnlS++P9CuUa7HJtFPkEQjgT0V5YXNjQ2qe6LFfmfShLbncA1iAHm3xnBX9gsP094SY
	4AhIaB2Tmk4Ayg6IH7DyjOb+3yxowAJdOVuThGyVyPGn5jxfoBclhhlN5
X-Received: by 2002:a05:7300:115c:20b0:381:6297:8f99 with SMTP id 5a478bee46e88-38a9a0dbef8mr10710619eec.2.1797891819932;
        Mon, 21 Dec 2026 14:23:39 -0800 (PST)
Received: from localhost.localdomain ([114.205.61.184])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a338226sm27643671eec.14.2026.12.21.14.23.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 14:23:39 -0800 (PST)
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
Subject: [PATCH net v3 1/3] net/sched: act_ct: restore tc_at_ingress and nf_skip_egress after defrag
Date: Tue, 22 Dec 2026 07:23:16 +0900
Message-ID: <20261221222319.9125-2-z2ad0nam@gmail.com>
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

When a fragment that is not the first one completes a datagram,
inet_frag_reasm_prepare() morphs it into the head of the queue, so the
skb that act_ct gets back from nf_ct_handle_fragments() carries the
header fields of the first fragment. tcf_ct_handle_fragments() puts
the tc control block back after the call, but skb->tc_at_ingress and
skb->nf_skip_egress are among those header fields and stay as they
were when the first fragment was queued.

The first fragment may have been queued by act_ct on the other hook.
If it was queued at tc ingress and act_ct on the clsact egress hook
completes the datagram, the skb leaves sch_handle_egress() with
tc_at_ingress set, although __dev_queue_xmit() cleared it before
running the hook. A mirred redirect in a filter of the device's root
qdisc then takes the ingress path: it does not clone the skb, passes
it to the target device and returns TC_ACT_CONSUMED. The qdisc
classify functions do not handle that verdict, so the qdisc enqueues
an skb that has already been transmitted and freed.

nf_skip_egress goes wrong in a similar way. If the first fragment was
queued on clsact egress and act_ct in a qdisc qevent block (e.g. RED
early_drop) completes the datagram, the skb has nf_skip_egress set and
tc_at_ingress clear there, so skb_at_tc_egress() is true and
act_skbedit queue_mapping sets the per-CPU skip_txqueue flag from the
qdisc. In the opposite order, the flag is clear while the skb is in
sch_handle_egress(), and queue_mapping does not set skip_txqueue.

tc_depth, which mirred uses to stop redirect loops and netem to avoid
duplicating a duplicate, is copied from the first fragment as well.

Save the two flags and tc_depth before calling nf_ct_handle_fragments()
and restore them together with the control block. The headroom,
link-layer header and mac_len that also come from the first fragment
are handled in the next patch.

This was found with the help of an AI coding assistant. I reproduced the
use-after-free on unmodified x86_64 kernels in QEMU with KASAN, with a
reproducer that I can share privately. With the series applied, the
reproducer shows no KASAN report, and mirred redirects a clone of the
reassembled packet, as it does for any packet on the egress hook. For
nf_skip_egress I traced netdev_xmit_skip_txqueue() while RED was
dropping on a tap device with a full queue: without the series it is
called from the qevent block in the first case and not at all in the
second; with it, both behave as when both fragments go through clsact
egress. The existing tc-testing tests in actions/ct.json pass with the
series applied.

Fixes: b57dc7c13ea9 ("net/sched: Introduce action ct")
Cc: stable@vger.kernel.org
Signed-off-by: Sanghyun Park <z2ad0nam@gmail.com>
---
 net/sched/act_ct.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/net/sched/act_ct.c b/net/sched/act_ct.c
index 7602733d7f..dfe4a94eaa 100644
--- a/net/sched/act_ct.c
+++ b/net/sched/act_ct.c
@@ -850,9 +850,11 @@ static int tcf_ct_handle_fragments(struct net *net, struct sk_buff *skb,
 				   bool *skb_is_ours)
 {
 	enum ip_conntrack_info ctinfo;
+	bool at_ingress, skip_egress;
 	struct tc_skb_cb cb;
 	struct nf_conn *ct;
 	int err = 0;
+	u8 tc_depth;
 	bool frag;
 	u8 proto;
 
@@ -873,12 +875,18 @@ static int tcf_ct_handle_fragments(struct net *net, struct sk_buff *skb,
 		return 0;
 
 	cb = *tc_skb_cb(skb);
+	at_ingress = skb_at_tc_ingress(skb);
+	skip_egress = skb->nf_skip_egress;
+	tc_depth = skb->tc_depth;
 	err = nf_ct_handle_fragments(net, skb, zone, family, &proto, &cb.mru);
 	if (err)
 		return err;
 
 	*defrag = true;
 	*tc_skb_cb(skb) = cb;
+	skb->tc_at_ingress = at_ingress;
+	skb->nf_skip_egress = skip_egress;
+	skb->tc_depth = tc_depth;
 
 	return 0;
 }
-- 
2.47.3

