Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797578329;
	b=xmFal24tSoxrQWk9hRrqVBGEbAQdTGWwviYV5mR+AVplWqZOIZvM5Y3efoVPlf7t45M5
	 OWi099X7yd0zWDQtL8sQ4AnUoGk6IOkrdsCAZiwxQJANZ1sMQkQ0T6oJyPIOqL7UzNdn9
	 hBcMGxeQzNXEh5vTVge11fMbRXxLBIGVD2kuG89NwvcxAysMpFg6LNXZs0CR4Pax5kcwu
	 zqTahOFc7UUoU0XEsncHaAkXwT6/SfxelmbYokwPg4GT8ik5Szo5Dgii7IKNJF0yQTNWU
	 6iN7vOSCLoAZYMBEwu0ChbUfxzwSUIqQ1gqnmxTcKwFLXLgK6twfiF4Wo4se6ThqbgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797578329;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=VbGTgZHxhLdkFdCgmmArBMD3Y3fvQZzxZvYobfi+TaQ=;
	b=Tup+XJjS/xodDyTk5iKFsYpgr72eRNaOU+4x8+xMww5aMyVmkVIbuBEBgt6f6QfPK/wK
	 bqu1jwItK8Z9KUXvxQo5IU/yq6s2CUexL2SiEXov/MoSn5yb/mlziP/8uPX4TQ/Iu3RMF
	 joxkyMkss9Irc0pFJZIdJk8CFwV7zD7ipl19VH/3E5TF7G4cyYq8P4WjmKi2MwQpl9sRe
	 qpiMNPbsXXQa6xaO1Ud6FdPr0vqbzbXJIA965lbugqwK95j5ifbXn8Qu80zYZkmcE5xuM
	 y+I03lD5UwEoBtoe+bIkddIMNt2XltHaoGcpmZXXmXrQAX0w+UpKq1IrbitdeNFjyjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asu.edu;
	spf=pass smtp.mailfrom=asu.edu;
	dkim=pass header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=MEf3Ohbp;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78F18606A331
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 07:18:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78F18606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=asu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=MEf3Ohbp
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38a2a394335so2084625eec.1
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 23:18:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=asu.edu; s=google; t=1797578329; x=1798183129; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VbGTgZHxhLdkFdCgmmArBMD3Y3fvQZzxZvYobfi+TaQ=;
        b=MEf3OhbpmA53EHfBq/Lui3qQwNVGgrI+H59kX0VHjjBRJ4SNwJu8OA2SwyIwOozAx1
         ozGQ1Vjy7dhNZzAbL+fkMl1fcGTrr41Uvabshq2VN8gsbJvIEMqjKn4GokBRv2xD/Bl4
         eUj8NDVN4+IoAGSIYvqASWoYJd4DAa09Y7XAV4g6CRcRrkNUOBSEtf5g6ax1CxJjnWPS
         O2go0D2DbSQTeTmLsCYdMWxARd86i7sxUJH9gs8fvyhF3LIALvofd2V70/0t0yOBtlEL
         x/YI+k0kDq9U0icdj3UXrX0wGKmiyCBfMe66JpyHENp5Qgno2Qb4eC3Tw1uACVYWyOlW
         M/2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797578329; x=1798183129;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VbGTgZHxhLdkFdCgmmArBMD3Y3fvQZzxZvYobfi+TaQ=;
        b=VsJqtT9hKJbpZU+Mw6kjp6bTxgGG1PwXjzc9N3gb4KDy0RREY+KKd7JaJ/SQR2N1F+
         bnxXIa6ikadcqp4D/8TW3WkbtwcZSTlMx39psl5ok9ZdaXBDxJfLgFTisCjQyAX5YpWZ
         s9Uapqgwk7zChZ399L4HxuR+Qo3O5DtaNSX+bxIDa8AFHXs1S+P/X3/5B0y00Yevr7qy
         XMeEoz+IkCU6xFu5AazJCsxu/6N2TWFAxByuoQBIsVDIb3uMbS8hzWxClZ/TbzbfIxsG
         1boia7pmnZtvUtPA9JSvD65GiPJoNV4Jvif7qNfuaaQPA3syWyD77GVoy2eRKc/yUsZE
         +oGA==
X-Gm-Message-State: AB4q+uGP1Ggdc1H6SyheqltaBkgkrsbK97MpEX9dazrV4AY9INttO+WX
	3Vn4JxayUTGqGbntry3I5XQralWW6ON66sFs2vQGNpc9CBwgc0csJgSUWYn3mxvAHQ==
X-Gm-Gg: AZFdTZep25LOz1uH3qkOinMn2MoaI+JjbNh8VIXvMYwueuORyTyuDWP6jY9ab68Jh6o
	XN97E63nA8jjaaipCWm/JpPGYTp/Q5dgSkp+A0Mj2mDIYhTfgX2UYTwKeCk417cNgMWGO2PYVx6
	jPUpHt1KQDDvhZ7G9u/cO05YDTRmWYirMm8GkBTjWw/8TcLEqg+Qsztq9wlWNa4NAYfvjMwh0G9
	DfT+/R+gAhUEEZczCCWw0a0grGs6jdlkYTp0KA1i5nvUyprW9YJd9DZVnspxIpU+JvJzMamQRuQ
	/rheqR2qP8xKYMFul+/02sOKlyxhPBRmi43XmUiz0ItRRAWwsxTLw3WbBkIpYJcVFPttbo/Ry5j
	jO6Kekzb6IhqTCitqddxXP4HHNRHFMPieweSCdwjiCe4uKfmg4MuRNhWzKEH7stXTf6yf3nSjVA
	mkQ+M8FavBpqn0cG7rkSpWUWO2QUw3yZXydLz4NuoSSF0k6nHn8Hlv3UdQZZRs0SSResshPiGBH
	2iRaMjGBO9h961Se06VK6oxz2t2BR35Q+249SwMcNWfMAaSGJMP/4YyhcyYix5t2nhYoj9LAUc9
	obCO4Qv7g/1VeBI2hq0OXhTkiQ+7yPzKUjbedaj5BZu3qqpKgq3zkgBlkW0eiDipmMDIPTkYkTi
	LX0RUdm7RItc=
X-Received: by 2002:a05:7300:1484:b0:385:3595:5e87 with SMTP id 5a478bee46e88-38a725b834emr5554239eec.16.1797578328383;
        Thu, 17 Dec 2026 23:18:48 -0800 (PST)
Received: from p1.. (129-219-8-28.nat.asu.edu. [129.219.8.28])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a619ea61esm22438602eec.2.2026.12.17.23.18.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 23:18:48 -0800 (PST)
From: Xiang Mei <xmei5@asu.edu>
To: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	co+0c01f3aae4ccc28c@bugs.sh,
	Xiang Mei <xmei5@asu.edu>,
	stable@vger.kernel.org
Subject: [PATCH net] net: core: reject out-of-range mac_len in skb_mpls_push()
Date: Fri, 18 Dec 2026 00:18:46 -0700
Message-ID: <20261218071846.497170-1-xmei5@asu.edu>
X-Mailer: git-send-email 2.43.0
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

skb_mpls_push() memmove()s mac_len bytes without checking it.  mac_len is
an int and memmove() takes a size_t, so a negative value becomes a huge
length.

On the TC egress path tcf_mpls_act() passes skb_network_offset(skb), which
is negative when the 16-bit skb->network_header has wrapped.  An
unprivileged user namespace can arrange that with a netkit device whose
headroom pushes skb->data more than 64 KiB past skb->head, then send a
frame through an act_mpls PUSH filter:

  BUG: KASAN: out-of-bounds in skb_mpls_push (net/core/skbuff.c:6809)
  Read of size 18446744073709486094 at addr ffff888021960002 by task exploit/201
  CPU: 1 UID: 1000 PID: 201 Comm: exploit Not tainted 7.4.0-rc6+ #32
  Call Trace:
   kasan_check_range (mm/kasan/generic.c:186 mm/kasan/generic.c:200)
   __asan_memmove (mm/kasan/shadow.c:94)
   skb_mpls_push (net/core/skbuff.c:6809)
   tcf_mpls_act (net/sched/act_mpls.c:85)
   tcf_action_exec (net/sched/act_api.c:1175)
   mall_classify (net/sched/cls_matchall.c:42)
   __tcf_classify.constprop.0 (net/sched/cls_api.c:1779)
   tcf_classify (net/sched/cls_api.c:1828)
   tc_run (net/core/dev.c:4637)
   __dev_queue_xmit (net/core/dev.c:5036)
   packet_xmit (net/packet/af_packet.c:277)
   packet_sendmsg (net/packet/af_packet.c:3211)
   __sock_sendmsg (net/socket.c:816)
   __sys_sendto (net/socket.c:2281)
   __x64_sys_sendto (net/socket.c:2288)
   do_syscall_64 (arch/x86/entry/syscall_64.c:89)
   entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121)
  Kernel panic - not syncing: Fatal exception in interrupt

Require mac_len to describe a MAC header inside the linear data area, as
the kerneldoc already says it does.  Both callers drop the packet when
skb_mpls_push() fails.

Cc: stable@vger.kernel.org
Fixes: fa4e0f8855fc ("net/sched: fix corrupted L2 header with MPLS 'push' and 'pop' actions")
Reported-by: co+0c01f3aae4ccc28c@bugs.sh
Signed-off-by: Xiang Mei <xmei5@asu.edu>
---
Kyle Zeng's "net: preserve skb header offsets during headroom changes" [1]
fixes the same offset wrap, but only where an existing skb head is grown;
skb_mpls_push() is untouched.  Here the headroom is reserved when the skb
is first allocated, so those checks never run: with [1] applied and this
patch absent, the reproducer still hits the same out-of-bounds.  The two
are independent.

[1] https://lore.kernel.org/netdev/20261120192330.48965-1-kylebot@openai.com/

 net/core/skbuff.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/net/core/skbuff.c b/net/core/skbuff.c
index 8ac7ad1378a1..fbc515f8ee50 100644
--- a/net/core/skbuff.c
+++ b/net/core/skbuff.c
@@ -6792,6 +6792,9 @@ int skb_mpls_push(struct sk_buff *skb, __be32 mpls_lse, __be16 mpls_proto,
 	if (unlikely(!eth_p_mpls(mpls_proto)))
 		return -EINVAL;
 
+	if (unlikely((unsigned int)mac_len > skb_headlen(skb)))
+		return -EINVAL;
+
 	/* Networking stack does not allow simultaneous Tunnel and MPLS GSO. */
 	if (skb->encapsulation)
 		return -EINVAL;
-- 
2.43.0

