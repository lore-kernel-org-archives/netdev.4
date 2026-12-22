Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797924821;
	b=hoHjSECwGiq057vcOu+UD7sZ0H3rRewZ/8kM/gl2zgL+2uyj1z513fiS7wo8zWL6lJsH
	 w9rqiO8GSP7bMZBLwygsN1kplVX0uLiK4qqxpD5r1vJP6FMvjXB8x3YczwSVjt/Pe42GY
	 YEC/r/hlW5TflaFUpJpcgzmne7lh8IXCTWkK1Tp2Nh+qcIlHIVEH13Ju7NDoUg2NkB4ZB
	 T+SFvlhBtCNkkRRgjCj8NfS0RVw+CsrKK9yD0kYAqxWHMO4VqpBAFDiY60D9v45dwSQ9o
	 fXCQ38mXJy/680tTOqHTLve+fP+/S0AJLAlzyF9d8yDp40i/kWx0SuKQ4nISOJ0TFDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797924821;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mzf0pkc6XBadaQOxwsFx+jerKsd7asPRKHTwkANP91o=;
	b=nC8OPkTSu116mLhPWwypyYTIZMP43tufldJPFsADwKsETSiNeKeQlaJRjzKPUYNQSUBM
	 dxeAE+1s4iT2vihGq3LB9O581bPyXJG+aSmocA/LzAijxbKAtlL4SQVgRvk1oB5JFbgHe
	 xAjt5NEOlt4Z6lx0afKV8yRYr2l4lCxA/HLdt0MHio1/GDMPwB4pz//MW+Qi+qyod0vzC
	 9SQQiCAeqqxmFKieSafDG6+SYSq5yosTJqqPzMrwzQv/Qt8iAPo8gorjgVMiuMraTxMsQ
	 Z2TBIV9WT8tVRckag4gDhp/jfKjnDlMAtM666Wxs1cmBPuNQNVXnVskiOzoirPsKlNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZX7bOHoE;
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6810606A333
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 07:33:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6810606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZX7bOHoE
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-cd61cef87f1so191036a12.0
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 23:33:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797924820; x=1798529620; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mzf0pkc6XBadaQOxwsFx+jerKsd7asPRKHTwkANP91o=;
        b=ZX7bOHoEm03I7vpjrMpozuDpvvmln/VtA8RmEVRINzjpsD5+gR2Qauwxt5wfCDWOqe
         xFW1AbAzE3+oRwRfKSzbYdbIKJuI0nZ0jio2fx1nqEzbh+gS92WtoyBCSxuhQ00VvIJP
         gBC7P4+/TLwyTFbnxZpukOkm2w2sOxiTKOerkurwk8R1iZDo89jWF8KaP9/IfhXNCfDt
         HkZTX+YAzWy4D02FQxirEoOP9Erc503UNiY1BykpD5FyYTOmnWHCXOdfu1zYSG3vAHdc
         EDLyCpS/4Kge1W2oitvBajweWVMsqUn5ROr/+/uJ1+iFZ33WC7Z2KnH3teDTqBesJTdY
         rtew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797924820; x=1798529620;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mzf0pkc6XBadaQOxwsFx+jerKsd7asPRKHTwkANP91o=;
        b=MVpf5mFSDpCYn/7QLKe5snVfkpL/lIPKn3J7e9JzLI0JfIEtavTSiO2StNwEpSYmh+
         L3T0+U3DD874lXyg7hyXN7cmfcRqFweCq/QeAbWVxaogNS2CpHSfP5cr0emALuzHnDQZ
         EWWwII/eIR5os4h3CV9+TA+8niV1t5ATdG+nqBakhVZzmB3e/t+1x8JRIINsBMAXswx5
         Zs+YYL1LDxN3EHGc+s31unDqrI7uB6quXdkR2RUhuafE1RSPWJkiITQCLPKAqQdkbPG+
         qlPcjIu3VfXhwmUUw730hmijyR4lh0Ur0SknTXAaJ+WhT5t1SY54YIMPIIi7GxoMzECj
         y6iA==
X-Forwarded-Encrypted: i=1; AL+hErHC/o5G5BL8wu0GyGn/mkkIYDp0iF9+bNozKBWBjR1NsM7XWqJTJU3d9icfHLn2DTFoGPtU4Kw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGjRe8rb/6ztdli5AmSACq5cmwSqfq9ukRmAIukIJcsAASuKuAU
	mN9+giXKEChDv11Bf/Qp4TVsuRx6BOXsUAW/Y/JzGrIyQdw/8SwCFJWg
X-Gm-Gg: AZFdTZeWmFiuVSRtmGHXvTN2CCroaKvCG0bHcO4NQy0DWBamdlj6YIXjJVsk/NrsS1v
	5nRGeFMi7/vtl84TKTEp9TAPVfrZ4S5I8vdXWpH2NAgESjIYv2+w5womLH/ikXE9lifWcqgptiP
	B39ySv04ItinNBu24XigVIcoufwX8SNhfVtzn0IHkOTeKjAQMiFYeiVoGX1iHLqGyR52iWaMTca
	Xzfx3octuKqk65W2yMKWZDMhTkNWUA5tK2T3OYqIEdauduYPHixfMIvDD3upycnKzwJ009zjcfo
	4sngZ8cg5WfbO2FRo59DPbUL4yLW+mT56dixF/Ei9SYqju7KhhwlIO2HGDK/8T2BJHjOs98YIOD
	dI/MlG5+L1BW9pTVu6FHkvjnLd5ULRwUYy6nL7PzwgWRIIRksva3AqJl+fOpyHSYUAEBNobGcMs
	NlEz52slcJxo90yzPQh0k6+PwRvNL+Wvverw/V9WWdODowS8K0XMSsOgPkq82BhITGfwy+04WlX
	xUwtD9FvM/eTrTaG8hkGihJh/4Ob8x3yvhewn0FT7TiH0t2J8Xt8CXief1CrQ3z5DCWEqWlrMpt
	dZ3ADmOA2mPAEVVT9xPn2r0jxSNAUemx9n1KXOXwTWTrWPsc2KzKiy1SADwtgHiEDtafOm8IQHd
	0LYd97FetPJXsHaYfwh2yfLb9iewuoVnp054eqJ0j0+aanAQ9iHbmowk=
X-Received: by 2002:a17:90b:1c08:b0:3b9:70bb:e858 with SMTP id 98e67ed59e1d1-3bbbb7bdd27mr1004971a91.33.1797924820098;
        Mon, 21 Dec 2026 23:33:40 -0800 (PST)
Received: from Dangel ([119.67.6.144])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6b5c49esm16259260a91.16.2026.12.21.23.33.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 23:33:39 -0800 (PST)
From: Hyeonwoo So <sid753855@gmail.com>
To: 3chas3@gmail.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com
Cc: horms@kernel.org,
	linux-atm-general@lists.sourceforge.net,
	netdev@vger.kernel.org,
	stable@vger.kernel.org,
	sid753855@gmail.com
Subject: [PATCH net] atm: add sock_orphan() in vcc_destroy_socket() to prevent UAF
Date: Tue, 22 Dec 2026 16:32:41 +0900
Message-ID: <20261222073241.492-1-sid753855@gmail.com>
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

vcc_destroy_socket() never calls sock_orphan(), so sk->sk_wq and
sk->sk_socket remain pointing into the socket inode after close()
has freed it.  When an ATM device completes a transmit after the
socket is closed, atm_pop_raw() calls sk->sk_write_space() which
reaches vcc_write_space(), triggering rcu_dereference(sk->sk_wq) on
already-freed memory -- a slab-use-after-free in sock_inode_cache.

The race window is:

  1. vcc_sendmsg() charges skb to sk_wmem_alloc via atm_account_tx()
  2. dev->ops->send() hands skb to the hardware
  3. vcc_release() -> vcc_destroy_socket() runs WITHOUT sock_orphan()
  4. The socket inode (containing the wait queue) is freed
  5. Hardware TX completes -> driver calls vcc->pop() = atm_pop_raw()
  6. atm_pop_raw() -> sk->sk_write_space(sk) -> vcc_write_space()
  7. rcu_dereference(sk->sk_wq) dereferences freed memory

This is the same bug class as the X.25/LAPB UAF recently fixed
in x25_release() where sock_orphan() was missing for some states.

Add sock_orphan(sk) in vcc_destroy_socket() to clear sk->sk_wq
and sk->sk_socket before the socket inode is freed, so that any
later skb destructor or write-space callback finds a NULL wait
queue and skips the wakeup safely.

Reproduced on v7.4.0+ with KASAN using a fake ATM device that
delays TX completion:

  BUG: KASAN: slab-use-after-free in vcc_write_space+0x97/0x110
  Read of size 8 at addr ffff888002ca37c8 by task kworker/0:0/9
  Call Trace:
   vcc_write_space+0x97/0x110
   atm_pop_raw+0x73/0xa0

This was found with AI assistance.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Hyeonwoo So <sid753855@gmail.com>
---
 net/atm/common.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/net/atm/common.c b/net/atm/common.c
index 81195727fa1..488d309b481 100644
--- a/net/atm/common.c
+++ b/net/atm/common.c
@@ -190,6 +190,7 @@ static void vcc_destroy_socket(struct sock *sk)
 	}
 
 	vcc_remove_socket(sk);
+	sock_orphan(sk);
 }
 
 int vcc_release(struct socket *sock)
-- 
2.53.0

