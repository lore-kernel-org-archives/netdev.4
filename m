Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797710424;
	b=LS1rXKURXbYwsEe8G//b1YiFYH3tkZCqNe5y7ImfZH6zLPx+g0Cr9OLz5BAyQf3DcyJz
	 mJL+OUpCRUb2Z3e7VMNXGpx6gTImFgjSxCGozjT/nIZtM0yy4vW2aDrJQIIOIP26Poij7
	 wdt6T5+GSFWyZ+km7knPxzba6fNx8dh/gliIWZv5+ZqYtOnx0D1zQ/8/yCf2ixQOUPrK4
	 DgyhFn0pHgNIAN9CTDMmmrnCQdkljZe0HyqQUlW7F8W8cyW5hgC7UKqOVlk1mTbA44G8r
	 3b3yTP9DG9eI7qZ3QgiZyuUYxNabKQXbKTpcz90p/14JG7eoJANXz1molYm8CTd+6Og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797710424;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6iNCBnFtembBo5s03sIO6k9iaU0CsMzyHjy8ClFfFKs=;
	b=xN0fsSrXJ9SxiN8XmvOmXIEtqiXoTULhAYXGZ/8z8R0YuUL4wcyOiWQ4sxH7zXskuYW/
	 NhODnJnN161tqz5kN3T2jDIlS5RsMmCexuu757gJMppJXSKvrofnoNVSu+BC9YCSv6Hpv
	 1ToyaY4CN5iHpf/9k5CdFu8aY71QSpn3jTdiczGrUZHOmI9lvx1ixJ6stvi0T4ELNUGRx
	 TzmdiYtkfadArzrD5NEq0g2hyYikKuGUJkqOZLt76id+OgA3v/CvxtX4s9PCDui6O50nz
	 FrsSf2gshYspTluL6pLdzzTuB1S2DNdnup6Jr5uTTjg3SMZYo1RROS7Get8pL8VOenQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W2OEUXYB;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9EA6606A32F
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 20:00:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9EA6606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W2OEUXYB
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bd8154f27bso24964295e9.0
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 12:00:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797710422; x=1798315222; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6iNCBnFtembBo5s03sIO6k9iaU0CsMzyHjy8ClFfFKs=;
        b=W2OEUXYB9XQj2lXd8WQSDxY5gOPPhhUINEqMN6/Amp4MpuvPLkHb39b+9rZ+Ou4hlt
         oLhb47sm3xmtHT6y830KzGxwDovfs7YhkQ8EcZR35aH9ZaISBmVbs4R6Tquqw5Yp7RAA
         52SVaCKpgOenlO5AwzVDqFt8AFicFJAF103hmX99K2KNVu/iCwcS5gHwJxv5bDYZlte5
         hmuGFysUKusBcmc4MRyCPyrFYQCWfJMcjrtIQbE/xUjP23pRTZ2j7OmU6pob8P05XJcc
         v4Q6r6pgj1+1L5nJh4v9YzM1ETS44k1oODpHmxYgKUoKCnRhEqvg3LjUxolqR9CI9LRL
         vXvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797710422; x=1798315222;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6iNCBnFtembBo5s03sIO6k9iaU0CsMzyHjy8ClFfFKs=;
        b=YW7P44ZepcjQBXxdWiltKgaVhlqfd0Dt7dJ36WYAdMwdIkjK6su5VEaykh6FmXJvWf
         8pPMNnXz+D3IGmP9nyYv3tN1/zMojEBuQ+ktf81MzaraRkkcRs4q+3F/EWo7RMLiAsYZ
         QgFnXTY1vr9nRtyJyD/tB0EFdYzCNpj7pNC2cFkceOHX8MTrRRnV7MhFWCnw2UO/1tVR
         6WA4QXrxKDHJY+8JIecq7WHBh1s4A4fJBL33Qj1jkTD3rZZyKZrpf06ncOSV0VF5akWX
         ynDF4V7qh8yWDs2ZlzhLUZwPX5ZCX6htpaQ4K2Fsg/7FGkvBeiVhqZsS7aL98xrjE3Sm
         aMQw==
X-Forwarded-Encrypted: i=1; AL+hErHtPZ7qXYxBeDiKieUi3zlTtNCXOFkmy+5lqX5+STj74AfiqvW/FaJhYCGK108PmLsuQAUWGd4=@vger.kernel.org
X-Gm-Message-State: AB4q+uF4aY+1FrMzkfsD0ELYXr53/I86w6X9+1u9rHHRfKSMNLUNwA7l
	AWc/YUN1R0B+i26I1nuuzTCNyKc/A6RVzN78euF6CJBbcvPnE/tvmNiu
X-Gm-Gg: AZFdTZfHeRBWr47aRJT9A5QMPyrerYGfnH47aMEXXt/MoEGI9Ag9kcGssP91ju2vp5G
	nfyQGRk0QP9MpCn0UTI8rNt7+BxL3biJQrmyEUW/p5IDlkQB1CaSDR3z2DeQOYdMu7EeLnSzrpj
	Q4DvkaWG3CMTN21haA3sDCOvLT68RTqzCvnfMXRl1SKYusffr6BPNuH1INObXFXkwIqN8FQlKk1
	9bAxZjcRjy5ee5r3auuiD1YnIX8dvnPAp0rIooXlrzoAhLleF8SuDPfSaTgy4mMfe27qck0heay
	cuNubt0dZv9BrlaM5OeNi4O+qpPX7jxqXxO3MzjiQXpfbNHx1wmJ1TNnDU9M0JkSOFi76EUxwAx
	YwCVK2Ih8OyNLwIbNWLKlqZiv2tNT0esWtU6ui1ATLrYNId/xn70xEseSw3DvIV159Xuj3GJHmk
	Zt+azdC6sU4Hg1G8IG7hdW78+BNa9pxDMSJhlHjQtj0LAS8horI3RXC3YMINTXo3CIyqtdaooVA
	+OfdpIZJNeNDCfkIdmEg3cVFwHJgrGGicprkt0iEvBt1vsLkAMb08yNtlE/lnjQ95ADWuyQUF5Z
	bd7dT3wmpCu+vps9gg2fvsaFB4MsyQvGjc1VzyQ8MvKN9bHuVuv0aziLXo6CPXxuVqC559o0L3v
	n7X3cvU7AjMqI8IAt45St77IYPHy4
X-Received: by 2002:a05:600c:c171:b0:4bc:2bfe:978c with SMTP id 5b1f17b1804b1-4bdb258b2a6mr38930335e9.26.1797710421816;
        Sat, 19 Dec 2026 12:00:21 -0800 (PST)
Received: from fedora.router.cpe (mail.yektanet.ir. [81.90.152.2])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32ab1sm39951755e9.3.2026.12.19.12.00.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 12:00:21 -0800 (PST)
From: Nima Shirzady <shirzady.1934@gmail.com>
To: Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>
Cc: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Alexei Starovoitov <ast@kernel.org>,
	netdev@vger.kernel.org,
	bpf@vger.kernel.org,
	Nima Shirzady <shirzady.1934@gmail.com>
Subject: [PATCH net v2] net/sched: act_mirred: orphan a prefetched socket before redirect
Date: Sat, 19 Dec 2026 23:29:47 +0330
Message-ID: <20261219195947.111145-1-shirzady.1934@gmail.com>
X-Mailer: git-send-email 2.56.1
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

bpf_sk_assign() can attach an RCU-borrowed listener to an skb at tc
ingress. Such a socket is held without a refcount and is only valid
within the RCU read-side section.

act_mirred reinserts the original skb, rather than a clone, when the
redirect action can be reinserted (dont_clone); that path is always at
tc ingress. tcf_mirred_forward() can then queue the original skb past
the current RCU section: dev_queue_xmit() for an egress target, or
netif_receive_skb() for an ingress target, which can defer it (e.g. via
enqueue_to_backlog()). The queued skb, and its sock_pfree() destructor,
can then run after the borrowed socket has been freed, i.e. a
use-after-free.

skb_do_redirect() orphans a prefetched skb for exactly this reason, see
commit 23eac23279b6 ("bpf: Orphan prefetched sk on skb_do_redirect"), and
the tc bpf action orphans one when its verdict is not TC_ACT_OK. The
mirred redirect path does neither on the reinserted original. A clone
never carries a socket (skb_clone() clears skb->sk), so only the
reinserted original needs orphaning.

Orphan a prefetched socket before forwarding, as the sibling paths do.

Verified with KASAN (generic): a cls_bpf filter on loopback ingress
assigns a listener to SYNs via bpf_sk_assign() and chains a "mirred
egress redirect" action to a device with a plug root qdisc, which
buffers the redirected skb indefinitely (netem cannot be used for this,
it orphan_partial()s the skb at enqueue time). Closing the listener,
waiting out the RCU grace period and then releasing the plug frees the
skb afterwards; without this change KASAN reports slab-use-after-free
in sock_pfree() from skb_release_head_state(), with it there is no
report.

I investigated this issue with the help of an AI assistant. Prompted to
compare the tc/bpf forwarding paths that can carry a socket prefetched by
bpf_sk_assign(), it identified that the mirred reinsert path, unlike
skb_do_redirect() and the tc bpf action, does not orphan it, and drafted
this change; the KASAN reproducer described above was also written with
its help. I chose the approach, reviewed the code, and verified the fix on
a KASAN kernel myself.

Fixes: 7ae215d23c12 ("bpf: Don't refcount LISTEN sockets in sk_assign()")
Cc: stable@vger.kernel.org
Signed-off-by: Nima Shirzady <shirzady.1934@gmail.com>
---
v2:
 - Use my real name in From and Signed-off-by (Jakub Kicinski).
 - Correct the forwarding path in the comment and commit message: the
   reinsert path is always at tc ingress, so the original skb reaches
   dev_queue_xmit() or netif_receive_skb(), never netif_rx() (that path
   only carries the egress -> ingress clone) (Sashiko AI review).

v1: https://lore.kernel.org/netdev/20261211204225.478672-1-shirzady.1934@gmail.com/

 net/sched/act_mirred.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/net/sched/act_mirred.c b/net/sched/act_mirred.c
index 1c98e4d81e..4795489676 100644
--- a/net/sched/act_mirred.c
+++ b/net/sched/act_mirred.c
@@ -19,6 +19,7 @@
 #include <linux/if_arp.h>
 #include <net/net_namespace.h>
 #include <net/netlink.h>
+#include <net/sock.h>
 #include <net/dst.h>
 #include <net/pkt_sched.h>
 #include <net/pkt_cls.h>
@@ -297,6 +298,17 @@ static int tcf_mirred_to_dev(struct sk_buff *skb, struct tcf_mirred *m,
 			goto err_cant_do;
 	}
 
+	/* The reinsert (dont_clone) path is always at tc ingress, and
+	 * forwarding can queue the original skb past the current RCU section:
+	 * dev_queue_xmit() for an egress target, or netif_receive_skb() for an
+	 * ingress target, which can defer it (e.g. enqueue_to_backlog()). A
+	 * socket prefetched via bpf_sk_assign() at ingress may be an
+	 * RCU-borrowed listener held without a refcount, so orphan it before
+	 * forwarding, as skb_do_redirect() does. A clone never carries a socket.
+	 */
+	if (skb_to_send == skb && skb_sk_is_prefetched(skb_to_send))
+		skb_orphan(skb_to_send);
+
 	/* All mirred/redirected skbs should clear previous ct info */
 	nf_reset_ct(skb_to_send);
 	if (want_ingress && !at_ingress) /* drop dst for egress -> ingress */
-- 
2.56.1

