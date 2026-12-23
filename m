Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797992092;
	b=aEVUzxX8qSfSvxPrHR4NFXV0EN4xoCcrm5QoMrmFUgc9swRSsGlRkCbsec/tFF+V9v9m
	 J8tLVFxsnzXhsar55LaC5VZG0COG4CDEQHKwg7orqC+zZxX/3cUFkWyP0CnNGIoljHlVT
	 aF5/etGW/iw+Puuj6HcnXeg0A75UctH+0oTYcr3SSZ9eHNqbx6BvRhWyLekaVCY+gpnic
	 wbkCY4FyXNPucWo9quF5toT9Ib6DntAoHvsmNykMsIKQjrKBqkoqQFLuRxJTrcfqUb0Ss
	 1MoZAj5sOG1bYVtGnnfWsrf4BaXQaGWFlzYBuT1lwJtj3mdQa/Um2b+r5hOZZe1LXzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797992092;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZN2m9QeVcdgHK7ZCr/0YTvya5qSx02tE6hnF80D+cC8=;
	b=dxThpEnJThWiy1SIfrtoZaJUFGgydrkMuxj56HGHP4lKI4PRKHucY6bvI9uiXeWO4GLu
	 gHMs//gOqzr77ZzLOas4zoFip9mQvunB7zVcsip49opNyqMCes/ILazMwCP2b9irQ0XG8
	 SUr0/1yDuDKexxAsoGgLB3EDFFZcum0IXh25TZrFkeApSdaMUo0Z40s60uilnSe/8k4uZ
	 2vQGpnk7UTJBwB5vmhRB9Dhb3y2DvKuG4GF+rOz2D3o9x/2NJXVYeoPNM8uzpM8kcqCPH
	 3CqMz2foJc3sXKdePKJ3ivOLCVBAM1phfjKWQWRjG2/PzPEI9XpBN88kuhB5W9gCZ1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eNVrMJ8B;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF494606A338
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 02:14:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF494606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eNVrMJ8B
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-ce1bc747a59so1200320a12.3
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 18:14:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797992091; x=1798596891; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZN2m9QeVcdgHK7ZCr/0YTvya5qSx02tE6hnF80D+cC8=;
        b=eNVrMJ8B/RHPt9U2DdlaR++5OvQ7+ohtBG6IgXV5M8hCfDNvHZIAC+yZ5QfM2lq8+y
         DdtIXUg5YYBnokDBlM/XPIJfy3Awfevx1zPkFHLriaqZIvu+kJ9a1Q0vnXkEW1twpAU9
         lfOcN9lbZe7ZPFWQeEgyTv6NU/c/kYe54JgWC2J0CSRKQxIwI6ng171YObPq++BpJU6m
         SQy6bvyxpqQF8/pI58U/HPpD7DwgNf9S0cukbfHfA4wx4Wnr1N5TyyZ51nmhSgrhhj2j
         N6SvdVclKBODGwiyNhQh0u1x/CzlTSigcIoFRMXb8tEhEC3DI8q/IYNnIaOHSAf5E8jv
         O2Og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797992091; x=1798596891;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZN2m9QeVcdgHK7ZCr/0YTvya5qSx02tE6hnF80D+cC8=;
        b=PEiZhh1menhzh+L0zV4UWEqUntEXqq2ONzB0K9DB1n9+HxSKY7FGETiD8T5zJ57szK
         go2xlspiL3dy1PYWvglp3g5341Hamzgz6gYVMbiN8wSVaaFuy3h18Pqb22Ez0nvJXINp
         jawlXHXBfyuOd71qKa+FS8eqAAWOCaCAkVboGn2BmrDGKV3poDC9B0Y3hZzlpKhRHrQ+
         PagJXslsU9jWdgIgdrRWsd1JLXqUGeL02oh6r73IxSu1gA33s8AzSA/W8HM3hMWJUhRe
         C+6BSJ6DNfhHFJtOu4ULEAFFWHSCRBkLYqVdT9XYy2lGDhBoF0zuFyeTPK/2V6mkd0rB
         0iuw==
X-Forwarded-Encrypted: i=1; AL+hErEBSR1smcIn9bT7Hy0+8rzFsLFnxfJhfW8bHzuxB4lpmhzV/HHtJiNzKMi9cDG4feGIxCzF84A=@vger.kernel.org
X-Gm-Message-State: AB4q+uHzwWl0xs0yxs63mWbjmEroKz3gy39jlmDfmVgroww+dFIf7WTF
	siSoe7bBNB/E2M9IFbVOwxxEhsRBfMuOJALYEyCyvNxTAwJBX1mSuOtR
X-Gm-Gg: AZFdTZdS8gQEx91foiW4DmhSS4LQHpVE9Z62Xrl99Uw1JeJG4xODStVvA/kH2DKPv4I
	l3JmcFAzpOYL1TFXRUAwvSdcVEVev4MXDRXhAkdkQVQP2BdsbKf/HwL1yKoALavWiPkY+PHWKM/
	J7JoKXQAK7KwC/QDxUbiu4knVPUFpNhmChr/hQLeCBSwVPESvSK5AJR9XSBpSUl6lpjT+psQH6c
	j9KjOjEq2f9nqRTp3mk/c1FHTyctkWU448QEDY+c2dB8PDfqrAkiWA7ZjQWHhcOCz44dFNIGPAi
	av/nwwAiKru2nkdOwRJla2XL5IFdvWt0oSiMC3mpSBnYbN5byvtRSWQ8GqzuzTx+y1qevCdiD0u
	gZ7qhgCR4g7+RzHfnuK0EpFi2+ZRUhTZhTD4S+ch2futFeLOGfUIuPr3YPdsad8ymmaldMvEo73
	EM2efgF+IyIA7uUB5Oq9sE0NWDkebEUGVdO0/wli6vY+rE3yEcR2+nMXB55EP+BhNjKkNX4cspK
	L5ArvJGH8AicIYgBl6QEeKcDP6YKk5/s+1w32z0uIlpobubg14rA8jD3eN57B1NfUuQ4PjsdNM8
	Zxfw4P3eF2AT+j91kDvb/Wh6S+as1svMKT0xsv4PszTTMsiCd42Sc7pLnH+GPF24fYqQw7fINWk
	=
X-Received: by 2002:a05:6a20:c902:b0:41c:416:58c with SMTP id adf61e73a8af0-430de6f02d8mr4281526637.72.1797992091132;
        Tue, 22 Dec 2026 18:14:51 -0800 (PST)
Received: from w2lab-server.comp.nus.edu.sg ([137.132.218.132])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce43c12aed8sm4629123a12.27.2026.12.22.18.14.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 18:14:50 -0800 (PST)
From: Zong Cao <zong.carry@gmail.com>
To: Tung Quang Nguyen <tung.quang.nguyen@est.tech>
Cc: Jon Maloy <jmaloy@redhat.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	tipc-discussion@lists.sourceforge.net
Subject: Re: [PATCH net v3 5/7] tipc: validate original address of received skb in tipc_named_rcv()
Date: Wed, 23 Dec 2026 10:14:44 +0800
Message-ID: <20261223021445.1864662-1-zong.carry@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <AM7P189MB1137B096ADC51773D291B17FC67A2@AM7P189MB1137.EURP189.PROD.OUTLOOK.COM>
References: <20261116063529.6185-6-tung.quang.nguyen@est.tech> <179494067612.3136.6822690964741396713@kernel.org> <AM7P189MB1137B096ADC51773D291B17FC67A2@AM7P189MB1137.EURP189.PROD.OUTLOOK.COM>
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

Hi Tung,

On the pre-existing tipc_publ_notify() issue you deferred to a
follow-up: we can trigger it with KASAN on v7.4-rc5+ (d14d00a5fea1).  A
local close() overflows the link to node N and forces
TIPC_NOTIFY_NODE_DOWN, while tipc_named_rcv() processes WITHDRAWAL
messages whose originating node is N.  In our setup those withdrawals
are sent by a second emulated node using N's address.

  BUG: KASAN: slab-use-after-free in tipc_publ_notify+0x145/0x5b0
  Call Trace:
   tipc_publ_notify+0x145/0x5b0
   tipc_node_write_unlock+0x391/0x830
   tipc_node_link_down+0x207/0x4d0
   tipc_node_xmit+0xd34/0xed0
  Freed by task 124:
   rcu_free_sheaf+0x36/0x1e0
   rcu_core+0xb59/0x1640
  Last potentially related work creation:
   kvfree_call_rcu+0xc7/0x3d0
   tipc_named_rcv+0xa2d/0x1260

The smallest change we found holds tn->nametbl_lock across the whole
walk in tipc_publ_notify() (diff below; compile-tested only, not yet
run against the reproducer).  Would you prefer to fold this into your
follow-up, or should we post it separately for net?

diff --git a/net/tipc/name_distr.c b/net/tipc/name_distr.c
index 1dfe8475a..f35c407ce 100644
--- a/net/tipc/name_distr.c
+++ b/net/tipc/name_distr.c
@@ -231,22 +231,20 @@ void tipc_named_node_up(struct net *net, u32 dnode, u16 capabilities)
  *
  * Invoked for each publication issued by a newly failed node.
  * Removes publication structure from name table & deletes it.
+ * tipc_nametbl_lock must be held.
  */
 static void tipc_publ_purge(struct net *net, struct publication *p, u32 addr)
 {
-	struct tipc_net *tn = tipc_net(net);
 	struct publication *_p;
 	struct tipc_uaddr ua;
 
 	tipc_uaddr(&ua, TIPC_SERVICE_RANGE, p->scope, p->sr.type,
 		   p->sr.lower, p->sr.upper);
-	spin_lock_bh(&tn->nametbl_lock);
 	_p = tipc_nametbl_remove_publ(net, &ua, &p->sk, p->key);
-	if (_p)
+	if (_p) {
 		tipc_node_unsubscribe(net, &_p->binding_node, addr);
-	spin_unlock_bh(&tn->nametbl_lock);
-	if (_p)
 		kfree_rcu(_p, rcu);
+	}
 }
 
 void tipc_publ_notify(struct net *net, struct list_head *nsub_list,
@@ -254,12 +252,11 @@ void tipc_publ_notify(struct net *net, struct list_head *nsub_list,
 {
 	struct name_table *nt = tipc_name_table(net);
 	struct tipc_net *tn = tipc_net(net);
-
 	struct publication *publ, *tmp;
 
+	spin_lock_bh(&tn->nametbl_lock);
 	list_for_each_entry_safe(publ, tmp, nsub_list, binding_node)
 		tipc_publ_purge(net, publ, addr);
-	spin_lock_bh(&tn->nametbl_lock);
 	if (!(capabilities & TIPC_NAMED_BCAST))
 		nt->rc_dests--;
 	spin_unlock_bh(&tn->nametbl_lock);

Thanks,
Zong
