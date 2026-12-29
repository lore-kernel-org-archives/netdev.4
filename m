Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798562431;
	b=s3GM5AtIP4Mb5bJ5D6TJ8TdQBZdfuUe88upBJshgv8muLqIdXSukm7ymvc0YQ7AZkDLW
	 y7XLOOJgL5l+GvzTVFuGj43hJA/XcVtl2c5AsEGAEuLaXJHZAhnZOmkwW4vYkFJsS/uEz
	 2ZBqNlkhATarDAk2ft2FDZgTp9nF4R73jePGmO2j/rCfSUJSv2cApeoZYMNJzb6wX59Hx
	 f3WhNQAdpi54wD5Qn42iIcO/f/B/GZ8WOriNY15vo1CpI32RBITAUsNbVWwoDIqGr/01y
	 KJfSOubXt6FMRIv3HQ8u7eEYv+sLFmSvav5XJ2T0mWKHNkqWWXqQqSas5dKAJAQLxHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798562431;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:From:
	 To:Cc:Subject;
	bh=iwBQKY0Vuyy4xCfGsPQs3OQUEMZFYuN2EU15kHrDZkc=;
	b=EaXGp4D755GqXuXcVfYlaJDcwaSYTjZEcva/jMkqwNAOod/O2uTvPtTwXYePNpQ8EOa9
	 bv5gO0YGXrwGmkvHyOXMei2rW3xjG0fCTOkmSAzZyhCXwascyWXdDX5GUoUN6bF+ai7st
	 uwKZzfAw+HxUKJqwYMdO2xgv+cXtREN2MYsmxRbmAtwU6vrYyK2lkopAVKV59ifcvcOh1
	 12iRlNAeInaY3rdIh5+T9njoi1YHDg/BaOUkuesEWTF6vYiAEzzUpy+7muOzGZyTO0e8+
	 KNkvS2GBNdZQE6BqFWLto/pZQUwzp34YWBzBbqGB4PHi/jb/FdDNo+nIgc8pG0qYIZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asu.edu;
	spf=pass smtp.mailfrom=asu.edu;
	dkim=pass header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=QhKl51II;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E703606A31F
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 16:40:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E703606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=asu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=QhKl51II
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38aaeee5faaso658936eec.2
        for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 08:40:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=asu.edu; s=google; t=1798562429; x=1799167229; darn=vger.kernel.org;
        h=subject:cc:to:from:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iwBQKY0Vuyy4xCfGsPQs3OQUEMZFYuN2EU15kHrDZkc=;
        b=QhKl51IIcYQXnzbK9jBY6meSCI5LOHBCz1Fl+I1NtAfgjpBtZINDrn1CgASFIaQlKS
         33yMxbr0rFWTt3zxPRcccTSSy5lftbKOdWOttQj6fCIaLklKYmZGDS81Fm3qecMCNeXe
         3ETnqMPZG0HnBwV8nDMTan98kcsfpswUooMAoxX9UPo3eMBLn0NYdX4PXMoVa1z/62GO
         tCu4pRAaZSJJZY+RZKbzwHjtfDB/rJGlSZdiHruIu3dkX7GK3G+lek+oCpYm77MsIy1b
         sTA8DcUqXsGxFD/SwwR35FztjeOIK0hu2/0kRuNaGIsY2w+ZZTN+rx49aUPc+2u8iYqV
         nlKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798562429; x=1799167229;
        h=subject:cc:to:from:date:message-id:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iwBQKY0Vuyy4xCfGsPQs3OQUEMZFYuN2EU15kHrDZkc=;
        b=j2DgICIx0KEqqIg35oxnAXd2tUkHa7KGrrwefeCU0ajsfvTg2UhsIpgowVBJ+fzwME
         I/4FbtR/chkJ1pTBBtTQrNGiaX2ukx7VQfCqhSrfrM1FhF1cWY3KXWNEzSS3xnHmBK3d
         3KtC9R4/EWCAyDtKETstC87bKobfoC3trBB5xLBlcsxH/xUfzPbYvO+0/kDjsXTLqbkX
         SVSLH6YROXUqREfOJXispmb61P9JwsPVZrgu49AvK+vkScFzUBty9pcm1s94yP8bFStR
         ZPLXwXizfLLjqtyGW4crHSVB/o2ucOfJD1Hlt+q68VrCwOngMyVuApsAYxvdJZMovSkH
         VKHQ==
X-Gm-Message-State: AB4q+uHcDRIc9+KUOpk6zX6FlTej1tA11Tej9TF/PmPchbVZ4OdGE+mD
	J0jMQx5fX/ym1pkn/wye5iQT4s5JnUiVr2vA40wxTNGMY831q5QBY1M2nQaAlXkRNQ==
X-Gm-Gg: AZFdTZdtFGHnc3Jhavdy2VaLxhz09TFl2Ixnu/kEQofoE4J/X+LyVmtqGuKUzvPmqZz
	DA68BdInkf48DobD3ZGNZOPwH54m+ufANMSpIKgddSoQjlwhQDyf53fLk54N7vJcy8dUNFpDPyQ
	PBGyd0g8STPrs5pcGVhB3C0KT+LfjCfEDXx5oV69SWgrSWeczAeNS2Cwk7daD0QDU2e6GnqMA9v
	dgTEdwjWKyFwqqGrDL1WWf7F4tIlRsvdN7Y9g0t0t7uKwK4V+9Kl0q2VIE8iId2sA/IpckNGEqf
	xRZa0viOHhtybnzAqvu3zW7nwCIahtwHRQ+YLWapMzgPYoUQU/H1j1i5ibVbQJBVrgaSOxF69by
	QS0F9tA2FLXZAg73Y06RiWXz579056HomuCCAOjkNEmBHMFP8jY1aLKkzPQiKOKbwYLMEJUxMWI
	76c62RbL5eNpkmtaZ9xjcWNifEh17AZYcrDhTVXn/UJ75OaMfSNFbKCsbS0SMq5+f6SCNK4I+9+
	Hr4e2O9xj3L3lKkTzPiEPX4+x3BoIA8Xa5X+dAr8fJ5J370SPFjYAYi9tVLc8srgrPIr3nC2MPx
	tS/WbioUCDazP/FtBynrfx7R2xd4cgAUk36Q8XpMtwCIgiQBCnp0
X-Received: by 2002:a05:7301:428c:b0:38a:b758:a26f with SMTP id 5a478bee46e88-38b27838a6cmr31137390eec.2.1798562429107;
        Tue, 29 Dec 2026 08:40:29 -0800 (PST)
Received: from 08-netdevsim-rate-parent.eml ([2607:fb91:4185:7cd1:bff7:70cf:507c:7bf6])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38bfd67a38asm76869452eec.3.2026.12.29.08.40.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 08:40:28 -0800 (PST)
Message-ID: <6b33e27c.1fad86d2.172765.aae5@mx.google.com>
Date: Tue, 29 Dec 2026 08:40:28 -0800 (PST)
From: Rahul Priolkar <rahul.priolkar@asu.edu>
To: Jakub Kicinski <kuba@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Jiri Pirko <jiri@resnulli.us>,
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>
Cc: netdev@vger.kernel.org
Subject: [BUG] netdevsim: rate_parent debugfs read can return stale bytes
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list

Hello,

We have identified a use-after-free in the netdevsim driver's
rate_parent debugfs file. The file returns the name of the parent of a
netdevsim port or rate node. When rate nodes are reconfigured or
deleted concurrently with a read, the read can access the parent name
after it has been freed, returning stale or unrelated bytes to
userspace.

We reproduced the issue on v7.4-rc4, v7.4-rc5 (fe6ff8d5d675), and
v7.4 (87b69755cfd3) using x86_64 KVM guests. On v7.4, KASAN reported
16 use-after-free reads during a 150-second concurrent run, and none
when the operations were serialized.

Use-after-free during a rate_parent read: _copy_to_user() reading 41
bytes from a freed 64-byte region via simple_read_from_buffer().

[   12.507133][ T5147] BUG: KASAN: slab-use-after-free in _copy_to_user+0x79/0xb0
[   12.507145][ T5147] Read of size 41 at addr ffff88802d72b780 by task nsim-rate-paren/5147
[   12.507149][ T5147] 
[   12.507153][ T5147] CPU: 0 UID: 0 PID: 5147 Comm: nsim-rate-paren Not tainted 7.4.0 #1 PREEMPT(full) 
[   12.507158][ T5147] Hardware name: QEMU Ubuntu 26.04 PC (i440FX + PIIX, 1996), BIOS 1.17.0-debian-1.17.0-1ubuntu1 04/01/2014
[   12.507162][ T5147] Call Trace:
[   12.507164][ T5147]  <TASK>
[   12.507167][ T5147]  dump_stack_lvl+0xe8/0x150
[   12.507174][ T5147]  print_address_description+0x55/0x1e0
[   12.507179][ T5147]  ? _copy_to_user+0x79/0xb0
[   12.507183][ T5147]  print_report+0x58/0x70
[   12.507187][ T5147]  kasan_report+0x117/0x150
[   12.507192][ T5147]  ? __might_fault+0xaf/0x130
[   12.507198][ T5147]  ? _copy_to_user+0x79/0xb0
[   12.507202][ T5147]  kasan_check_range+0x264/0x2c0
[   12.507207][ T5147]  _copy_to_user+0x79/0xb0
[   12.507212][ T5147]  simple_read_from_buffer+0xe1/0x170
[   12.507218][ T5147]  full_proxy_read+0x127/0x1f0
[   12.507224][ T5147]  ? __pfx_full_proxy_read+0x10/0x10
[   12.507228][ T5147]  vfs_read+0x20c/0xa70
[   12.507232][ T5147]  ? __pfx_vfs_read+0x10/0x10
[   12.507235][ T5147]  ? __fget_files+0x2a/0x420
[   12.507241][ T5147]  ? __fget_files+0x2a/0x420
[   12.507245][ T5147]  ? __fget_files+0x3a0/0x420
[   12.507249][ T5147]  ? __fget_files+0x2a/0x420
[   12.507254][ T5147]  __x64_sys_pread64+0x212/0x2d0
[   12.507257][ T5147]  ? __pfx___x64_sys_pread64+0x10/0x10
[   12.507262][ T5147]  do_syscall_64+0x171/0x540
[   12.507268][ T5147]  ? entry_SYSCALL_64_after_hwframe+0x77/0x7f
[   12.507272][ T5147]  entry_SYSCALL_64_after_hwframe+0x77/0x7f
[   12.507275][ T5147] RIP: 0033:0x456952
[   12.507280][ T5147] Code: 08 0f 85 e1 de ff ff 49 89 fb 48 89 f0 48 89 d7 48 89 ce 4c 89 c2 4d 89 ca 4c 8b 44 24 08 4c 8b 4c 24 10 4c 89 5c 24 08 0f 05 <c3> 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 00 f3 0f 1e fa 55 48 89 e5
[   12.507284][ T5147] RSP: 002b:00007f419ef69058 EFLAGS: 00000246 ORIG_RAX: 0000000000000011
[   12.507291][ T5147] RAX: ffffffffffffffda RBX: 0000000000000029 RCX: 0000000000456952
[   12.507293][ T5147] RDX: 0000000000000100 RSI: 00007f419ef690b0 RDI: 0000000000000007
[   12.507296][ T5147] RBP: 00007f419ef69080 R08: 0000000000000000 R09: 0000000000000000
[   12.507298][ T5147] R10: 0000000000000000 R11: 0000000000000246 R12: 00007f419ef696c0
[   12.507300][ T5147] R13: 0000000000000007 R14: 00007f419ef69ce4 R15: 00007fffbc4f2517
[   12.507303][ T5147]  </TASK>
[   12.507305][ T5147] 
[   12.507305][ T5147] Allocated by task 5148:
[   12.507308][ T5147]  kasan_save_track+0x3f/0x90
[   12.507312][ T5147]  __kasan_kmalloc+0x93/0xb0
[   12.507315][ T5147]  __kmalloc_noprof+0x36a/0x720
[   12.507319][ T5147]  nla_strdup+0x9d/0x140
[   12.507323][ T5147]  devlink_nl_rate_new_doit+0x4b5/0x8c0
[   12.507329][ T5147]  genl_family_rcv_msg_doit+0x22a/0x330
[   12.507334][ T5147]  genl_rcv_msg+0x61c/0x7a0
[   12.507338][ T5147]  netlink_rcv_skb+0x232/0x4b0
[   12.507341][ T5147]  genl_rcv+0x28/0x40
[   12.507345][ T5147]  netlink_unicast+0x954/0xad0
[   12.507348][ T5147]  netlink_sendmsg+0x7e4/0xb20
[   12.507351][ T5147]  sock_sendmsg_nosec+0x14e/0x190
[   12.507356][ T5147]  __sys_sendto+0x435/0x5c0
[   12.507359][ T5147]  __x64_sys_sendto+0xde/0x100
[   12.507362][ T5147]  do_syscall_64+0x171/0x540
[   12.507367][ T5147]  entry_SYSCALL_64_after_hwframe+0x77/0x7f
[   12.507370][ T5147] 
[   12.507370][ T5147] Freed by task 5148:
[   12.507372][ T5147]  kasan_save_track+0x3f/0x90
[   12.507375][ T5147]  kasan_save_free_info+0x46/0x50
[   12.507379][ T5147]  __kasan_slab_free+0x70/0x90
[   12.507382][ T5147]  kfree+0x1c7/0x650
[   12.507387][ T5147]  devlink_nl_rate_del_doit+0x4df/0x550
[   12.507390][ T5147]  genl_family_rcv_msg_doit+0x22a/0x330
[   12.507395][ T5147]  genl_rcv_msg+0x61c/0x7a0
[   12.507398][ T5147]  netlink_rcv_skb+0x232/0x4b0
[   12.507402][ T5147]  genl_rcv+0x28/0x40
[   12.507405][ T5147]  netlink_unicast+0x954/0xad0
[   12.507408][ T5147]  netlink_sendmsg+0x7e4/0xb20
[   12.507411][ T5147]  sock_sendmsg_nosec+0x14e/0x190
[   12.507415][ T5147]  __sys_sendto+0x435/0x5c0
[   12.507418][ T5147]  __x64_sys_sendto+0xde/0x100
[   12.507421][ T5147]  do_syscall_64+0x171/0x540
[   12.507425][ T5147]  entry_SYSCALL_64_after_hwframe+0x77/0x7f
[   12.507428][ T5147] 
[   12.507429][ T5147] The buggy address belongs to the object at ffff88802d72b780
[   12.507429][ T5147]  which belongs to the cache kmalloc-64 of size 64
[   12.507432][ T5147] The buggy address is located 0 bytes inside of
[   12.507432][ T5147]  freed 64-byte region [ffff88802d72b780, ffff88802d72b7c0)

Could you please confirm this finding in netdevsim?

Thank you,
Rahul Priolkar
