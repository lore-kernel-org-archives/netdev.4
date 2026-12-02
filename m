Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796234606;
	b=FC8SPNi4ytX/qE0EdfkA3cQUrSAeM3mTxRR9s7yLwxykMIDFwsEC4otdi7605EJF6D6n
	 MbCclM45bGk9BG/VdarJ51aW/qPly7PIUIv0S4p14bPse8Ki7ZMUpYq0Pzwrlmw/Mfy4h
	 GEFkU8zqafaJZqZr3YbvMWfv/EG+Ba7/2ZNB6zBW3SfwaC+c5QP1rMcpknDouhYy3rO8W
	 04sB0ad6Q/k2V8dgksb97Qf83096Nmf5gARcVySQc8K5f2tpc5oURyQMK8O1AykK0ASKc
	 dlr+0i+YPE6g+S7ur6k8B2AtoBe7i8yooNaNQVRxrqVVr1b/LKfDSZvDmuCYncpqtAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796234606;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=0IVtpZILZozb5+TtvtpKi6eiQrMtIX3bSJ8yrqIXU48=;
	b=U5KXpaFuo/5oBbx4MUpIMSOc6GlOR98EuWSS2ShG11HVI+czO67ui/VqR5laxcLIEreP
	 z82pch5J6s+9eeICrvKt2p/j6lrSXpY3vIGgls2tNmMWLg1YLls7s8UhjrhF74gyYudRx
	 zPmKoXoPj5lN42gTHacEqpbLUh0TAMqGoHmfmlNhXZWR+g4h/sZY2pSkpouXMg+T9bJCH
	 F0H/aHfDd2IPOtVAFkDZEEQETuaJTc5vA0q4LUQfl//fHUIXyBpoa6dsJkkOzK1MB6XrN
	 J1Sj+npDJun4ZACahrw9o9/T3f8gF5UDbF0r+TZNaEg7E0NIveRX52bz5SzzqRbYNjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BF1IuUur;
	arc=none smtp.remote-ip=74.125.229.6
Received: from mail-dy2-f6.google.com (mail-dy2-f6.google.com [74.125.229.6])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12297606A32C
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 18:03:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12297606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BF1IuUur
Received: by mail-dy2-f6.google.com with SMTP id 5a478bee46e88-33e48934fa8so2563416eec.0
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 10:03:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796234605; x=1796839405; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0IVtpZILZozb5+TtvtpKi6eiQrMtIX3bSJ8yrqIXU48=;
        b=BF1IuUurVY1S9rRsP2Zed1nbDfWS+hjXvJvB8Ks8FrcmvFVwIqmWlV20aOpoCDDbOG
         ElQtefyY7KZCcNzOZI9HPjXcCiFO3aRHbSdaKav3Jkzdivltl2c/HMDkqE+3C/GfW/g5
         qDe2Ve+mDLgepUgfzwAdxpm/gxRyxNTbVRNv8RaKoH2jIJjIRPyXZX7o1U54M1/S6VWx
         r44vFSyuZmCAi7gv77gT3joYcdG1yQXILfYOiQGGUjWRU1EnBf31oF1Ng1lI6XBdLCia
         yIJ5hnMAEatoMx8VzJCx9dg9FXJl9apd8ZL5RVi6dNmo/ROfxDTbEkBbU3F4tkV6/pJY
         IOxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796234605; x=1796839405;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0IVtpZILZozb5+TtvtpKi6eiQrMtIX3bSJ8yrqIXU48=;
        b=ghS1OUZIgEwsCBZc0VGqBKOHGM4zNHDVVGU3VLbns6+sAQQ7ExzI6V4URUxn+F6EwC
         FmqCELKCYuQCS1eDY/9dFi7bbg4OU5loo877aHMsPruA38yeTOPYWZ6JvJUGAqNSg/Sy
         Bo4uX/AfY0GpAG8KCQrnxLuV2NYj669fG7qd27ToCvJhLVK6or15+0NceFeYzX7uJU14
         wMe6H5tX+xZvlFTZ6R0J0x6VPnuvVpO8GawT+sdsnXhpsf3907NsFlfhjYawLa8Ch2th
         p+1JVJe7oX+REQzN5eAPfh7lSNuwrybfNaiNje6rEs1/y1nO85x8DSqGwGjAqDfeYK/K
         fRrA==
X-Gm-Message-State: APuU4Z/udoNodz8uPWGXv2rCyMxlnrAdoVOUIr91YLtzwEuVYWcB1w8a
	mT3xePk+wz8xhBD1M2DzITyGDds1+nKO9Fc5pA5e6fUhDK1DXeLwDRqp
X-Gm-Gg: AZFdTZdZeY0OMYxiPngQPHaBRFflFGIaS/QmI7oQ+yAEl4PNUGHUjHwRXUrfXpiTAyT
	Ns9wC7K+Qb+l3tXbe9s627fYLbIO8s/XxMucAjoPsK5OnOHthWYfpVv6E+7QrmW1Aic8waOI7S0
	ksKRhxf9uqHHGFjF4XoZe4Kx0fowqunEW1E7zBW2tSdGXqh6oacDIRclgD31lnXXhyzUf+dBlNV
	n66/B5bzLB0Fg6Qa8yKOkXuffdLeCC+vpqV7F49aeAwALDXw72gRPDSe013XX/hQdZkhnU4msik
	9ktJiOKdsNXu82v8GJ0b93dyuzccDWXDNS7bBYDsQ6kFk6TPQDxCTcioAqMvntqqTVJHRzmSC2v
	rJpt/arKDk5mOYqOTASIx9RejG/uWk2+CbYe+92/Oss1roB3k18/j6tkx0za56PjrbACiK6nJ+j
	qXXYwdptA6Rnfk/9YHkAVHsHhIdfvJokpfmi4vDD5GgKbbUU0S9Nw3RSYCWtf67J+y64+8oREmS
	2/ST8PRU+hMGrQPyXbq5CfTA7KeTPmw30sCYyLWftbA+BGgyVDgVg6Op3lw67slVw8nYRv9UPr8
	7Rs36lcSIOVtv9iIIu2nc4e2iTsTRtMWsOW/WGHyvoiG5JAfBzuuAFAR
X-Received: by 2002:a05:7301:a0d:b0:369:fa21:ba0b with SMTP id 5a478bee46e88-38570847a85mr42972865eec.33.1796234604771;
        Wed, 02 Dec 2026 10:03:24 -0800 (PST)
Received: from jiayi-vm-sprl-server17.local ([155.69.195.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386f676c3ccsm43616567eec.12.2026.12.02.10.03.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 10:03:24 -0800 (PST)
From: Jiayi Zhang <zhangjiayi1014@gmail.com>
To: Eric Dumazet <edumazet@kernel.org>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	"David S. Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Simon Horman <horms@kernel.org>
Cc: netdev@vger.kernel.org,
	syzbot+c2e012bd497ee37068b0@syzkaller.appspotmail.com,
	syzkaller-bugs@googlegroups.com
Subject: [PATCH net-next] net: use RCU_INIT_POINTER() to clear sk->sk_wq in sock_orphan()
Date: Wed,  2 Dec 2026 18:03:15 +0000
Message-ID: <20261202180315.4144359-1-zhangjiayi1014@gmail.com>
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

sk->sk_wq is an RCU pointer: sock_graft() sets it with
rcu_assign_pointer() and readers such as unix_write_space() load it with
rcu_dereference(), possibly while the socket is being closed. When an
AF_UNIX socket is closed while its peer frees skbs charged to it,
sock_orphan() clears the pointer with a plain store and KCSAN reports:

  BUG: KCSAN: data-race in unix_release_sock / unix_write_space

  read (marked) to 0xffff888137738100 of 8 bytes by task 20918 on cpu 0:
   unix_write_space+0xa6/0x170 net/unix/af_unix.c:603
   sock_wfree+0x282/0x400 net/core/sock.c:2749
   unix_wfree+0x1d/0x30 net/unix/af_unix.c:2019
   skb_release_head_state+0x27b/0x280 net/core/skbuff.c:1167
   skb_release_all net/core/skbuff.c:1187 [inline]
   __kfree_skb+0x18/0x180 net/core/skbuff.c:1203
   sk_skb_reason_drop+0xd6/0x270 net/core/skbuff.c:1242
   kfree_skb_reason include/linux/skbuff.h:1330 [inline]
   unix_release_sock+0x66f/0x790 net/unix/af_unix.c:759

  write to 0xffff888137738100 of 8 bytes by task 20919 on cpu 1:
   sock_orphan include/net/sock.h:2145 [inline]
   unix_release_sock+0x238/0x790 net/unix/af_unix.c:711

The race has no functional effect. Readers handle a NULL sk_wq
(skwq_has_sleeper() and sock_wake_async() check for it), and a reader
that still sees the old pointer is safe because the socket_wq is part
of the socket inode, which is freed after an RCU grace period. The
plain store still lets the compiler tear it, and KCSAN reports it.

Clear the pointer with RCU_INIT_POINTER(), which stores it with
WRITE_ONCE(), as sk_clone() and sock_init_data_uid() already do.

Fixes: 43815482370c ("net: sock_def_readable() and friends RCU conversion")
Reported-by: syzbot+c2e012bd497ee37068b0@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=c2e012bd497ee37068b0
Signed-off-by: Jiayi Zhang <zhangjiayi1014@gmail.com>
---
The syzbot report is in syzbot's moderation queue and was not sent to
the lists; the Closes: link shows it.

Tested in QEMU with a test program that closes both ends of AF_UNIX
socket pairs at the same time after queueing messages (KCSAN report
filter set to these functions): without the patch 5 of 5 instances
reported this race on sk->sk_wq within 10 minutes; with the patch none
of 5 did. The net selftests were not run.

With the patch, 3 of the 5 instances reported another pair of accesses
under the same title: sock_set_flag(sk, SOCK_DEAD) in sock_orphan(),
a non-atomic __set_bit() on sk->sk_flags, against the test of
SOCK_FASYNC in sk_wake_async_rcu(). syzbot shows that pair in 3 of the
35 crashes of this bug; the other 32 are the sk->sk_wq race fixed here.
This patch does not change it.

mptcp has the same plain store of sk_wq in net/mptcp/protocol.c; that
would be a separate patch.

AI tools assisted with the analysis, the code and the changelog.

 include/net/sock.h |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/net/sock.h b/include/net/sock.h
index 3144efa..669608d 100644
--- a/include/net/sock.h
+++ b/include/net/sock.h
@@ -2142,7 +2142,7 @@ static inline void sock_orphan(struct sock *sk)
 	write_lock_bh(&sk->sk_callback_lock);
 	sock_set_flag(sk, SOCK_DEAD);
 	sk_set_socket(sk, NULL);
-	sk->sk_wq  = NULL;
+	RCU_INIT_POINTER(sk->sk_wq, NULL);
 	write_unlock_bh(&sk->sk_callback_lock);
 }
 
-- 
2.53.0

