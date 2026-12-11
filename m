Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797021753;
	b=la6hEHWFx1RSA8T64pIljx9fhYx3dx0ce4QwhCmTnhfaBQn8+TLWM5dKQ12gDQ6YFKd6
	 S/b0MLsNiytIRv0aeJfR2CCn1PQqsE4xG3fo2HaJcrAr3nlzyLxtY+/fYeopCfmTCWVVD
	 tBH92P2PL+voRiuDLTnKbx6BlprqBS7kGeT2eQ5AjDbUsjmNpNWxN1fT1R3fI78HQzcrb
	 cOFY21x6eZvXj47KoM+68AaAYdsv02sFTV9VUX3NXReaPGBd7GOa7qHc+YsxAPJsFD2Vt
	 pubHBo13Q2AXyOkPfGgmy140QvfO34080ROI64bb4rGMBbntAH0QH26Ixsbreb56j8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797021753;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QGCnXJCOUftLOMqjPZXDZivQF2KYWkuYclysFR7zFcY=;
	b=E4MYFC18D4u9iLqsXTZ2BcW85l2K96Z+EFT0Did7+vAOHUETKZQ9nGKQwNKRKfslkcBp
	 EcA/7LfECLJ43nq6qXiL8mhx0CbtZ8l8rHMyeQC/Ayu/qXfwm4Z4J2AC+XGijY/IHR947
	 MICTEUrO4rW7SRzq87yJ9JF8ELWnlKSs1PwaqWwj48kEz3QO/JerTD0udcMtjPicPAIdw
	 1xWjMhlcXrq7tMvTORkMku8ntIcVODOsFHUZu/IMhbob4e6NrGlUOjmVQXDIMAyJsejfB
	 kUc0IHI7UGsIepon8iAMN0SKRVnJ+xcyCZUf/vb+MC2KmlePS7L+O9I+BcXh6btGQPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BDJzmBwW;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CAF7606A31A
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 20:42:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CAF7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BDJzmBwW
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bc1bb3e785so6692065e9.1
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 12:42:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797021751; x=1797626551; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QGCnXJCOUftLOMqjPZXDZivQF2KYWkuYclysFR7zFcY=;
        b=BDJzmBwW74CdHj3sfG0YYm9S65pTPPDg0J8qwiuL1pBb1ExuHQKqrfHhvQfWBd0xmd
         QbBzJ0GBX9zl4mY/YPGRGb4VgD8T1b44V0iVoKcdvcnlfz/ThWmiKqn3Uvc/yApNaMBU
         saJio8SIuIbzchZe/vs1LXLRT4pOlOIrFNs3mlbt2vUUFiXYXZpMgAMO7J/69S8aPRzK
         mdve0gP1GCAMVwONESJKTnKkoHcNzH13Is6/vCOwFBoLsHpfbK45lga/+Y7tjiuEUqRB
         hQXg99XPw47L5wF/IMd04y8BF7g1ikBzgZDghC04yDi51X1pquYZ6Jgua3n6SNmvvRy3
         aywg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797021751; x=1797626551;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QGCnXJCOUftLOMqjPZXDZivQF2KYWkuYclysFR7zFcY=;
        b=bdfZwnyo4sKd2ZQFMoPiWxaSyky/7bGHgFI+xh1z/0mLYG896Qm1HzY9uxihMjoGbo
         PHhqldN3K33c/Mv1aMFVSyGgFAgcHCCYT4Hwxio+4cJtkMoXl9SutsvtcS7FHia3wCOE
         BhwOnCR00/BjC7aWYOPs2KWZMP9kE0bV7bPoM0phaFHoVciv9kl6Z+bidj9zO/SQNtbP
         tgsWgFH7WuHSsiYWd2Cv4P/1/e18t6F4mffyWWXNK5SvluKWbEQcPypiaAnE9tW+Pzs7
         W/yeTFpwjfGP4T2ODiJtAQ1IBFC0yoO0PX1W4khBx3emt4AqkjNYSbhjx+sGb3YdILMA
         vM5g==
X-Forwarded-Encrypted: i=1; AL+hErERePxrDmyBYO8mYG8j9NR91+7sauiHHuxPu6TuAp5qpqaGuIMBU/L9lyOapzUCXcD6l+1AtV8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8FdonUgLhW78atmWueOfTFUT+pke+9qW35YXguMnlwRcdglhrx
	zG7BMfA1yAQ281jJKOElG9ZMTkSp3Rlyc13Rq8CcRCnHcQdvD8Rfrn9p
X-Gm-Gg: AZFdTZd/XnW7BjAuzPDo7zwRW9f5H850xLyMO54a4wuNViwKnVYQRDplZ7wNm2ud6Im
	RGSA0pLrpu1v1lJyCmQ//l76Rhp0fRbL6O0NLcylR3EPmiUu2kDLnNsETA81d518URbcqJZejq6
	MaOrftEcfqHBmiEiQxGUisIdejvc/YJ8MkrAuwhibovUMonWaXGh38EqUVl1bgW4JQstdN6GUq2
	PdZN1xp27U3ptSofaY/7CssvNQDaEG/MTkJ9+RRJDlXCMbsuVb3BuJg1lQcVweC1r8nHx9/RMvO
	KGWlXLMLE2cejwmqWPWoxSFAH/pd5WgM3a6fhWeEVCFULXMPXBzbciktVuLZ+VaLI75MNrTguhC
	7iqgrkbV+RNquKFqjhG5c5UmBhc9PKpion7ieTmySZyqzVs8HvCh60vx2MmpNQGPw9gm0fushEh
	dlTs2x2MVn3IDMfBTsGD4MjeMw9XLrtZcYIoSAWrQr5N8LJld3JKZ2PpUvtZKK6C7yeLEgviuw3
	tgi4+oY2fqkgzyjz15vQ6yaW8fx2dlUE/tncrglp6+igcPuTxGxjFpsM5cChRgJ21EfFmn4hdrX
	3KinH9ikdMiEB5TxyF2m+5pQIfpNB9C8Oj5EhbWt1+1YLBCxpp1JUKyXSSkypPC3zhM3aewrerB
	vjMSF2PRNaOEQAb/qRx/TxCbHcAS9
X-Received: by 2002:a05:600d:15:b0:4bc:245f:67ac with SMTP id 5b1f17b1804b1-4bc27a3df80mr76691115e9.30.1797021750785;
        Fri, 11 Dec 2026 12:42:30 -0800 (PST)
Received: from fedora.router.cpe (mail.yektanet.ir. [81.90.152.2])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7acc02sm73007035e9.14.2026.12.11.12.42.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 12:42:30 -0800 (PST)
From: shirzady1934 <shirzady.1934@gmail.com>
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
	shirzady1934 <shirzady.1934@gmail.com>
Subject: [PATCH net] net/sched: act_mirred: orphan a prefetched socket before redirect
Date: Sat, 12 Dec 2026 00:12:25 +0330
Message-ID: <20261211204225.478672-1-shirzady.1934@gmail.com>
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

act_mirred reinserts the original skb when the redirect action can be
reinserted (dont_clone), rather than a clone. tcf_mirred_forward() can
then queue that original skb: dev_queue_xmit() for an egress target, or
netif_rx() for an egress -> ingress redirect. The queued skb, and its
sock_pfree() destructor, can run after the borrowed socket has been
freed, i.e. a use-after-free.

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
Signed-off-by: shirzady1934 <shirzady.1934@gmail.com>
---
 net/sched/act_mirred.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/net/sched/act_mirred.c b/net/sched/act_mirred.c
index 1c98e4d81e..2505967334 100644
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
@@ -297,6 +298,16 @@ static int tcf_mirred_to_dev(struct sk_buff *skb, struct tcf_mirred *m,
 			goto err_cant_do;
 	}
 
+	/* When the original skb is reinserted (dont_clone), a redirect can
+	 * queue it (dev_queue_xmit(), or netif_rx() for egress -> ingress) and
+	 * outlive the RCU protection of a socket prefetched via bpf_sk_assign()
+	 * at ingress, which may be an RCU-borrowed listener held without a
+	 * refcount. Orphan it before forwarding, as skb_do_redirect() does.
+	 * A clone never carries a socket.
+	 */
+	if (skb_to_send == skb && skb_sk_is_prefetched(skb_to_send))
+		skb_orphan(skb_to_send);
+
 	/* All mirred/redirected skbs should clear previous ct info */
 	nf_reset_ct(skb_to_send);
 	if (want_ingress && !at_ingress) /* drop dst for egress -> ingress */
-- 
2.56.1

