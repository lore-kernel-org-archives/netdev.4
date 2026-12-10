Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796884420;
	b=xE+jR1VdlX00Gir6CMapzkvW17+JQLqFPpG+RRgEQLfgm7IBLnPTphbWV0Icpgy/841f
	 nOVyWxTsHdF2fCg9dgzG1j805VwdfuQcCpdExhzUoV+uhfAWovAdpK6aEhNBfT9HWa35M
	 6up/ZzBh4FEVYnPNDCm7QQ3llK6gwX1+qjzxX21tObHOnCAYLz3vpR6gEUU7f1uw6ejbW
	 YSBPy6tvZG5tUVtvEUmXvdnmn+9qzaBOXQaBBull3vw9Ns5tPxGGpxG8bDL00967apJhi
	 OuJ80GGItVeZSLwzfP638Wyo5xSnBjRS76wo9vsV5ZNLzi+xXzjKXOHEegabex7JQqg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796884420;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=bsaJelBPoJpjsbAESWzTvuRxkxy0Va7TH2AH/mbqq4U=;
	b=pTz3GHwPLj+AslZ5lx2CgFmhgNsNVJUfLHxQ2qX/x2x3mFCQln/karluo8wtLGhZunGk
	 s6q80utTqN5C1cV6wypx/BhPO3ZHl0Jsx6UfDFaDH0pdwe7CT9OlZ/mCGmu7JxkphCllD
	 7X+UiR2dCBsZM21XDvR/xScomKN2ogU1ryS+bDSouhbIqb4+cHS8G/B/r9Zp4V/TLqEcd
	 Gym/mry3UsftFxyGaa3PnDDk98vF+48f14O8lutpeL9iszuPQtPtLYJMAn906GJqTgySR
	 mblHWK27hCvODD70ruwt92sap9m9ze3pqPKZht7VLpmHbPC+f4cu4VaqAUWN8KyoF0A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="T9B2sy/J";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D5EA606A31A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 06:33:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D5EA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T9B2sy/J
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6b8977f2785so2332801a12.3
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 22:33:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796884418; cv=none;
        d=google.com; s=arc-20260327;
        b=IAZsj3O9QTG8vgaz50H+IqxeFF9aA74n301tVK7QhyoRnaLgNUMjK6+s660hKgwH2I
         kbfM5AoLlyDmUo89SzTOTFjpewghE/we1kffxadItN/0m9KodEy4Qn/6fAFDF0YPfCT6
         /41gN9FhPGnKCCLFrjqI7ph6KJNsA0yl7XK3qwDnOtsaXU6BgazHoFBkYyrDyDJK5Xza
         AUfwb0WTrlYyHuUz1iGUhT0mFvsrCP3KvdJEXngy5C75tBWodxj0CTh2mqCUvo/0lLka
         0JL5gbpvmEbZtSiKlhYWiBf5Ub3CW3dMcA+vP6UBvo7uYleHyIELWDtMOfICF84ywppg
         jn9A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=bsaJelBPoJpjsbAESWzTvuRxkxy0Va7TH2AH/mbqq4U=;
        fh=ayuQEkewNRFx9HISAyzO7FH4x7XqA37GqvM+5dsErlw=;
        b=n8WIEGLfsTtmMirS4QPZgjU696b9IYf2ks44RddkJ+vMrBhiixYm7EGYzc+pE2FBIX
         NvCks+jpV3YFOHLO8pokuYeECQm/ssahXutR5QhG+JvZgIdWgYh+QE6//2hEwOiwfpTP
         O0oZz4+vM3CRGJxpoipFFoLMatRXJEZuhDCGuDwpLTfkUHXy4S038LmYYEMYWdPJTWtA
         hVw569T2/OhFjXwxMwXQp7Ug0z0uV4omYQcLWxEIzUT7BnCgZyjHiUxzWr3PB+gg2ndI
         ZUyJdkwdsZryVDXGB3d183wvIwIn/BPEdt9On3qv1P7v/7/hecHsrMrs9t6g9jMDpnzE
         gMNQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796884418; x=1797489218; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bsaJelBPoJpjsbAESWzTvuRxkxy0Va7TH2AH/mbqq4U=;
        b=T9B2sy/JiXdBiEmC+15DAXqbBsjge2QWCmbXCdeMOtYk5wWjRc2KQeK7UQbRbF1GZS
         gDwmwV+vffKTSmUJbyLraXeX+GgIPT4JvnepIGvOgV0gI6ukCgWQUXIBvaR8faks/4tZ
         ZoVyysBnCGagcr+TWuZj2V8zxZP8xhuywsv8H4MTKXgz2O8IT/db95I+2V2bWdlJumhi
         eh8R6lB5R8/fd5d1L4LiVsbtzveI8A20/KZ3tGlCHp9uikvBAhwLjxlabEd6u62CvYFq
         6keHIf0r3fuZwxBDkrmNdxVgwlgtx7ITwrl5QokJ+jlkaZOrJV4B9HWfcZfszEjG5Ru2
         uhOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796884418; x=1797489218;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=bsaJelBPoJpjsbAESWzTvuRxkxy0Va7TH2AH/mbqq4U=;
        b=m4w1ZYQSd5oevPbM+sbTbXsNB7iQWFYzMzJeN61IK7nk08Pb2vt8vxi+bBZcQKWdWw
         wv1hnEQcJOVk+uVcFdVvPsxWGvrFS0pix8XqYlAeJnrC441Zkk21G8Gwoia3/5c1qyCv
         Ar+7Hos/ijO+WtPuiO2cuwT07ca99YiqB/LwecQL9x9MEAl6z2usF9PK12O+aM7RatcL
         FeAcbioc6pGQKKY/qfqlJPm00kHbbyydm6xCQe9mwDIFZT5EyGaYgyKXGPa09tQqrEUd
         inKyHoNMDx46LXtLQ8XWpdOypfMF1h42nDoB0ujpUg2tMu9+inE3b9qs2/guVXTBzh0p
         +ZFA==
X-Forwarded-Encrypted: i=1; AL+hErH/xddXS57FMjI3e0oivd+KTepFcweB+OKejGeOyBW2lmZJDqIsPDZ+w7gNQecn3GjapEODn+U=@vger.kernel.org
X-Gm-Message-State: AB4q+uFsZ59Du8LpxsRZotVKsIq9KJcF0wLdcl62YJox52XVH1lwcX3G
	trhgUja0BtplH748OjIIO7c2l7upeDrdJAkXs50JOZbfPIR/iO+B3RPbOs/fwaMAj+x/tLM0rZ6
	8G59862xcueqDsPnsGjtwEINlkRvo+NU=
X-Gm-Gg: AZFdTZf5a/6lgel/cMdNoyBfOBzpzTasixAQh06QADa9aDxSqd3sv3oNLUoT+0xz0NI
	nDWfkAjRH99qeeP4MYWRQRTnikVjCAI5iFeXx0gqbUaHFuxVWgWjsARiGDGdGCbpcjUl9AAqVoK
	R3oWRXwMNbOd6rUzf4sGe2Ah4Bu9SH9sLtQuuHqGliOSqJsB3J10Lj1hstBihkdk/XDKesmKpvR
	tJQNU7d8wJdcm2Cr6DljHNzCbaWvJuGymGbWW8f58J897KpCnfHqRBDdJu9VNDxo4oolK0qSJL5
	GxmUL79NpmDVytjhBdXXIR0ffD44+wIbKapqd3mQTNUrltwmk9ARqDjGhpQIZIh4xSpADrCuBZb
	BczB6cFCmwnTBzogfg9APnI5r6Kvfd3aKfm12hNmIi+0jaKe8n4809cmEN1nnzC9RUhUu39bUBj
	h51tuVQcJQxlmWGDq2ljmf
X-Received: by 2002:a05:6402:5107:b0:6ba:201b:ca31 with SMTP id
 4fb4d7f45d1cf-6be5d677a2amr3005255a12.6.1796884417274; Wed, 09 Dec 2026
 22:33:37 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: =?UTF-8?B?6ZKx5LiA6ZOt?= <yimingqian591@gmail.com>
Date: Thu, 10 Dec 2026 14:33:24 +0800
X-Gm-Features: Aa3M54oUg41B-DjcLQkXOnzblu8J6h2PI_AZJsj1auuYQDJBY5TGuByhpESiuCk
Message-ID: <CAL_bE8LtC4xgb4Z9M2ZGVxXQPtDaQz0EsozJ8oWAEaLrVDRs_g@mail.gmail.com>
Subject: [BUG] net/ncsi: protect RCU-visible object lifetimes
To: Samuel Mendoza-Jonas <sam@mendozajonas.com>
Cc: Paul Fertser <fercerpav@gmail.com>, netdev@vger.kernel.org, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>
Content-Type: multipart/mixed; boundary="0000000000006544db066241c149"

--0000000000006544db066241c149
Content-Type: text/plain; charset="UTF-8"

Hello maintainers,

I found an RCU lifetime race in NCSI teardown. On upstream master
07aa4b02beee4a457f4d96b3a26d1a51faa2538f, ncsi_remove_package() unlinks its
package with list_del_rcu() and then immediately frees it. Concurrent
ncsi_set_interface_nl() can find that package through ndp->packages and write
to package->lock after the object has been freed.

The relevant source is:

/* net/ncsi/ncsi-manage.c: ncsi_remove_package() */
spin_lock_irqsave(&ndp->lock, flags);
list_del_rcu(&np->node);
ndp->package_num--;
spin_unlock_irqrestore(&ndp->lock, flags);

kfree(np);

/* net/ncsi/ncsi-netlink.c: ncsi_set_interface_nl() */
NCSI_FOR_EACH_PACKAGE(ndp, np)
if (np->id == package_id)
package = np;
...
spin_lock_irqsave(&package->lock, flags);

The same lifetime mismatch exists for channels in ncsi_remove_channel().
ncsi_unregister_dev() removes packages and channels while Netlink callbacks
can still be using them. list_del_rcu() unlinks a node for future traversals;
it does not wait for existing users or protect a pointer held beyond the
traversal. The KASAN trace below records a 4-byte write into a freed 96-byte
kmalloc object from ncsi_set_interface_nl(), followed by a kernel page fault.

I reproduced this by repeatedly unregistering and registering an in-kernel
NCSI test device while a userspace PoC sent SET_INTERFACE and SET_CHANNEL_MASK
Generic Netlink requests. The target NCSI code and test fixture were built into
the kernel; CONFIG_MODULES was disabled, so no .ko was loaded. The baseline
KASAN run produced the report below. With the proposed fix, the same 24-thread,
45-second PoC completed 231,397 requests with no KASAN report, Oops, page fault,
or warning.

The test requires privileged device/Netlink operations. I have not established
an unprivileged or remote trigger path.

KASAN report from the vulnerable upstream build:

[   62.195092] ==================================================================
[   62.196692] BUG: KASAN: slab-use-after-free in
ncsi_set_interface_nl+0x9ce/0xae0
[   62.199877] Write of size 4 at addr ff1100000d87facc by task
ncsi_rcu_race/114
[   62.200832]
[   62.204402] CPU: 7 UID: 0 PID: 114 Comm: ncsi_rcu_race Not tainted
7.4.0-rc6-00040-g07aa4b02beee-dirty #3 PREEMPT(lazy)
[   62.205723] Hardware name: QEMU Standard PC (i440FX + PIIX, 1996),
BIOS 1.15.0-1 04/01/2014
[   62.207318] Call Trace:
[   62.207934]  <TASK>
[   62.208624]  dump_stack_lvl+0xab/0xe0
[   62.210027]  print_report+0xcb/0x5e0
[   62.210822]  ? ncsi_set_interface_nl+0x9ce/0xae0
[   62.211744]  kasan_report+0xb8/0xf0
[   62.212578]  ? ncsi_set_interface_nl+0x9ce/0xae0
[   62.213592]  ncsi_set_interface_nl+0x9ce/0xae0
[   62.214514]  genl_family_rcv_msg_doit+0x1ff/0x2f0
[   62.215406]  ? __pfx_genl_family_rcv_msg_doit+0x10/0x10
[   62.216313]  ? bpf_lsm_capable+0x9/0x10
[   62.217105]  ? security_capable+0x36/0xc0
[   62.217877]  genl_rcv_msg+0x503/0x7d0
[   62.218689]  ? __pfx_genl_rcv_msg+0x10/0x10
[   62.219568]  ? __refill_objects_node+0x630/0x6f0
[   62.220358]  ? __pfx_ncsi_set_interface_nl+0x10/0x10
[   62.221350]  netlink_rcv_skb+0x14b/0x410
[   62.222085]  ? __pfx_genl_rcv_msg+0x10/0x10
[   62.222886]  ? __pfx_netlink_rcv_skb+0x10/0x10
[   62.223695]  ? __pfx___netlink_lookup+0x10/0x10
[   62.224426]  ? is_vmalloc_addr+0x86/0xa0
[   62.225255]  genl_rcv+0x28/0x40
[   62.226028]  netlink_unicast+0x7ba/0xa30
[   62.226780]  ? __pfx_netlink_unicast+0x10/0x10
[   62.227590]  ? lapic_next_event+0x10/0x20
[   62.228579]  netlink_sendmsg+0x9cd/0x10b0
[   62.229385]  ? __pfx_netlink_sendmsg+0x10/0x10
[   62.230314]  ? selinux_socket_sendmsg+0x18f/0x2e0
[   62.231081]  ? __pfx_netlink_sendmsg+0x10/0x10
[   62.231830]  ? ____sys_sendmsg+0x946/0xa90
[   62.232542]  ____sys_sendmsg+0x946/0xa90
[   62.233299]  ? __pfx_____sys_sendmsg+0x10/0x10
[   62.234016]  ? __pfx_copy_msghdr_from_user+0x10/0x10
[   62.234999]  ? release_sock+0x161/0x210
[   62.235909]  ? netlink_insert+0x154/0x1090
[   62.236632]  ___sys_sendmsg+0x195/0x250
[   62.237563]  ? __pfx____sys_sendmsg+0x10/0x10
[   62.238486]  ? __pfx__raw_spin_lock_irqsave+0x10/0x10
[   62.239442]  ? __wake_up+0x3f/0x60
[   62.240172]  ? netlink_bind+0x3ff/0xa40
[   62.241026]  ? __pfx_netlink_bind+0x10/0x10
[   62.241778]  ? fdget+0x193/0x430
[   62.242548]  __sys_sendmsg+0x14d/0x200
[   62.243452]  ? stream_open+0xd/0x60
[   62.244110]  ? __pfx___sys_sendmsg+0x10/0x10
[   62.245066]  ? rseq_register.constprop.0+0x223/0x310
[   62.246075]  do_syscall_64+0xee/0x500
[   62.246958]  entry_SYSCALL_64_after_hwframe+0x77/0x7f
[   62.247936] RIP: 0033:0x44e88d
[   62.249691] Code: 28 89 54 24 1c 48 89 74 24 10 89 7c 24 08 e8 3a
9e 02 00 8b 54 24 1c 48 8b 74 24 10 41 89 c0 8b 7c 24 08 b8 2e 00 00
00 0f 05 <48> 3d 00 f0 ff ff 77 33 44 89 c7 48 89 44 24 08 e8 7e 9e 02
00 48
[   62.250752] RSP: 002b:00007fd18bb770c0 EFLAGS: 00000293 ORIG_RAX:
000000000000002e
[   62.251713] RAX: ffffffffffffffda RBX: 0000000000000003 RCX: 000000000044e88d
[   62.252418] RDX: 0000000000000040 RSI: 00007fd18bb77160 RDI: 0000000000000004
[   62.253017] RBP: 0000000000000004 R08: 0000000000000000 R09: 00007fd18c379000
[   62.253605] R10: 0000000000000001 R11: 0000000000000293 R12: ffffffff00080008
[   62.254192] R13: 00007fd18bb77110 R14: 00007fd18bb77160 R15: 00007ffeb95a5fe8
[   62.254947]  </TASK>
[   62.255583]
[   62.255892] Allocated by task 112:
[   62.262362]
[   62.262587] Freed by task 112:
[   62.268517]
[   62.268883] The buggy address belongs to the object at ff1100000d87fa80
[   62.268883]  which belongs to the cache kmalloc-96 of size 96
[   62.269536] The buggy address is located 76 bytes inside of
[   62.269536]  freed 96-byte region [ff1100000d87fa80, ff1100000d87fae0)
[   62.270130]
[   62.270405] The buggy address belongs to the physical page:
[   62.280878]
[   62.281016] Memory state around the buggy address:
[   62.282669]  ff1100000d87f980: 00 00 00 00 00 00 00 00 00 00 00 00
fc fc fc fc
[   62.283180]  ff1100000d87fa00: 00 00 00 00 00 00 00 00 00 00 00 fc
fc fc fc fc
[   62.283602] >ff1100000d87fa80: fa fb fb fb fb fb fb fb fb fb fb fb
fc fc fc fc
[   62.283965]                                               ^
[   62.284537]  ff1100000d87fb00: fa fb fb fb fb fb fb fb fb fb fb fb
fc fc fc fc
[   62.284919]  ff1100000d87fb80: fa fb fb fb fb fb fb fb fb fb fb fb
fc fc fc fc
[   62.285367] ==================================================================

The proposed fix below defers package and channel reclamation past RCU readers
and holds references across Netlink/VLAN users. It is based on
Fixes: 2d283bdd079c ("net/ncsi: Resource management").

The test-fixture patch is only for reproducing this race; it is not part of the
proposed kernel change. Attached are the built-in fixture patch, userspace PoC,
and the baseline and fixed run logs.

AI assistance was used to audit the NCSI object lifetimes, develop the
reproducer, and prepare the proposed fix.

---

diff --git a/net/ncsi/internal.h b/net/ncsi/internal.h
index 2c9d1f22c16a..d7047b9c61ca 100644
--- a/net/ncsi/internal.h
+++ b/net/ncsi/internal.h
@@ -6,6 +6,9 @@
 #ifndef __NCSI_INTERNAL_H__
 #define __NCSI_INTERNAL_H__

+#include <linux/completion.h>
+#include <linux/refcount.h>
+
 enum {
  NCSI_CAP_BASE = 0,
  NCSI_CAP_GENERIC = 0,
@@ -239,6 +242,7 @@ struct ncsi_channel {
  } monitor;
  struct list_head            node;
  struct list_head            link;
+ struct rcu_head              rcu_head;
 };

 struct ncsi_package {
@@ -253,6 +257,7 @@ struct ncsi_package {
  bool                 multi_channel; /* Enable multiple channels  */
  u32                  channel_whitelist; /* Channels to configure */
  struct ncsi_channel  *preferred_channel; /* Primary channel      */
+ struct rcu_head      rcu_head;
 };

 struct ncsi_request {
@@ -317,6 +322,8 @@ struct vlan_vid {

 struct ncsi_dev_priv {
  struct ncsi_dev     ndev;            /* Associated NCSI device     */
+ refcount_t          refcnt;          /* References held by lookups */
+ struct completion   refcnt_zero;
  unsigned int        flags;           /* NCSI device flags          */
 #define NCSI_DEV_PROBED 1            /* Finalized NCSI topology    */
 #define NCSI_DEV_HWA 2            /* Enabled HW arbitration     */
@@ -399,6 +406,8 @@ struct ncsi_request *ncsi_alloc_request(struct
ncsi_dev_priv *ndp,
  unsigned int req_flags);
 void ncsi_free_request(struct ncsi_request *nr);
 struct ncsi_dev *ncsi_find_dev(struct net_device *dev);
+struct ncsi_dev_priv *ncsi_find_dev_get(struct net_device *dev);
+void ncsi_dev_put(struct ncsi_dev_priv *ndp);
 int ncsi_process_next_channel(struct ncsi_dev_priv *ndp);
 bool ncsi_channel_has_link(struct ncsi_channel *channel);
 bool ncsi_channel_is_last(struct ncsi_dev_priv *ndp,
diff --git a/net/ncsi/ncsi-manage.c b/net/ncsi/ncsi-manage.c
index c5cf2ca0385c..b2361c9ee46a 100644
--- a/net/ncsi/ncsi-manage.c
+++ b/net/ncsi/ncsi-manage.c
@@ -242,6 +242,15 @@ struct ncsi_channel *ncsi_add_channel(struct
ncsi_package *np, unsigned char id)
  return nc;
 }

+static void ncsi_free_channel_rcu(struct rcu_head *rcu)
+{
+ struct ncsi_channel *nc = container_of(rcu, struct ncsi_channel, rcu_head);
+
+ kfree(nc->mac_filter.addrs);
+ kfree(nc->vlan_filter.vids);
+ kfree(nc);
+}
+
 static void ncsi_remove_channel(struct ncsi_channel *nc)
 {
  struct ncsi_package *np = nc->package;
@@ -249,10 +258,6 @@ static void ncsi_remove_channel(struct ncsi_channel *nc)

  spin_lock_irqsave(&nc->lock, flags);

- /* Release filters */
- kfree(nc->mac_filter.addrs);
- kfree(nc->vlan_filter.vids);
-
  nc->state = NCSI_CHANNEL_INACTIVE;
  spin_unlock_irqrestore(&nc->lock, flags);
  ncsi_stop_channel_monitor(nc);
@@ -263,7 +268,7 @@ static void ncsi_remove_channel(struct ncsi_channel *nc)
  np->channel_num--;
  spin_unlock_irqrestore(&np->lock, flags);

- kfree(nc);
+ call_rcu(&nc->rcu_head, ncsi_free_channel_rcu);
 }

 struct ncsi_package *ncsi_find_package(struct ncsi_dev_priv *ndp,
@@ -326,7 +331,7 @@ void ncsi_remove_package(struct ncsi_package *np)
  ndp->package_num--;
  spin_unlock_irqrestore(&ndp->lock, flags);

- kfree(np);
+ kfree_rcu(np, rcu_head);
 }

 void ncsi_find_package_and_channel(struct ncsi_dev_priv *ndp,
@@ -419,15 +424,44 @@ void ncsi_free_request(struct ncsi_request *nr)
 struct ncsi_dev *ncsi_find_dev(struct net_device *dev)
 {
  struct ncsi_dev_priv *ndp;
+ struct ncsi_dev *nd = NULL;

+ /* The caller must prevent the matching device from being unregistered. */
+ rcu_read_lock();
  NCSI_FOR_EACH_DEV(ndp) {
- if (ndp->ndev.dev == dev)
- return &ndp->ndev;
+ if (ndp->ndev.dev == dev) {
+ nd = &ndp->ndev;
+ break;
+ }
  }
+ rcu_read_unlock();
+
+ return nd;
+}
+
+struct ncsi_dev_priv *ncsi_find_dev_get(struct net_device *dev)
+{
+ struct ncsi_dev_priv *ndp;
+
+ rcu_read_lock();
+ NCSI_FOR_EACH_DEV(ndp) {
+ if (ndp->ndev.dev == dev &&
+    refcount_inc_not_zero(&ndp->refcnt)) {
+ rcu_read_unlock();
+ return ndp;
+ }
+ }
+ rcu_read_unlock();

  return NULL;
 }

+void ncsi_dev_put(struct ncsi_dev_priv *ndp)
+{
+ if (refcount_dec_and_test(&ndp->refcnt))
+ complete(&ndp->refcnt_zero);
+}
+
 static void ncsi_request_timeout(struct timer_list *t)
 {
  struct ncsi_request *nr = timer_container_of(nr, t, timer);
@@ -1667,26 +1701,25 @@ int ncsi_vlan_rx_add_vid(struct net_device
*dev, __be16 proto, u16 vid)
  struct ncsi_dev_priv *ndp;
  unsigned int n_vids = 0;
  struct vlan_vid *vlan;
- struct ncsi_dev *nd;
  bool found = false;
+ int ret;

  if (vid == 0)
  return 0;

- nd = ncsi_find_dev(dev);
- if (!nd) {
+ ndp = ncsi_find_dev_get(dev);
+ if (!ndp) {
  netdev_warn(dev, "NCSI: No net_device?\n");
  return 0;
  }

- ndp = TO_NCSI_DEV_PRIV(nd);
-
  /* Add the VLAN id to our internal list */
  list_for_each_entry_rcu(vlan, &ndp->vlan_vids, list) {
  n_vids++;
  if (vlan->vid == vid) {
  netdev_dbg(dev, "NCSI: vid %u already registered\n",
    vid);
+ ncsi_dev_put(ndp);
  return 0;
  }
  }
@@ -1694,12 +1727,15 @@ int ncsi_vlan_rx_add_vid(struct net_device
*dev, __be16 proto, u16 vid)
  netdev_warn(dev,
     "tried to add vlan id %u but NCSI max already registered (%u)\n",
     vid, NCSI_MAX_VLAN_VIDS);
+ ncsi_dev_put(ndp);
  return -ENOSPC;
  }

  vlan = kzalloc_obj(*vlan);
- if (!vlan)
+ if (!vlan) {
+ ncsi_dev_put(ndp);
  return -ENOMEM;
+ }

  vlan->proto = proto;
  vlan->vid = vid;
@@ -1708,8 +1744,10 @@ int ncsi_vlan_rx_add_vid(struct net_device
*dev, __be16 proto, u16 vid)
  netdev_dbg(dev, "NCSI: Added new vid %u\n", vid);

  found = ncsi_kick_channels(ndp) != 0;
+ ret = found ? ncsi_process_next_channel(ndp) : 0;
+ ncsi_dev_put(ndp);

- return found ? ncsi_process_next_channel(ndp) : 0;
+ return ret;
 }
 EXPORT_SYMBOL_GPL(ncsi_vlan_rx_add_vid);

@@ -1717,20 +1755,18 @@ int ncsi_vlan_rx_kill_vid(struct net_device
*dev, __be16 proto, u16 vid)
 {
  struct vlan_vid *vlan, *tmp;
  struct ncsi_dev_priv *ndp;
- struct ncsi_dev *nd;
  bool found = false;
+ int ret;

  if (vid == 0)
  return 0;

- nd = ncsi_find_dev(dev);
- if (!nd) {
+ ndp = ncsi_find_dev_get(dev);
+ if (!ndp) {
  netdev_warn(dev, "NCSI: no net_device?\n");
  return 0;
  }

- ndp = TO_NCSI_DEV_PRIV(nd);
-
  /* Remove the VLAN id from our internal list */
  list_for_each_entry_safe(vlan, tmp, &ndp->vlan_vids, list)
  if (vlan->vid == vid) {
@@ -1742,12 +1778,15 @@ int ncsi_vlan_rx_kill_vid(struct net_device
*dev, __be16 proto, u16 vid)

  if (!found) {
  netdev_err(dev, "NCSI: vid %u wasn't registered!\n", vid);
+ ncsi_dev_put(ndp);
  return -EINVAL;
  }

  found = ncsi_kick_channels(ndp) != 0;
+ ret = found ? ncsi_process_next_channel(ndp) : 0;
+ ncsi_dev_put(ndp);

- return found ? ncsi_process_next_channel(ndp) : 0;
+ return ret;
 }
 EXPORT_SYMBOL_GPL(ncsi_vlan_rx_kill_vid);

@@ -1775,6 +1814,8 @@ struct ncsi_dev *ncsi_register_dev(struct net_device *dev,
  nd->state = ncsi_dev_state_registered;
  nd->dev = dev;
  nd->handler = handler;
+ refcount_set(&ndp->refcnt, 1);
+ init_completion(&ndp->refcnt_zero);
  ndp->pending_req_num = 0;
  INIT_LIST_HEAD(&ndp->channel_queue);
  INIT_LIST_HEAD(&ndp->vlan_vids);
@@ -1960,15 +2001,18 @@ void ncsi_unregister_dev(struct ncsi_dev *nd)

  dev_remove_pack(&ndp->ptype);

- list_for_each_entry_safe(np, tmp, &ndp->packages, node)
- ncsi_remove_package(np);
-
  spin_lock_irqsave(&ncsi_dev_lock, flags);
  list_del_rcu(&ndp->node);
  spin_unlock_irqrestore(&ncsi_dev_lock, flags);

+ synchronize_rcu();
+ ncsi_dev_put(ndp);
+ wait_for_completion(&ndp->refcnt_zero);
  disable_work_sync(&ndp->work);

+ list_for_each_entry_safe(np, tmp, &ndp->packages, node)
+ ncsi_remove_package(np);
+
  kfree(ndp);
 }
 EXPORT_SYMBOL_GPL(ncsi_unregister_dev);
diff --git a/net/ncsi/ncsi-netlink.c b/net/ncsi/ncsi-netlink.c
index 8cc538358f6a..f3c6a65251be 100644
--- a/net/ncsi/ncsi-netlink.c
+++ b/net/ncsi/ncsi-netlink.c
@@ -31,11 +31,11 @@ static const struct nla_policy
ncsi_genl_policy[NCSI_ATTR_MAX + 1] = {
  [NCSI_ATTR_CHANNEL_MASK] = { .type = NLA_U32 },
 };

-static struct ncsi_dev_priv *ndp_from_ifindex(struct net *net, u32 ifindex)
+static struct ncsi_dev_priv *ndp_from_ifindex(struct net *net, u32 ifindex,
+      struct genl_info *info)
 {
  struct ncsi_dev_priv *ndp;
  struct net_device *dev;
- struct ncsi_dev *nd;
  struct ncsi_dev;

  if (!net)
@@ -47,13 +47,25 @@ static struct ncsi_dev_priv
*ndp_from_ifindex(struct net *net, u32 ifindex)
  return NULL;
  }

- nd = ncsi_find_dev(dev);
- ndp = nd ? TO_NCSI_DEV_PRIV(nd) : NULL;
+ ndp = ncsi_find_dev_get(dev);

  dev_put(dev);
+ if (info && ndp)
+ memcpy(info->ctx, &ndp, sizeof(ndp));
+
  return ndp;
 }

+static void ncsi_genl_post_doit(const struct genl_split_ops *ops,
+ struct sk_buff *skb, struct genl_info *info)
+{
+ struct ncsi_dev_priv *ndp;
+
+ memcpy(&ndp, info->ctx, sizeof(ndp));
+ if (ndp)
+ ncsi_dev_put(ndp);
+}
+
 static int ncsi_write_channel_info(struct sk_buff *skb,
    struct ncsi_dev_priv *ndp,
    struct ncsi_channel *nc)
@@ -170,7 +182,7 @@ static int ncsi_pkg_info_nl(struct sk_buff *msg,
struct genl_info *info)
  return -EINVAL;

  ndp = ndp_from_ifindex(genl_info_net(info),
-       nla_get_u32(info->attrs[NCSI_ATTR_IFINDEX]));
+       nla_get_u32(info->attrs[NCSI_ATTR_IFINDEX]), info);
  if (!ndp)
  return -ENODEV;

@@ -192,7 +204,9 @@ static int ncsi_pkg_info_nl(struct sk_buff *msg,
struct genl_info *info)
  kfree_skb(skb);
  return -EMSGSIZE;
  }
+ rcu_read_lock();
  rc = ncsi_write_package_info(skb, ndp, package_id);
+ rcu_read_unlock();

  if (rc) {
  nla_nest_cancel(skb, attr);
@@ -229,33 +243,40 @@ static int ncsi_pkg_info_all_nl(struct sk_buff *skb,
  return -EINVAL;

  ndp = ndp_from_ifindex(get_net(sock_net(skb->sk)),
-       nla_get_u32(attrs[NCSI_ATTR_IFINDEX]));
+       nla_get_u32(attrs[NCSI_ATTR_IFINDEX]), NULL);

  if (!ndp)
  return -ENODEV;

  package_id = cb->args[0];
  package = NULL;
+ rcu_read_lock();
  NCSI_FOR_EACH_PACKAGE(ndp, np)
  if (np->id == package_id)
  package = np;

- if (!package)
+ if (!package) {
+ rcu_read_unlock();
+ ncsi_dev_put(ndp);
  return 0; /* done */
+ }

  hdr = genlmsg_put(skb, NETLINK_CB(cb->skb).portid, cb->nlh->nlmsg_seq,
   &ncsi_genl_family, NLM_F_MULTI,  NCSI_CMD_PKG_INFO);
  if (!hdr) {
  rc = -EMSGSIZE;
+ rcu_read_unlock();
  goto err;
  }

  attr = nla_nest_start_noflag(skb, NCSI_ATTR_PACKAGE_LIST);
  if (!attr) {
  rc = -EMSGSIZE;
+ rcu_read_unlock();
  goto err;
  }
  rc = ncsi_write_package_info(skb, ndp, package->id);
+ rcu_read_unlock();
  if (rc) {
  nla_nest_cancel(skb, attr);
  goto err;
@@ -265,10 +286,12 @@ static int ncsi_pkg_info_all_nl(struct sk_buff *skb,
  genlmsg_end(skb, hdr);

  cb->args[0] = package_id + 1;
+ ncsi_dev_put(ndp);

  return skb->len;
 err:
  genlmsg_cancel(skb, hdr);
+ ncsi_dev_put(ndp);
  return rc;
 }

@@ -290,18 +313,20 @@ static int ncsi_set_interface_nl(struct sk_buff
*msg, struct genl_info *info)
  return -EINVAL;

  ndp = ndp_from_ifindex(get_net(sock_net(msg->sk)),
-       nla_get_u32(info->attrs[NCSI_ATTR_IFINDEX]));
+       nla_get_u32(info->attrs[NCSI_ATTR_IFINDEX]), info);
  if (!ndp)
  return -ENODEV;

  package_id = nla_get_u32(info->attrs[NCSI_ATTR_PACKAGE_ID]);
  package = NULL;

+ rcu_read_lock();
  NCSI_FOR_EACH_PACKAGE(ndp, np)
  if (np->id == package_id)
  package = np;
  if (!package) {
  /* The user has set a package that does not exist */
+ rcu_read_unlock();
  return -ERANGE;
  }

@@ -314,6 +339,7 @@ static int ncsi_set_interface_nl(struct sk_buff
*msg, struct genl_info *info)
  break;
  }
  if (!channel) {
+ rcu_read_unlock();
  netdev_info(ndp->ndev.dev,
     "NCSI: Channel %u does not exist!\n",
     channel_id);
@@ -337,6 +363,7 @@ static int ncsi_set_interface_nl(struct sk_buff
*msg, struct genl_info *info)
  package->preferred_channel = NULL;
  }
  spin_unlock_irqrestore(&package->lock, flags);
+ rcu_read_unlock();

  if (channel)
  netdev_info(ndp->ndev.dev,
@@ -366,7 +393,7 @@ static int ncsi_clear_interface_nl(struct sk_buff
*msg, struct genl_info *info)
  return -EINVAL;

  ndp = ndp_from_ifindex(get_net(sock_net(msg->sk)),
-       nla_get_u32(info->attrs[NCSI_ATTR_IFINDEX]));
+       nla_get_u32(info->attrs[NCSI_ATTR_IFINDEX]), info);
  if (!ndp)
  return -ENODEV;

@@ -376,6 +403,7 @@ static int ncsi_clear_interface_nl(struct sk_buff
*msg, struct genl_info *info)
  ndp->multi_package = false;
  spin_unlock_irqrestore(&ndp->lock, flags);

+ rcu_read_lock();
  NCSI_FOR_EACH_PACKAGE(ndp, np) {
  spin_lock_irqsave(&np->lock, flags);
  np->multi_channel = false;
@@ -383,6 +411,7 @@ static int ncsi_clear_interface_nl(struct sk_buff
*msg, struct genl_info *info)
  np->preferred_channel = NULL;
  spin_unlock_irqrestore(&np->lock, flags);
  }
+ rcu_read_unlock();
  netdev_info(ndp->ndev.dev, "NCSI: Cleared preferred package/channel\n");

  /* Update channel configuration */
@@ -428,7 +457,7 @@ static int ncsi_send_cmd_nl(struct sk_buff *msg,
struct genl_info *info)
  }

  ndp = ndp_from_ifindex(get_net(sock_net(msg->sk)),
-       nla_get_u32(info->attrs[NCSI_ATTR_IFINDEX]));
+       nla_get_u32(info->attrs[NCSI_ATTR_IFINDEX]), info);
  if (!ndp) {
  ret = -ENODEV;
  goto out;
@@ -609,7 +638,7 @@ static int ncsi_set_package_mask_nl(struct sk_buff *msg,
  return -EINVAL;

  ndp = ndp_from_ifindex(get_net(sock_net(msg->sk)),
-       nla_get_u32(info->attrs[NCSI_ATTR_IFINDEX]));
+       nla_get_u32(info->attrs[NCSI_ATTR_IFINDEX]), info);
  if (!ndp)
  return -ENODEV;

@@ -664,19 +693,22 @@ static int ncsi_set_channel_mask_nl(struct sk_buff *msg,
  return -EINVAL;

  ndp = ndp_from_ifindex(get_net(sock_net(msg->sk)),
-       nla_get_u32(info->attrs[NCSI_ATTR_IFINDEX]));
+       nla_get_u32(info->attrs[NCSI_ATTR_IFINDEX]), info);
  if (!ndp)
  return -ENODEV;

  package_id = nla_get_u32(info->attrs[NCSI_ATTR_PACKAGE_ID]);
  package = NULL;
+ rcu_read_lock();
  NCSI_FOR_EACH_PACKAGE(ndp, np)
  if (np->id == package_id) {
  package = np;
  break;
  }
- if (!package)
+ if (!package) {
+ rcu_read_unlock();
  return -ERANGE;
+ }

  spin_lock_irqsave(&package->lock, flags);

@@ -690,6 +722,7 @@ static int ncsi_set_channel_mask_nl(struct sk_buff *msg,
  }
  if (!channel) {
  spin_unlock_irqrestore(&package->lock, flags);
+ rcu_read_unlock();
  return -ERANGE;
  }
  netdev_dbg(ndp->ndev.dev,
@@ -716,6 +749,7 @@ static int ncsi_set_channel_mask_nl(struct sk_buff *msg,
  }

  spin_unlock_irqrestore(&package->lock, flags);
+ rcu_read_unlock();

  /* Update channel configuration */
  if (!(ndp->flags & NCSI_DEV_RESET))
@@ -770,6 +804,7 @@ static struct genl_family ncsi_genl_family
__ro_after_init = {
  .maxattr = NCSI_ATTR_MAX,
  .policy = ncsi_genl_policy,
  .module = THIS_MODULE,
+ .post_doit = ncsi_genl_post_doit,
  .small_ops = ncsi_ops,
  .n_small_ops = ARRAY_SIZE(ncsi_ops),
  .resv_start_op = NCSI_CMD_SET_CHANNEL_MASK + 1,

Thanks,
Yiming Qian

--0000000000006544db066241c149
Content-Type: application/octet-stream; name="qemu-baseline.log"
Content-Disposition: attachment; filename="qemu-baseline.log"
Content-Transfer-Encoding: base64
Content-ID: <f_mxh6ksj33>
X-Attachment-Id: f_mxh6ksj33

W2Jhc2VsaW5lXSB1cHN0cmVhbSBtYXN0ZXIgMDdhYTRiMDJiZWVlNGE0NTdmNGQ5NmIzYTI2ZDFh
NTFmYWEyNTM4ZgpbY29uZmlnXSBDT05GSUdfTkVUX05DU0k9eSBDT05GSUdfTkNTSV9SQ1VfUkFD
RV9URVNUPXkgQ09ORklHX0RFQlVHX0ZTPXkgQ09ORklHX0tBU0FOPXkgQ09ORklHX0tBU0FOX0dF
TkVSSUM9eTsgQ09ORklHX01PRFVMRVMgaXMgZGlzYWJsZWQuClsgICAgMC4wMDAwMDBdIExpbnV4
IHZlcnNpb24gNy40LjAtcmM2LTAwMDQwLWcwN2FhNGIwMmJlZWUtZGlydHkgKHJvb3RAcG93ZXIt
TkY1NDY4TTYpIChnY2MgKFVidW50dSAxMS40LjAtMXVidW50dTF+MjIuMDQuMykgMTEuNC4wLCBH
TlUgbGQgKEdOVSBCaW51dGlscyBmb3IgVWJ1bnR1KSAyLjM4KSAjMyBTTVAgUFJFRU1QVF9EWU5B
TUlDIFRodSBEZWMgMTAgMDQ6MDk6MDAgVVRDIDIwMjYKW2luaXRdIGJ1aWx0LWluIE5DU0kgUkNV
IGxpZmV0aW1lIHJhY2UgdW5kZXIgS0FTQU4KTkNTSSBSQ1UgbGlmZXRpbWUgcmFjZTogaWZpbmRl
eD00IGZhbWlseT0yNiB0aHJlYWRzPTI0IHNlY29uZHM9NDUKWyAgIDYyLjE5NTA5Ml0gPT09PT09
PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09
PT09ClsgICA2Mi4xOTY2OTJdIEJVRzogS0FTQU46IHNsYWItdXNlLWFmdGVyLWZyZWUgaW4gbmNz
aV9zZXRfaW50ZXJmYWNlX25sKzB4OWNlLzB4YWUwClsgICA2Mi4xOTk4NzddIFdyaXRlIG9mIHNp
emUgNCBhdCBhZGRyIGZmMTEwMDAwMGQ4N2ZhY2MgYnkgdGFzayBuY3NpX3JjdV9yYWNlLzExNApb
ICAgNjIuMjAwODMyXSAKWyAgIDYyLjIwNDQwMl0gQ1BVOiA3IFVJRDogMCBQSUQ6IDExNCBDb21t
OiBuY3NpX3JjdV9yYWNlIE5vdCB0YWludGVkIDcuNC4wLXJjNi0wMDA0MC1nMDdhYTRiMDJiZWVl
LWRpcnR5ICMzIFBSRUVNUFQobGF6eSkgClsgICA2Mi4yMDU3MjNdIEhhcmR3YXJlIG5hbWU6IFFF
TVUgU3RhbmRhcmQgUEMgKGk0NDBGWCArIFBJSVgsIDE5OTYpLCBCSU9TIDEuMTUuMC0xIDA0LzAx
LzIwMTQKWyAgIDYyLjIwNzMxOF0gQ2FsbCBUcmFjZToKWyAgIDYyLjIwNzkzNF0gIDxUQVNLPgpb
ICAgNjIuMjA4NjI0XSAgZHVtcF9zdGFja19sdmwrMHhhYi8weGUwClsgICA2Mi4yMTAwMjddICBw
cmludF9yZXBvcnQrMHhjYi8weDVlMApbICAgNjIuMjEwODIyXSAgPyBuY3NpX3NldF9pbnRlcmZh
Y2VfbmwrMHg5Y2UvMHhhZTAKWyAgIDYyLjIxMTc0NF0gIGthc2FuX3JlcG9ydCsweGI4LzB4ZjAK
WyAgIDYyLjIxMjU3OF0gID8gbmNzaV9zZXRfaW50ZXJmYWNlX25sKzB4OWNlLzB4YWUwClsgICA2
Mi4yMTM1OTJdICBuY3NpX3NldF9pbnRlcmZhY2VfbmwrMHg5Y2UvMHhhZTAKWyAgIDYyLjIxNDUx
NF0gIGdlbmxfZmFtaWx5X3Jjdl9tc2dfZG9pdCsweDFmZi8weDJmMApbICAgNjIuMjE1NDA2XSAg
PyBfX3BmeF9nZW5sX2ZhbWlseV9yY3ZfbXNnX2RvaXQrMHgxMC8weDEwClsgICA2Mi4yMTYzMTNd
ICA/IGJwZl9sc21fY2FwYWJsZSsweDkvMHgxMApbICAgNjIuMjE3MTA1XSAgPyBzZWN1cml0eV9j
YXBhYmxlKzB4MzYvMHhjMApbICAgNjIuMjE3ODc3XSAgZ2VubF9yY3ZfbXNnKzB4NTAzLzB4N2Qw
ClsgICA2Mi4yMTg2ODldICA/IF9fcGZ4X2dlbmxfcmN2X21zZysweDEwLzB4MTAKWyAgIDYyLjIx
OTU2OF0gID8gX19yZWZpbGxfb2JqZWN0c19ub2RlKzB4NjMwLzB4NmYwClsgICA2Mi4yMjAzNThd
ICA/IF9fcGZ4X25jc2lfc2V0X2ludGVyZmFjZV9ubCsweDEwLzB4MTAKWyAgIDYyLjIyMTM1MF0g
IG5ldGxpbmtfcmN2X3NrYisweDE0Yi8weDQxMApbICAgNjIuMjIyMDg1XSAgPyBfX3BmeF9nZW5s
X3Jjdl9tc2crMHgxMC8weDEwClsgICA2Mi4yMjI4ODZdICA/IF9fcGZ4X25ldGxpbmtfcmN2X3Nr
YisweDEwLzB4MTAKWyAgIDYyLjIyMzY5NV0gID8gX19wZnhfX19uZXRsaW5rX2xvb2t1cCsweDEw
LzB4MTAKWyAgIDYyLjIyNDQyNl0gID8gaXNfdm1hbGxvY19hZGRyKzB4ODYvMHhhMApbICAgNjIu
MjI1MjU1XSAgZ2VubF9yY3YrMHgyOC8weDQwClsgICA2Mi4yMjYwMjhdICBuZXRsaW5rX3VuaWNh
c3QrMHg3YmEvMHhhMzAKWyAgIDYyLjIyNjc4MF0gID8gX19wZnhfbmV0bGlua191bmljYXN0KzB4
MTAvMHgxMApbICAgNjIuMjI3NTkwXSAgPyBsYXBpY19uZXh0X2V2ZW50KzB4MTAvMHgyMApbICAg
NjIuMjI4NTc5XSAgbmV0bGlua19zZW5kbXNnKzB4OWNkLzB4MTBiMApbICAgNjIuMjI5Mzg1XSAg
PyBfX3BmeF9uZXRsaW5rX3NlbmRtc2crMHgxMC8weDEwClsgICA2Mi4yMzAzMTRdICA/IHNlbGlu
dXhfc29ja2V0X3NlbmRtc2crMHgxOGYvMHgyZTAKWyAgIDYyLjIzMTA4MV0gID8gX19wZnhfbmV0
bGlua19zZW5kbXNnKzB4MTAvMHgxMApbICAgNjIuMjMxODMwXSAgPyBfX19fc3lzX3NlbmRtc2cr
MHg5NDYvMHhhOTAKWyAgIDYyLjIzMjU0Ml0gIF9fX19zeXNfc2VuZG1zZysweDk0Ni8weGE5MApb
ICAgNjIuMjMzMjk5XSAgPyBfX3BmeF9fX19fc3lzX3NlbmRtc2crMHgxMC8weDEwClsgICA2Mi4y
MzQwMTZdICA/IF9fcGZ4X2NvcHlfbXNnaGRyX2Zyb21fdXNlcisweDEwLzB4MTAKWyAgIDYyLjIz
NDk5OV0gID8gcmVsZWFzZV9zb2NrKzB4MTYxLzB4MjEwClsgICA2Mi4yMzU5MDldICA/IG5ldGxp
bmtfaW5zZXJ0KzB4MTU0LzB4MTA5MApbICAgNjIuMjM2NjMyXSAgX19fc3lzX3NlbmRtc2crMHgx
OTUvMHgyNTAKWyAgIDYyLjIzNzU2M10gID8gX19wZnhfX19fc3lzX3NlbmRtc2crMHgxMC8weDEw
ClsgICA2Mi4yMzg0ODZdICA/IF9fcGZ4X19yYXdfc3Bpbl9sb2NrX2lycXNhdmUrMHgxMC8weDEw
ClsgICA2Mi4yMzk0NDJdICA/IF9fd2FrZV91cCsweDNmLzB4NjAKWyAgIDYyLjI0MDE3Ml0gID8g
bmV0bGlua19iaW5kKzB4M2ZmLzB4YTQwClsgICA2Mi4yNDEwMjZdICA/IF9fcGZ4X25ldGxpbmtf
YmluZCsweDEwLzB4MTAKWyAgIDYyLjI0MTc3OF0gID8gZmRnZXQrMHgxOTMvMHg0MzAKWyAgIDYy
LjI0MjU0OF0gIF9fc3lzX3NlbmRtc2crMHgxNGQvMHgyMDAKWyAgIDYyLjI0MzQ1Ml0gID8gc3Ry
ZWFtX29wZW4rMHhkLzB4NjAKWyAgIDYyLjI0NDExMF0gID8gX19wZnhfX19zeXNfc2VuZG1zZysw
eDEwLzB4MTAKWyAgIDYyLjI0NTA2Nl0gID8gcnNlcV9yZWdpc3Rlci5jb25zdHByb3AuMCsweDIy
My8weDMxMApbICAgNjIuMjQ2MDc1XSAgZG9fc3lzY2FsbF82NCsweGVlLzB4NTAwClsgICA2Mi4y
NDY5NThdICBlbnRyeV9TWVNDQUxMXzY0X2FmdGVyX2h3ZnJhbWUrMHg3Ny8weDdmClsgICA2Mi4y
NDc5MzZdIFJJUDogMDAzMzoweDQ0ZTg4ZApbICAgNjIuMjQ5NjkxXSBDb2RlOiAyOCA4OSA1NCAy
NCAxYyA0OCA4OSA3NCAyNCAxMCA4OSA3YyAyNCAwOCBlOCAzYSA5ZSAwMiAwMCA4YiA1NCAyNCAx
YyA0OCA4YiA3NCAyNCAxMCA0MSA4OSBjMCA4YiA3YyAyNCAwOCBiOCAyZSAwMCAwMCAwMCAwZiAw
NSA8NDg+IDNkIDAwIGYwIGZmIGZmIDc3IDMzIDQ0IDg5IGM3IDQ4IDg5IDQ0IDI0IDA4IGU4IDdl
IDllIDAyIDAwIDQ4ClsgICA2Mi4yNTA3NTJdIFJTUDogMDAyYjowMDAwN2ZkMThiYjc3MGMwIEVG
TEFHUzogMDAwMDAyOTMgT1JJR19SQVg6IDAwMDAwMDAwMDAwMDAwMmUKWyAgIDYyLjI1MTcxM10g
UkFYOiBmZmZmZmZmZmZmZmZmZmRhIFJCWDogMDAwMDAwMDAwMDAwMDAwMyBSQ1g6IDAwMDAwMDAw
MDA0NGU4OGQKWyAgIDYyLjI1MjQxOF0gUkRYOiAwMDAwMDAwMDAwMDAwMDQwIFJTSTogMDAwMDdm
ZDE4YmI3NzE2MCBSREk6IDAwMDAwMDAwMDAwMDAwMDQKWyAgIDYyLjI1MzAxN10gUkJQOiAwMDAw
MDAwMDAwMDAwMDA0IFIwODogMDAwMDAwMDAwMDAwMDAwMCBSMDk6IDAwMDA3ZmQxOGMzNzkwMDAK
WyAgIDYyLjI1MzYwNV0gUjEwOiAwMDAwMDAwMDAwMDAwMDAxIFIxMTogMDAwMDAwMDAwMDAwMDI5
MyBSMTI6IGZmZmZmZmZmMDAwODAwMDgKWyAgIDYyLjI1NDE5Ml0gUjEzOiAwMDAwN2ZkMThiYjc3
MTEwIFIxNDogMDAwMDdmZDE4YmI3NzE2MCBSMTU6IDAwMDA3ZmZlYjk1YTVmZTgKWyAgIDYyLjI1
NDk0N10gIDwvVEFTSz4KWyAgIDYyLjI1NTU4M10gClsgICA2Mi4yNTU4OTJdIEFsbG9jYXRlZCBi
eSB0YXNrIDExMjoKWyAgIDYyLjI2MjM2Ml0gClsgICA2Mi4yNjI1ODddIEZyZWVkIGJ5IHRhc2sg
MTEyOgpbICAgNjIuMjY4NTE3XSAKWyAgIDYyLjI2ODg4M10gVGhlIGJ1Z2d5IGFkZHJlc3MgYmVs
b25ncyB0byB0aGUgb2JqZWN0IGF0IGZmMTEwMDAwMGQ4N2ZhODAKWyAgIDYyLjI2ODg4M10gIHdo
aWNoIGJlbG9uZ3MgdG8gdGhlIGNhY2hlIGttYWxsb2MtOTYgb2Ygc2l6ZSA5NgpbICAgNjIuMjY5
NTM2XSBUaGUgYnVnZ3kgYWRkcmVzcyBpcyBsb2NhdGVkIDc2IGJ5dGVzIGluc2lkZSBvZgpbICAg
NjIuMjY5NTM2XSAgZnJlZWQgOTYtYnl0ZSByZWdpb24gW2ZmMTEwMDAwMGQ4N2ZhODAsIGZmMTEw
MDAwMGQ4N2ZhZTApClsgICA2Mi4yNzAxMzBdIApbICAgNjIuMjcwNDA1XSBUaGUgYnVnZ3kgYWRk
cmVzcyBiZWxvbmdzIHRvIHRoZSBwaHlzaWNhbCBwYWdlOgpbICAgNjIuMjgwODc4XSAKWyAgIDYy
LjI4MTAxNl0gTWVtb3J5IHN0YXRlIGFyb3VuZCB0aGUgYnVnZ3kgYWRkcmVzczoKWyAgIDYyLjI4
MjY2OV0gIGZmMTEwMDAwMGQ4N2Y5ODA6IDAwIDAwIDAwIDAwIDAwIDAwIDAwIDAwIDAwIDAwIDAw
IDAwIGZjIGZjIGZjIGZjClsgICA2Mi4yODMxODBdICBmZjExMDAwMDBkODdmYTAwOiAwMCAwMCAw
MCAwMCAwMCAwMCAwMCAwMCAwMCAwMCAwMCBmYyBmYyBmYyBmYyBmYwpbICAgNjIuMjgzNjAyXSA+
ZmYxMTAwMDAwZDg3ZmE4MDogZmEgZmIgZmIgZmIgZmIgZmIgZmIgZmIgZmIgZmIgZmIgZmIgZmMg
ZmMgZmMgZmMKWyAgIDYyLjI4Mzk2NV0gICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgIF4KWyAgIDYyLjI4NDUzN10gIGZmMTEwMDAwMGQ4N2ZiMDA6IGZhIGZiIGZi
IGZiIGZiIGZiIGZiIGZiIGZiIGZiIGZiIGZiIGZjIGZjIGZjIGZjClsgICA2Mi4yODQ5MTldICBm
ZjExMDAwMDBkODdmYjgwOiBmYSBmYiBmYiBmYiBmYiBmYiBmYiBmYiBmYiBmYiBmYiBmYiBmYyBm
YyBmYyBmYwpbICAgNjIuMjg1MzY3XSA9PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09
PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT0KWyAgIDY2LjY3MTU5OV0gQlVHOiB1bmFi
bGUgdG8gaGFuZGxlIHBhZ2UgZmF1bHQgZm9yIGFkZHJlc3M6IGZmZmZmZmZmZmZmZmZmYzgKWyAg
IDY2LjY3MzcwOV0gI1BGOiBzdXBlcnZpc29yIHJlYWQgYWNjZXNzIGluIGtlcm5lbCBtb2RlClsg
ICA2Ni42NzQ5NTddICNQRjogZXJyb3JfY29kZSgweDAwMDApIC0gbm90LXByZXNlbnQgcGFnZQpb
ICAgNjYuNjc2NDMzXSBQR0QgNjg3ODA2NyBQNEQgNjg3OTA2NyBQVUQgNjg3YjA2NyBQTUQgMCAK
WyAgIDY2LjY3OTA0NF0gT29wczogT29wczogMDAwMCBbIzFdIFNNUCBLQVNBTiBOT1BUSQo=
--0000000000006544db066241c149
Content-Type: application/octet-stream; name="ncsi-rcu-lifetime-fix.patch"
Content-Disposition: attachment; filename="ncsi-rcu-lifetime-fix.patch"
Content-Transfer-Encoding: base64
Content-ID: <f_mxh6ksih2>
X-Attachment-Id: f_mxh6ksih2

ZGlmZiAtLWdpdCBhL25ldC9uY3NpL2ludGVybmFsLmggYi9uZXQvbmNzaS9pbnRlcm5hbC5oCmlu
ZGV4IDJjOWQxZjIyYzE2YS4uZDcwNDdiOWM2MWNhIDEwMDY0NAotLS0gYS9uZXQvbmNzaS9pbnRl
cm5hbC5oCisrKyBiL25ldC9uY3NpL2ludGVybmFsLmgKQEAgLTYsNiArNiw5IEBACiAjaWZuZGVm
IF9fTkNTSV9JTlRFUk5BTF9IX18KICNkZWZpbmUgX19OQ1NJX0lOVEVSTkFMX0hfXwogCisjaW5j
bHVkZSA8bGludXgvY29tcGxldGlvbi5oPgorI2luY2x1ZGUgPGxpbnV4L3JlZmNvdW50Lmg+CisK
IGVudW0gewogCU5DU0lfQ0FQX0JBU0UJCT0gMCwKIAlOQ1NJX0NBUF9HRU5FUklDCT0gMCwKQEAg
LTIzOSw2ICsyNDIsNyBAQCBzdHJ1Y3QgbmNzaV9jaGFubmVsIHsKIAl9IG1vbml0b3I7CiAJc3Ry
dWN0IGxpc3RfaGVhZCAgICAgICAgICAgIG5vZGU7CiAJc3RydWN0IGxpc3RfaGVhZCAgICAgICAg
ICAgIGxpbms7CisJc3RydWN0IHJjdV9oZWFkICAgICAgICAgICAgICByY3VfaGVhZDsKIH07CiAK
IHN0cnVjdCBuY3NpX3BhY2thZ2UgewpAQCAtMjUzLDYgKzI1Nyw3IEBAIHN0cnVjdCBuY3NpX3Bh
Y2thZ2UgewogCWJvb2wgICAgICAgICAgICAgICAgIG11bHRpX2NoYW5uZWw7IC8qIEVuYWJsZSBt
dWx0aXBsZSBjaGFubmVscyAgKi8KIAl1MzIgICAgICAgICAgICAgICAgICBjaGFubmVsX3doaXRl
bGlzdDsgLyogQ2hhbm5lbHMgdG8gY29uZmlndXJlICovCiAJc3RydWN0IG5jc2lfY2hhbm5lbCAg
KnByZWZlcnJlZF9jaGFubmVsOyAvKiBQcmltYXJ5IGNoYW5uZWwgICAgICAqLworCXN0cnVjdCBy
Y3VfaGVhZCAgICAgIHJjdV9oZWFkOwogfTsKIAogc3RydWN0IG5jc2lfcmVxdWVzdCB7CkBAIC0z
MTcsNiArMzIyLDggQEAgc3RydWN0IHZsYW5fdmlkIHsKIAogc3RydWN0IG5jc2lfZGV2X3ByaXYg
ewogCXN0cnVjdCBuY3NpX2RldiAgICAgbmRldjsgICAgICAgICAgICAvKiBBc3NvY2lhdGVkIE5D
U0kgZGV2aWNlICAgICAqLworCXJlZmNvdW50X3QgICAgICAgICAgcmVmY250OyAgICAgICAgICAv
KiBSZWZlcmVuY2VzIGhlbGQgYnkgbG9va3VwcyAqLworCXN0cnVjdCBjb21wbGV0aW9uICAgcmVm
Y250X3plcm87CiAJdW5zaWduZWQgaW50ICAgICAgICBmbGFnczsgICAgICAgICAgIC8qIE5DU0kg
ZGV2aWNlIGZsYWdzICAgICAgICAgICovCiAjZGVmaW5lIE5DU0lfREVWX1BST0JFRAkJMSAgICAg
ICAgICAgIC8qIEZpbmFsaXplZCBOQ1NJIHRvcG9sb2d5ICAgICovCiAjZGVmaW5lIE5DU0lfREVW
X0hXQQkJMiAgICAgICAgICAgIC8qIEVuYWJsZWQgSFcgYXJiaXRyYXRpb24gICAgICovCkBAIC0z
OTksNiArNDA2LDggQEAgc3RydWN0IG5jc2lfcmVxdWVzdCAqbmNzaV9hbGxvY19yZXF1ZXN0KHN0
cnVjdCBuY3NpX2Rldl9wcml2ICpuZHAsCiAJCQkJCXVuc2lnbmVkIGludCByZXFfZmxhZ3MpOwog
dm9pZCBuY3NpX2ZyZWVfcmVxdWVzdChzdHJ1Y3QgbmNzaV9yZXF1ZXN0ICpucik7CiBzdHJ1Y3Qg
bmNzaV9kZXYgKm5jc2lfZmluZF9kZXYoc3RydWN0IG5ldF9kZXZpY2UgKmRldik7CitzdHJ1Y3Qg
bmNzaV9kZXZfcHJpdiAqbmNzaV9maW5kX2Rldl9nZXQoc3RydWN0IG5ldF9kZXZpY2UgKmRldik7
Cit2b2lkIG5jc2lfZGV2X3B1dChzdHJ1Y3QgbmNzaV9kZXZfcHJpdiAqbmRwKTsKIGludCBuY3Np
X3Byb2Nlc3NfbmV4dF9jaGFubmVsKHN0cnVjdCBuY3NpX2Rldl9wcml2ICpuZHApOwogYm9vbCBu
Y3NpX2NoYW5uZWxfaGFzX2xpbmsoc3RydWN0IG5jc2lfY2hhbm5lbCAqY2hhbm5lbCk7CiBib29s
IG5jc2lfY2hhbm5lbF9pc19sYXN0KHN0cnVjdCBuY3NpX2Rldl9wcml2ICpuZHAsCmRpZmYgLS1n
aXQgYS9uZXQvbmNzaS9uY3NpLW1hbmFnZS5jIGIvbmV0L25jc2kvbmNzaS1tYW5hZ2UuYwppbmRl
eCBjNWNmMmNhMDM4NWMuLmIyMzYxYzllZTQ2YSAxMDA2NDQKLS0tIGEvbmV0L25jc2kvbmNzaS1t
YW5hZ2UuYworKysgYi9uZXQvbmNzaS9uY3NpLW1hbmFnZS5jCkBAIC0yNDIsNiArMjQyLDE1IEBA
IHN0cnVjdCBuY3NpX2NoYW5uZWwgKm5jc2lfYWRkX2NoYW5uZWwoc3RydWN0IG5jc2lfcGFja2Fn
ZSAqbnAsIHVuc2lnbmVkIGNoYXIgaWQpCiAJcmV0dXJuIG5jOwogfQogCitzdGF0aWMgdm9pZCBu
Y3NpX2ZyZWVfY2hhbm5lbF9yY3Uoc3RydWN0IHJjdV9oZWFkICpyY3UpCit7CisJc3RydWN0IG5j
c2lfY2hhbm5lbCAqbmMgPSBjb250YWluZXJfb2YocmN1LCBzdHJ1Y3QgbmNzaV9jaGFubmVsLCBy
Y3VfaGVhZCk7CisKKwlrZnJlZShuYy0+bWFjX2ZpbHRlci5hZGRycyk7CisJa2ZyZWUobmMtPnZs
YW5fZmlsdGVyLnZpZHMpOworCWtmcmVlKG5jKTsKK30KKwogc3RhdGljIHZvaWQgbmNzaV9yZW1v
dmVfY2hhbm5lbChzdHJ1Y3QgbmNzaV9jaGFubmVsICpuYykKIHsKIAlzdHJ1Y3QgbmNzaV9wYWNr
YWdlICpucCA9IG5jLT5wYWNrYWdlOwpAQCAtMjQ5LDEwICsyNTgsNiBAQCBzdGF0aWMgdm9pZCBu
Y3NpX3JlbW92ZV9jaGFubmVsKHN0cnVjdCBuY3NpX2NoYW5uZWwgKm5jKQogCiAJc3Bpbl9sb2Nr
X2lycXNhdmUoJm5jLT5sb2NrLCBmbGFncyk7CiAKLQkvKiBSZWxlYXNlIGZpbHRlcnMgKi8KLQlr
ZnJlZShuYy0+bWFjX2ZpbHRlci5hZGRycyk7Ci0Ja2ZyZWUobmMtPnZsYW5fZmlsdGVyLnZpZHMp
OwotCiAJbmMtPnN0YXRlID0gTkNTSV9DSEFOTkVMX0lOQUNUSVZFOwogCXNwaW5fdW5sb2NrX2ly
cXJlc3RvcmUoJm5jLT5sb2NrLCBmbGFncyk7CiAJbmNzaV9zdG9wX2NoYW5uZWxfbW9uaXRvcihu
Yyk7CkBAIC0yNjMsNyArMjY4LDcgQEAgc3RhdGljIHZvaWQgbmNzaV9yZW1vdmVfY2hhbm5lbChz
dHJ1Y3QgbmNzaV9jaGFubmVsICpuYykKIAlucC0+Y2hhbm5lbF9udW0tLTsKIAlzcGluX3VubG9j
a19pcnFyZXN0b3JlKCZucC0+bG9jaywgZmxhZ3MpOwogCi0Ja2ZyZWUobmMpOworCWNhbGxfcmN1
KCZuYy0+cmN1X2hlYWQsIG5jc2lfZnJlZV9jaGFubmVsX3JjdSk7CiB9CiAKIHN0cnVjdCBuY3Np
X3BhY2thZ2UgKm5jc2lfZmluZF9wYWNrYWdlKHN0cnVjdCBuY3NpX2Rldl9wcml2ICpuZHAsCkBA
IC0zMjYsNyArMzMxLDcgQEAgdm9pZCBuY3NpX3JlbW92ZV9wYWNrYWdlKHN0cnVjdCBuY3NpX3Bh
Y2thZ2UgKm5wKQogCW5kcC0+cGFja2FnZV9udW0tLTsKIAlzcGluX3VubG9ja19pcnFyZXN0b3Jl
KCZuZHAtPmxvY2ssIGZsYWdzKTsKIAotCWtmcmVlKG5wKTsKKwlrZnJlZV9yY3UobnAsIHJjdV9o
ZWFkKTsKIH0KIAogdm9pZCBuY3NpX2ZpbmRfcGFja2FnZV9hbmRfY2hhbm5lbChzdHJ1Y3QgbmNz
aV9kZXZfcHJpdiAqbmRwLApAQCAtNDE5LDE1ICs0MjQsNDQgQEAgdm9pZCBuY3NpX2ZyZWVfcmVx
dWVzdChzdHJ1Y3QgbmNzaV9yZXF1ZXN0ICpucikKIHN0cnVjdCBuY3NpX2RldiAqbmNzaV9maW5k
X2RldihzdHJ1Y3QgbmV0X2RldmljZSAqZGV2KQogewogCXN0cnVjdCBuY3NpX2Rldl9wcml2ICpu
ZHA7CisJc3RydWN0IG5jc2lfZGV2ICpuZCA9IE5VTEw7CiAKKwkvKiBUaGUgY2FsbGVyIG11c3Qg
cHJldmVudCB0aGUgbWF0Y2hpbmcgZGV2aWNlIGZyb20gYmVpbmcgdW5yZWdpc3RlcmVkLiAqLwor
CXJjdV9yZWFkX2xvY2soKTsKIAlOQ1NJX0ZPUl9FQUNIX0RFVihuZHApIHsKLQkJaWYgKG5kcC0+
bmRldi5kZXYgPT0gZGV2KQotCQkJcmV0dXJuICZuZHAtPm5kZXY7CisJCWlmIChuZHAtPm5kZXYu
ZGV2ID09IGRldikgeworCQkJbmQgPSAmbmRwLT5uZGV2OworCQkJYnJlYWs7CisJCX0KIAl9CisJ
cmN1X3JlYWRfdW5sb2NrKCk7CisKKwlyZXR1cm4gbmQ7Cit9CisKK3N0cnVjdCBuY3NpX2Rldl9w
cml2ICpuY3NpX2ZpbmRfZGV2X2dldChzdHJ1Y3QgbmV0X2RldmljZSAqZGV2KQoreworCXN0cnVj
dCBuY3NpX2Rldl9wcml2ICpuZHA7CisKKwlyY3VfcmVhZF9sb2NrKCk7CisJTkNTSV9GT1JfRUFD
SF9ERVYobmRwKSB7CisJCWlmIChuZHAtPm5kZXYuZGV2ID09IGRldiAmJgorCQkgICAgcmVmY291
bnRfaW5jX25vdF96ZXJvKCZuZHAtPnJlZmNudCkpIHsKKwkJCXJjdV9yZWFkX3VubG9jaygpOwor
CQkJcmV0dXJuIG5kcDsKKwkJfQorCX0KKwlyY3VfcmVhZF91bmxvY2soKTsKIAogCXJldHVybiBO
VUxMOwogfQogCit2b2lkIG5jc2lfZGV2X3B1dChzdHJ1Y3QgbmNzaV9kZXZfcHJpdiAqbmRwKQor
eworCWlmIChyZWZjb3VudF9kZWNfYW5kX3Rlc3QoJm5kcC0+cmVmY250KSkKKwkJY29tcGxldGUo
Jm5kcC0+cmVmY250X3plcm8pOworfQorCiBzdGF0aWMgdm9pZCBuY3NpX3JlcXVlc3RfdGltZW91
dChzdHJ1Y3QgdGltZXJfbGlzdCAqdCkKIHsKIAlzdHJ1Y3QgbmNzaV9yZXF1ZXN0ICpuciA9IHRp
bWVyX2NvbnRhaW5lcl9vZihuciwgdCwgdGltZXIpOwpAQCAtMTY2NywyNiArMTcwMSwyNSBAQCBp
bnQgbmNzaV92bGFuX3J4X2FkZF92aWQoc3RydWN0IG5ldF9kZXZpY2UgKmRldiwgX19iZTE2IHBy
b3RvLCB1MTYgdmlkKQogCXN0cnVjdCBuY3NpX2Rldl9wcml2ICpuZHA7CiAJdW5zaWduZWQgaW50
IG5fdmlkcyA9IDA7CiAJc3RydWN0IHZsYW5fdmlkICp2bGFuOwotCXN0cnVjdCBuY3NpX2RldiAq
bmQ7CiAJYm9vbCBmb3VuZCA9IGZhbHNlOworCWludCByZXQ7CiAKIAlpZiAodmlkID09IDApCiAJ
CXJldHVybiAwOwogCi0JbmQgPSBuY3NpX2ZpbmRfZGV2KGRldik7Ci0JaWYgKCFuZCkgeworCW5k
cCA9IG5jc2lfZmluZF9kZXZfZ2V0KGRldik7CisJaWYgKCFuZHApIHsKIAkJbmV0ZGV2X3dhcm4o
ZGV2LCAiTkNTSTogTm8gbmV0X2RldmljZT9cbiIpOwogCQlyZXR1cm4gMDsKIAl9CiAKLQluZHAg
PSBUT19OQ1NJX0RFVl9QUklWKG5kKTsKLQogCS8qIEFkZCB0aGUgVkxBTiBpZCB0byBvdXIgaW50
ZXJuYWwgbGlzdCAqLwogCWxpc3RfZm9yX2VhY2hfZW50cnlfcmN1KHZsYW4sICZuZHAtPnZsYW5f
dmlkcywgbGlzdCkgewogCQluX3ZpZHMrKzsKIAkJaWYgKHZsYW4tPnZpZCA9PSB2aWQpIHsKIAkJ
CW5ldGRldl9kYmcoZGV2LCAiTkNTSTogdmlkICV1IGFscmVhZHkgcmVnaXN0ZXJlZFxuIiwKIAkJ
CQkgICB2aWQpOworCQkJbmNzaV9kZXZfcHV0KG5kcCk7CiAJCQlyZXR1cm4gMDsKIAkJfQogCX0K
QEAgLTE2OTQsMTIgKzE3MjcsMTUgQEAgaW50IG5jc2lfdmxhbl9yeF9hZGRfdmlkKHN0cnVjdCBu
ZXRfZGV2aWNlICpkZXYsIF9fYmUxNiBwcm90bywgdTE2IHZpZCkKIAkJbmV0ZGV2X3dhcm4oZGV2
LAogCQkJICAgICJ0cmllZCB0byBhZGQgdmxhbiBpZCAldSBidXQgTkNTSSBtYXggYWxyZWFkeSBy
ZWdpc3RlcmVkICgldSlcbiIsCiAJCQkgICAgdmlkLCBOQ1NJX01BWF9WTEFOX1ZJRFMpOworCQlu
Y3NpX2Rldl9wdXQobmRwKTsKIAkJcmV0dXJuIC1FTk9TUEM7CiAJfQogCiAJdmxhbiA9IGt6YWxs
b2Nfb2JqKCp2bGFuKTsKLQlpZiAoIXZsYW4pCisJaWYgKCF2bGFuKSB7CisJCW5jc2lfZGV2X3B1
dChuZHApOwogCQlyZXR1cm4gLUVOT01FTTsKKwl9CiAKIAl2bGFuLT5wcm90byA9IHByb3RvOwog
CXZsYW4tPnZpZCA9IHZpZDsKQEAgLTE3MDgsOCArMTc0NCwxMCBAQCBpbnQgbmNzaV92bGFuX3J4
X2FkZF92aWQoc3RydWN0IG5ldF9kZXZpY2UgKmRldiwgX19iZTE2IHByb3RvLCB1MTYgdmlkKQog
CW5ldGRldl9kYmcoZGV2LCAiTkNTSTogQWRkZWQgbmV3IHZpZCAldVxuIiwgdmlkKTsKIAogCWZv
dW5kID0gbmNzaV9raWNrX2NoYW5uZWxzKG5kcCkgIT0gMDsKKwlyZXQgPSBmb3VuZCA/IG5jc2lf
cHJvY2Vzc19uZXh0X2NoYW5uZWwobmRwKSA6IDA7CisJbmNzaV9kZXZfcHV0KG5kcCk7CiAKLQly
ZXR1cm4gZm91bmQgPyBuY3NpX3Byb2Nlc3NfbmV4dF9jaGFubmVsKG5kcCkgOiAwOworCXJldHVy
biByZXQ7CiB9CiBFWFBPUlRfU1lNQk9MX0dQTChuY3NpX3ZsYW5fcnhfYWRkX3ZpZCk7CiAKQEAg
LTE3MTcsMjAgKzE3NTUsMTggQEAgaW50IG5jc2lfdmxhbl9yeF9raWxsX3ZpZChzdHJ1Y3QgbmV0
X2RldmljZSAqZGV2LCBfX2JlMTYgcHJvdG8sIHUxNiB2aWQpCiB7CiAJc3RydWN0IHZsYW5fdmlk
ICp2bGFuLCAqdG1wOwogCXN0cnVjdCBuY3NpX2Rldl9wcml2ICpuZHA7Ci0Jc3RydWN0IG5jc2lf
ZGV2ICpuZDsKIAlib29sIGZvdW5kID0gZmFsc2U7CisJaW50IHJldDsKIAogCWlmICh2aWQgPT0g
MCkKIAkJcmV0dXJuIDA7CiAKLQluZCA9IG5jc2lfZmluZF9kZXYoZGV2KTsKLQlpZiAoIW5kKSB7
CisJbmRwID0gbmNzaV9maW5kX2Rldl9nZXQoZGV2KTsKKwlpZiAoIW5kcCkgewogCQluZXRkZXZf
d2FybihkZXYsICJOQ1NJOiBubyBuZXRfZGV2aWNlP1xuIik7CiAJCXJldHVybiAwOwogCX0KIAot
CW5kcCA9IFRPX05DU0lfREVWX1BSSVYobmQpOwotCiAJLyogUmVtb3ZlIHRoZSBWTEFOIGlkIGZy
b20gb3VyIGludGVybmFsIGxpc3QgKi8KIAlsaXN0X2Zvcl9lYWNoX2VudHJ5X3NhZmUodmxhbiwg
dG1wLCAmbmRwLT52bGFuX3ZpZHMsIGxpc3QpCiAJCWlmICh2bGFuLT52aWQgPT0gdmlkKSB7CkBA
IC0xNzQyLDEyICsxNzc4LDE1IEBAIGludCBuY3NpX3ZsYW5fcnhfa2lsbF92aWQoc3RydWN0IG5l
dF9kZXZpY2UgKmRldiwgX19iZTE2IHByb3RvLCB1MTYgdmlkKQogCiAJaWYgKCFmb3VuZCkgewog
CQluZXRkZXZfZXJyKGRldiwgIk5DU0k6IHZpZCAldSB3YXNuJ3QgcmVnaXN0ZXJlZCFcbiIsIHZp
ZCk7CisJCW5jc2lfZGV2X3B1dChuZHApOwogCQlyZXR1cm4gLUVJTlZBTDsKIAl9CiAKIAlmb3Vu
ZCA9IG5jc2lfa2lja19jaGFubmVscyhuZHApICE9IDA7CisJcmV0ID0gZm91bmQgPyBuY3NpX3By
b2Nlc3NfbmV4dF9jaGFubmVsKG5kcCkgOiAwOworCW5jc2lfZGV2X3B1dChuZHApOwogCi0JcmV0
dXJuIGZvdW5kID8gbmNzaV9wcm9jZXNzX25leHRfY2hhbm5lbChuZHApIDogMDsKKwlyZXR1cm4g
cmV0OwogfQogRVhQT1JUX1NZTUJPTF9HUEwobmNzaV92bGFuX3J4X2tpbGxfdmlkKTsKIApAQCAt
MTc3NSw2ICsxODE0LDggQEAgc3RydWN0IG5jc2lfZGV2ICpuY3NpX3JlZ2lzdGVyX2RldihzdHJ1
Y3QgbmV0X2RldmljZSAqZGV2LAogCW5kLT5zdGF0ZSA9IG5jc2lfZGV2X3N0YXRlX3JlZ2lzdGVy
ZWQ7CiAJbmQtPmRldiA9IGRldjsKIAluZC0+aGFuZGxlciA9IGhhbmRsZXI7CisJcmVmY291bnRf
c2V0KCZuZHAtPnJlZmNudCwgMSk7CisJaW5pdF9jb21wbGV0aW9uKCZuZHAtPnJlZmNudF96ZXJv
KTsKIAluZHAtPnBlbmRpbmdfcmVxX251bSA9IDA7CiAJSU5JVF9MSVNUX0hFQUQoJm5kcC0+Y2hh
bm5lbF9xdWV1ZSk7CiAJSU5JVF9MSVNUX0hFQUQoJm5kcC0+dmxhbl92aWRzKTsKQEAgLTE5NjAs
MTUgKzIwMDEsMTggQEAgdm9pZCBuY3NpX3VucmVnaXN0ZXJfZGV2KHN0cnVjdCBuY3NpX2RldiAq
bmQpCiAKIAlkZXZfcmVtb3ZlX3BhY2soJm5kcC0+cHR5cGUpOwogCi0JbGlzdF9mb3JfZWFjaF9l
bnRyeV9zYWZlKG5wLCB0bXAsICZuZHAtPnBhY2thZ2VzLCBub2RlKQotCQluY3NpX3JlbW92ZV9w
YWNrYWdlKG5wKTsKLQogCXNwaW5fbG9ja19pcnFzYXZlKCZuY3NpX2Rldl9sb2NrLCBmbGFncyk7
CiAJbGlzdF9kZWxfcmN1KCZuZHAtPm5vZGUpOwogCXNwaW5fdW5sb2NrX2lycXJlc3RvcmUoJm5j
c2lfZGV2X2xvY2ssIGZsYWdzKTsKIAorCXN5bmNocm9uaXplX3JjdSgpOworCW5jc2lfZGV2X3B1
dChuZHApOworCXdhaXRfZm9yX2NvbXBsZXRpb24oJm5kcC0+cmVmY250X3plcm8pOwogCWRpc2Fi
bGVfd29ya19zeW5jKCZuZHAtPndvcmspOwogCisJbGlzdF9mb3JfZWFjaF9lbnRyeV9zYWZlKG5w
LCB0bXAsICZuZHAtPnBhY2thZ2VzLCBub2RlKQorCQluY3NpX3JlbW92ZV9wYWNrYWdlKG5wKTsK
KwogCWtmcmVlKG5kcCk7CiB9CiBFWFBPUlRfU1lNQk9MX0dQTChuY3NpX3VucmVnaXN0ZXJfZGV2
KTsKZGlmZiAtLWdpdCBhL25ldC9uY3NpL25jc2ktbmV0bGluay5jIGIvbmV0L25jc2kvbmNzaS1u
ZXRsaW5rLmMKaW5kZXggOGNjNTM4MzU4ZjZhLi5mM2M2YTY1MjUxYmUgMTAwNjQ0Ci0tLSBhL25l
dC9uY3NpL25jc2ktbmV0bGluay5jCisrKyBiL25ldC9uY3NpL25jc2ktbmV0bGluay5jCkBAIC0z
MSwxMSArMzEsMTEgQEAgc3RhdGljIGNvbnN0IHN0cnVjdCBubGFfcG9saWN5IG5jc2lfZ2VubF9w
b2xpY3lbTkNTSV9BVFRSX01BWCArIDFdID0gewogCVtOQ1NJX0FUVFJfQ0hBTk5FTF9NQVNLXSA9
CXsgLnR5cGUgPSBOTEFfVTMyIH0sCiB9OwogCi1zdGF0aWMgc3RydWN0IG5jc2lfZGV2X3ByaXYg
Km5kcF9mcm9tX2lmaW5kZXgoc3RydWN0IG5ldCAqbmV0LCB1MzIgaWZpbmRleCkKK3N0YXRpYyBz
dHJ1Y3QgbmNzaV9kZXZfcHJpdiAqbmRwX2Zyb21faWZpbmRleChzdHJ1Y3QgbmV0ICpuZXQsIHUz
MiBpZmluZGV4LAorCQkJCQkgICAgICBzdHJ1Y3QgZ2VubF9pbmZvICppbmZvKQogewogCXN0cnVj
dCBuY3NpX2Rldl9wcml2ICpuZHA7CiAJc3RydWN0IG5ldF9kZXZpY2UgKmRldjsKLQlzdHJ1Y3Qg
bmNzaV9kZXYgKm5kOwogCXN0cnVjdCBuY3NpX2RldjsKIAogCWlmICghbmV0KQpAQCAtNDcsMTMg
KzQ3LDI1IEBAIHN0YXRpYyBzdHJ1Y3QgbmNzaV9kZXZfcHJpdiAqbmRwX2Zyb21faWZpbmRleChz
dHJ1Y3QgbmV0ICpuZXQsIHUzMiBpZmluZGV4KQogCQlyZXR1cm4gTlVMTDsKIAl9CiAKLQluZCA9
IG5jc2lfZmluZF9kZXYoZGV2KTsKLQluZHAgPSBuZCA/IFRPX05DU0lfREVWX1BSSVYobmQpIDog
TlVMTDsKKwluZHAgPSBuY3NpX2ZpbmRfZGV2X2dldChkZXYpOwogCiAJZGV2X3B1dChkZXYpOwor
CWlmIChpbmZvICYmIG5kcCkKKwkJbWVtY3B5KGluZm8tPmN0eCwgJm5kcCwgc2l6ZW9mKG5kcCkp
OworCiAJcmV0dXJuIG5kcDsKIH0KIAorc3RhdGljIHZvaWQgbmNzaV9nZW5sX3Bvc3RfZG9pdChj
b25zdCBzdHJ1Y3QgZ2VubF9zcGxpdF9vcHMgKm9wcywKKwkJCQlzdHJ1Y3Qgc2tfYnVmZiAqc2ti
LCBzdHJ1Y3QgZ2VubF9pbmZvICppbmZvKQoreworCXN0cnVjdCBuY3NpX2Rldl9wcml2ICpuZHA7
CisKKwltZW1jcHkoJm5kcCwgaW5mby0+Y3R4LCBzaXplb2YobmRwKSk7CisJaWYgKG5kcCkKKwkJ
bmNzaV9kZXZfcHV0KG5kcCk7Cit9CisKIHN0YXRpYyBpbnQgbmNzaV93cml0ZV9jaGFubmVsX2lu
Zm8oc3RydWN0IHNrX2J1ZmYgKnNrYiwKIAkJCQkgICBzdHJ1Y3QgbmNzaV9kZXZfcHJpdiAqbmRw
LAogCQkJCSAgIHN0cnVjdCBuY3NpX2NoYW5uZWwgKm5jKQpAQCAtMTcwLDcgKzE4Miw3IEBAIHN0
YXRpYyBpbnQgbmNzaV9wa2dfaW5mb19ubChzdHJ1Y3Qgc2tfYnVmZiAqbXNnLCBzdHJ1Y3QgZ2Vu
bF9pbmZvICppbmZvKQogCQlyZXR1cm4gLUVJTlZBTDsKIAogCW5kcCA9IG5kcF9mcm9tX2lmaW5k
ZXgoZ2VubF9pbmZvX25ldChpbmZvKSwKLQkJCSAgICAgICBubGFfZ2V0X3UzMihpbmZvLT5hdHRy
c1tOQ1NJX0FUVFJfSUZJTkRFWF0pKTsKKwkJCSAgICAgICBubGFfZ2V0X3UzMihpbmZvLT5hdHRy
c1tOQ1NJX0FUVFJfSUZJTkRFWF0pLCBpbmZvKTsKIAlpZiAoIW5kcCkKIAkJcmV0dXJuIC1FTk9E
RVY7CiAKQEAgLTE5Miw3ICsyMDQsOSBAQCBzdGF0aWMgaW50IG5jc2lfcGtnX2luZm9fbmwoc3Ry
dWN0IHNrX2J1ZmYgKm1zZywgc3RydWN0IGdlbmxfaW5mbyAqaW5mbykKIAkJa2ZyZWVfc2tiKHNr
Yik7CiAJCXJldHVybiAtRU1TR1NJWkU7CiAJfQorCXJjdV9yZWFkX2xvY2soKTsKIAlyYyA9IG5j
c2lfd3JpdGVfcGFja2FnZV9pbmZvKHNrYiwgbmRwLCBwYWNrYWdlX2lkKTsKKwlyY3VfcmVhZF91
bmxvY2soKTsKIAogCWlmIChyYykgewogCQlubGFfbmVzdF9jYW5jZWwoc2tiLCBhdHRyKTsKQEAg
LTIyOSwzMyArMjQzLDQwIEBAIHN0YXRpYyBpbnQgbmNzaV9wa2dfaW5mb19hbGxfbmwoc3RydWN0
IHNrX2J1ZmYgKnNrYiwKIAkJcmV0dXJuIC1FSU5WQUw7CiAKIAluZHAgPSBuZHBfZnJvbV9pZmlu
ZGV4KGdldF9uZXQoc29ja19uZXQoc2tiLT5zaykpLAotCQkJICAgICAgIG5sYV9nZXRfdTMyKGF0
dHJzW05DU0lfQVRUUl9JRklOREVYXSkpOworCQkJICAgICAgIG5sYV9nZXRfdTMyKGF0dHJzW05D
U0lfQVRUUl9JRklOREVYXSksIE5VTEwpOwogCiAJaWYgKCFuZHApCiAJCXJldHVybiAtRU5PREVW
OwogCiAJcGFja2FnZV9pZCA9IGNiLT5hcmdzWzBdOwogCXBhY2thZ2UgPSBOVUxMOworCXJjdV9y
ZWFkX2xvY2soKTsKIAlOQ1NJX0ZPUl9FQUNIX1BBQ0tBR0UobmRwLCBucCkKIAkJaWYgKG5wLT5p
ZCA9PSBwYWNrYWdlX2lkKQogCQkJcGFja2FnZSA9IG5wOwogCi0JaWYgKCFwYWNrYWdlKQorCWlm
ICghcGFja2FnZSkgeworCQlyY3VfcmVhZF91bmxvY2soKTsKKwkJbmNzaV9kZXZfcHV0KG5kcCk7
CiAJCXJldHVybiAwOyAvKiBkb25lICovCisJfQogCiAJaGRyID0gZ2VubG1zZ19wdXQoc2tiLCBO
RVRMSU5LX0NCKGNiLT5za2IpLnBvcnRpZCwgY2ItPm5saC0+bmxtc2dfc2VxLAogCQkJICAmbmNz
aV9nZW5sX2ZhbWlseSwgTkxNX0ZfTVVMVEksICBOQ1NJX0NNRF9QS0dfSU5GTyk7CiAJaWYgKCFo
ZHIpIHsKIAkJcmMgPSAtRU1TR1NJWkU7CisJCXJjdV9yZWFkX3VubG9jaygpOwogCQlnb3RvIGVy
cjsKIAl9CiAKIAlhdHRyID0gbmxhX25lc3Rfc3RhcnRfbm9mbGFnKHNrYiwgTkNTSV9BVFRSX1BB
Q0tBR0VfTElTVCk7CiAJaWYgKCFhdHRyKSB7CiAJCXJjID0gLUVNU0dTSVpFOworCQlyY3VfcmVh
ZF91bmxvY2soKTsKIAkJZ290byBlcnI7CiAJfQogCXJjID0gbmNzaV93cml0ZV9wYWNrYWdlX2lu
Zm8oc2tiLCBuZHAsIHBhY2thZ2UtPmlkKTsKKwlyY3VfcmVhZF91bmxvY2soKTsKIAlpZiAocmMp
IHsKIAkJbmxhX25lc3RfY2FuY2VsKHNrYiwgYXR0cik7CiAJCWdvdG8gZXJyOwpAQCAtMjY1LDEw
ICsyODYsMTIgQEAgc3RhdGljIGludCBuY3NpX3BrZ19pbmZvX2FsbF9ubChzdHJ1Y3Qgc2tfYnVm
ZiAqc2tiLAogCWdlbmxtc2dfZW5kKHNrYiwgaGRyKTsKIAogCWNiLT5hcmdzWzBdID0gcGFja2Fn
ZV9pZCArIDE7CisJbmNzaV9kZXZfcHV0KG5kcCk7CiAKIAlyZXR1cm4gc2tiLT5sZW47CiBlcnI6
CiAJZ2VubG1zZ19jYW5jZWwoc2tiLCBoZHIpOworCW5jc2lfZGV2X3B1dChuZHApOwogCXJldHVy
biByYzsKIH0KIApAQCAtMjkwLDE4ICszMTMsMjAgQEAgc3RhdGljIGludCBuY3NpX3NldF9pbnRl
cmZhY2Vfbmwoc3RydWN0IHNrX2J1ZmYgKm1zZywgc3RydWN0IGdlbmxfaW5mbyAqaW5mbykKIAkJ
cmV0dXJuIC1FSU5WQUw7CiAKIAluZHAgPSBuZHBfZnJvbV9pZmluZGV4KGdldF9uZXQoc29ja19u
ZXQobXNnLT5zaykpLAotCQkJICAgICAgIG5sYV9nZXRfdTMyKGluZm8tPmF0dHJzW05DU0lfQVRU
Ul9JRklOREVYXSkpOworCQkJICAgICAgIG5sYV9nZXRfdTMyKGluZm8tPmF0dHJzW05DU0lfQVRU
Ul9JRklOREVYXSksIGluZm8pOwogCWlmICghbmRwKQogCQlyZXR1cm4gLUVOT0RFVjsKIAogCXBh
Y2thZ2VfaWQgPSBubGFfZ2V0X3UzMihpbmZvLT5hdHRyc1tOQ1NJX0FUVFJfUEFDS0FHRV9JRF0p
OwogCXBhY2thZ2UgPSBOVUxMOwogCisJcmN1X3JlYWRfbG9jaygpOwogCU5DU0lfRk9SX0VBQ0hf
UEFDS0FHRShuZHAsIG5wKQogCQlpZiAobnAtPmlkID09IHBhY2thZ2VfaWQpCiAJCQlwYWNrYWdl
ID0gbnA7CiAJaWYgKCFwYWNrYWdlKSB7CiAJCS8qIFRoZSB1c2VyIGhhcyBzZXQgYSBwYWNrYWdl
IHRoYXQgZG9lcyBub3QgZXhpc3QgKi8KKwkJcmN1X3JlYWRfdW5sb2NrKCk7CiAJCXJldHVybiAt
RVJBTkdFOwogCX0KIApAQCAtMzE0LDYgKzMzOSw3IEBAIHN0YXRpYyBpbnQgbmNzaV9zZXRfaW50
ZXJmYWNlX25sKHN0cnVjdCBza19idWZmICptc2csIHN0cnVjdCBnZW5sX2luZm8gKmluZm8pCiAJ
CQkJYnJlYWs7CiAJCQl9CiAJCWlmICghY2hhbm5lbCkgeworCQkJcmN1X3JlYWRfdW5sb2NrKCk7
CiAJCQluZXRkZXZfaW5mbyhuZHAtPm5kZXYuZGV2LAogCQkJCSAgICAiTkNTSTogQ2hhbm5lbCAl
dSBkb2VzIG5vdCBleGlzdCFcbiIsCiAJCQkJICAgIGNoYW5uZWxfaWQpOwpAQCAtMzM3LDYgKzM2
Myw3IEBAIHN0YXRpYyBpbnQgbmNzaV9zZXRfaW50ZXJmYWNlX25sKHN0cnVjdCBza19idWZmICpt
c2csIHN0cnVjdCBnZW5sX2luZm8gKmluZm8pCiAJCXBhY2thZ2UtPnByZWZlcnJlZF9jaGFubmVs
ID0gTlVMTDsKIAl9CiAJc3Bpbl91bmxvY2tfaXJxcmVzdG9yZSgmcGFja2FnZS0+bG9jaywgZmxh
Z3MpOworCXJjdV9yZWFkX3VubG9jaygpOwogCiAJaWYgKGNoYW5uZWwpCiAJCW5ldGRldl9pbmZv
KG5kcC0+bmRldi5kZXYsCkBAIC0zNjYsNyArMzkzLDcgQEAgc3RhdGljIGludCBuY3NpX2NsZWFy
X2ludGVyZmFjZV9ubChzdHJ1Y3Qgc2tfYnVmZiAqbXNnLCBzdHJ1Y3QgZ2VubF9pbmZvICppbmZv
KQogCQlyZXR1cm4gLUVJTlZBTDsKIAogCW5kcCA9IG5kcF9mcm9tX2lmaW5kZXgoZ2V0X25ldChz
b2NrX25ldChtc2ctPnNrKSksCi0JCQkgICAgICAgbmxhX2dldF91MzIoaW5mby0+YXR0cnNbTkNT
SV9BVFRSX0lGSU5ERVhdKSk7CisJCQkgICAgICAgbmxhX2dldF91MzIoaW5mby0+YXR0cnNbTkNT
SV9BVFRSX0lGSU5ERVhdKSwgaW5mbyk7CiAJaWYgKCFuZHApCiAJCXJldHVybiAtRU5PREVWOwog
CkBAIC0zNzYsNiArNDAzLDcgQEAgc3RhdGljIGludCBuY3NpX2NsZWFyX2ludGVyZmFjZV9ubChz
dHJ1Y3Qgc2tfYnVmZiAqbXNnLCBzdHJ1Y3QgZ2VubF9pbmZvICppbmZvKQogCW5kcC0+bXVsdGlf
cGFja2FnZSA9IGZhbHNlOwogCXNwaW5fdW5sb2NrX2lycXJlc3RvcmUoJm5kcC0+bG9jaywgZmxh
Z3MpOwogCisJcmN1X3JlYWRfbG9jaygpOwogCU5DU0lfRk9SX0VBQ0hfUEFDS0FHRShuZHAsIG5w
KSB7CiAJCXNwaW5fbG9ja19pcnFzYXZlKCZucC0+bG9jaywgZmxhZ3MpOwogCQlucC0+bXVsdGlf
Y2hhbm5lbCA9IGZhbHNlOwpAQCAtMzgzLDYgKzQxMSw3IEBAIHN0YXRpYyBpbnQgbmNzaV9jbGVh
cl9pbnRlcmZhY2Vfbmwoc3RydWN0IHNrX2J1ZmYgKm1zZywgc3RydWN0IGdlbmxfaW5mbyAqaW5m
bykKIAkJbnAtPnByZWZlcnJlZF9jaGFubmVsID0gTlVMTDsKIAkJc3Bpbl91bmxvY2tfaXJxcmVz
dG9yZSgmbnAtPmxvY2ssIGZsYWdzKTsKIAl9CisJcmN1X3JlYWRfdW5sb2NrKCk7CiAJbmV0ZGV2
X2luZm8obmRwLT5uZGV2LmRldiwgIk5DU0k6IENsZWFyZWQgcHJlZmVycmVkIHBhY2thZ2UvY2hh
bm5lbFxuIik7CiAKIAkvKiBVcGRhdGUgY2hhbm5lbCBjb25maWd1cmF0aW9uICovCkBAIC00Mjgs
NyArNDU3LDcgQEAgc3RhdGljIGludCBuY3NpX3NlbmRfY21kX25sKHN0cnVjdCBza19idWZmICpt
c2csIHN0cnVjdCBnZW5sX2luZm8gKmluZm8pCiAJfQogCiAJbmRwID0gbmRwX2Zyb21faWZpbmRl
eChnZXRfbmV0KHNvY2tfbmV0KG1zZy0+c2spKSwKLQkJCSAgICAgICBubGFfZ2V0X3UzMihpbmZv
LT5hdHRyc1tOQ1NJX0FUVFJfSUZJTkRFWF0pKTsKKwkJCSAgICAgICBubGFfZ2V0X3UzMihpbmZv
LT5hdHRyc1tOQ1NJX0FUVFJfSUZJTkRFWF0pLCBpbmZvKTsKIAlpZiAoIW5kcCkgewogCQlyZXQg
PSAtRU5PREVWOwogCQlnb3RvIG91dDsKQEAgLTYwOSw3ICs2MzgsNyBAQCBzdGF0aWMgaW50IG5j
c2lfc2V0X3BhY2thZ2VfbWFza19ubChzdHJ1Y3Qgc2tfYnVmZiAqbXNnLAogCQlyZXR1cm4gLUVJ
TlZBTDsKIAogCW5kcCA9IG5kcF9mcm9tX2lmaW5kZXgoZ2V0X25ldChzb2NrX25ldChtc2ctPnNr
KSksCi0JCQkgICAgICAgbmxhX2dldF91MzIoaW5mby0+YXR0cnNbTkNTSV9BVFRSX0lGSU5ERVhd
KSk7CisJCQkgICAgICAgbmxhX2dldF91MzIoaW5mby0+YXR0cnNbTkNTSV9BVFRSX0lGSU5ERVhd
KSwgaW5mbyk7CiAJaWYgKCFuZHApCiAJCXJldHVybiAtRU5PREVWOwogCkBAIC02NjQsMTkgKzY5
MywyMiBAQCBzdGF0aWMgaW50IG5jc2lfc2V0X2NoYW5uZWxfbWFza19ubChzdHJ1Y3Qgc2tfYnVm
ZiAqbXNnLAogCQlyZXR1cm4gLUVJTlZBTDsKIAogCW5kcCA9IG5kcF9mcm9tX2lmaW5kZXgoZ2V0
X25ldChzb2NrX25ldChtc2ctPnNrKSksCi0JCQkgICAgICAgbmxhX2dldF91MzIoaW5mby0+YXR0
cnNbTkNTSV9BVFRSX0lGSU5ERVhdKSk7CisJCQkgICAgICAgbmxhX2dldF91MzIoaW5mby0+YXR0
cnNbTkNTSV9BVFRSX0lGSU5ERVhdKSwgaW5mbyk7CiAJaWYgKCFuZHApCiAJCXJldHVybiAtRU5P
REVWOwogCiAJcGFja2FnZV9pZCA9IG5sYV9nZXRfdTMyKGluZm8tPmF0dHJzW05DU0lfQVRUUl9Q
QUNLQUdFX0lEXSk7CiAJcGFja2FnZSA9IE5VTEw7CisJcmN1X3JlYWRfbG9jaygpOwogCU5DU0lf
Rk9SX0VBQ0hfUEFDS0FHRShuZHAsIG5wKQogCQlpZiAobnAtPmlkID09IHBhY2thZ2VfaWQpIHsK
IAkJCXBhY2thZ2UgPSBucDsKIAkJCWJyZWFrOwogCQl9Ci0JaWYgKCFwYWNrYWdlKQorCWlmICgh
cGFja2FnZSkgeworCQlyY3VfcmVhZF91bmxvY2soKTsKIAkJcmV0dXJuIC1FUkFOR0U7CisJfQog
CiAJc3Bpbl9sb2NrX2lycXNhdmUoJnBhY2thZ2UtPmxvY2ssIGZsYWdzKTsKIApAQCAtNjkwLDYg
KzcyMiw3IEBAIHN0YXRpYyBpbnQgbmNzaV9zZXRfY2hhbm5lbF9tYXNrX25sKHN0cnVjdCBza19i
dWZmICptc2csCiAJCQl9CiAJCWlmICghY2hhbm5lbCkgewogCQkJc3Bpbl91bmxvY2tfaXJxcmVz
dG9yZSgmcGFja2FnZS0+bG9jaywgZmxhZ3MpOworCQkJcmN1X3JlYWRfdW5sb2NrKCk7CiAJCQly
ZXR1cm4gLUVSQU5HRTsKIAkJfQogCQluZXRkZXZfZGJnKG5kcC0+bmRldi5kZXYsCkBAIC03MTYs
NiArNzQ5LDcgQEAgc3RhdGljIGludCBuY3NpX3NldF9jaGFubmVsX21hc2tfbmwoc3RydWN0IHNr
X2J1ZmYgKm1zZywKIAl9CiAKIAlzcGluX3VubG9ja19pcnFyZXN0b3JlKCZwYWNrYWdlLT5sb2Nr
LCBmbGFncyk7CisJcmN1X3JlYWRfdW5sb2NrKCk7CiAKIAkvKiBVcGRhdGUgY2hhbm5lbCBjb25m
aWd1cmF0aW9uICovCiAJaWYgKCEobmRwLT5mbGFncyAmIE5DU0lfREVWX1JFU0VUKSkKQEAgLTc3
MCw2ICs4MDQsNyBAQCBzdGF0aWMgc3RydWN0IGdlbmxfZmFtaWx5IG5jc2lfZ2VubF9mYW1pbHkg
X19yb19hZnRlcl9pbml0ID0gewogCS5tYXhhdHRyID0gTkNTSV9BVFRSX01BWCwKIAkucG9saWN5
ID0gbmNzaV9nZW5sX3BvbGljeSwKIAkubW9kdWxlID0gVEhJU19NT0RVTEUsCisJLnBvc3RfZG9p
dCA9IG5jc2lfZ2VubF9wb3N0X2RvaXQsCiAJLnNtYWxsX29wcyA9IG5jc2lfb3BzLAogCS5uX3Nt
YWxsX29wcyA9IEFSUkFZX1NJWkUobmNzaV9vcHMpLAogCS5yZXN2X3N0YXJ0X29wID0gTkNTSV9D
TURfU0VUX0NIQU5ORUxfTUFTSyArIDEsCg==
--0000000000006544db066241c149
Content-Type: application/octet-stream; name="qemu-fixed.log"
Content-Disposition: attachment; filename="qemu-fixed.log"
Content-Transfer-Encoding: base64
Content-ID: <f_mxh6ksk64>
X-Attachment-Id: f_mxh6ksk64

W2ZpeGVkXSB1cHN0cmVhbSBtYXN0ZXIgMDdhYTRiMDJiZWVlNGE0NTdmNGQ5NmIzYTI2ZDFhNTFm
YWEyNTM4ZiArIHByb3Bvc2VkIGZpeApbY29uZmlnXSBDT05GSUdfTkVUX05DU0k9eSBDT05GSUdf
TkNTSV9SQ1VfUkFDRV9URVNUPXkgQ09ORklHX0RFQlVHX0ZTPXkgQ09ORklHX0tBU0FOPXkgQ09O
RklHX0tBU0FOX0dFTkVSSUM9eTsgQ09ORklHX01PRFVMRVMgaXMgZGlzYWJsZWQuClsgICAgMC4w
MDAwMDBdIExpbnV4IHZlcnNpb24gNy40LjAtcmM2LTAwMDQwLWcwN2FhNGIwMmJlZWUtZGlydHkg
KHJvb3RAcG93ZXItTkY1NDY4TTYpIChnY2MgKFVidW50dSAxMS40LjAtMXVidW50dTF+MjIuMDQu
MykgMTEuNC4wLCBHTlUgbGQgKEdOVSBCaW51dGlscyBmb3IgVWJ1bnR1KSAyLjM4KSAjNCBTTVAg
UFJFRU1QVF9EWU5BTUlDIFRodSBEZWMgMTAgMDQ6MTM6NDggVVRDIDIwMjYKW2luaXRdIGJ1aWx0
LWluIE5DU0kgUkNVIGxpZmV0aW1lIHJhY2UgdW5kZXIgS0FTQU4KTkNTSSBSQ1UgbGlmZXRpbWUg
cmFjZTogaWZpbmRleD00IGZhbWlseT0yNiB0aHJlYWRzPTI0IHNlY29uZHM9NDUKQ29tcGxldGVk
IDIzMTM5NyBOQ1NJIGNsZWFyIHJlcXVlc3RzCltpbml0XSBOQ1NJIFJDVSByYWNlIFBvQyBleGl0
PTAKW3NjYW5dIEtBU0FOIHJlcG9ydHM9MDsgT29wcy9wYWdlIGZhdWx0cz0wOyBXQVJOSU5HIHJl
cG9ydHM9MApbICAxMjAuMzUyNTcyXSByZWJvb3Q6IFBvd2VyIGRvd24K
--0000000000006544db066241c149
Content-Type: application/octet-stream; 
	name="ncsi-builtin-test-fixture.patch"
Content-Disposition: attachment; filename="ncsi-builtin-test-fixture.patch"
Content-Transfer-Encoding: base64
Content-ID: <f_mxh6kshv1>
X-Attachment-Id: f_mxh6kshv1

ZGlmZiAtLWdpdCBhL25ldC9uY3NpL0tjb25maWcgYi9uZXQvbmNzaS9LY29uZmlnCmluZGV4IGVh
MWRkMzJiNmIxZi4uNTgzN2YxNzJiZTJmIDEwMDY0NAotLS0gYS9uZXQvbmNzaS9LY29uZmlnCisr
KyBiL25ldC9uY3NpL0tjb25maWcKQEAgLTExLDYgKzExLDE0IEBAIGNvbmZpZyBORVRfTkNTSQog
CSAgc3VwcG9ydC4gRW5hYmxlIHRoaXMgb25seSBpZiB5b3VyIHN5c3RlbSBjb25uZWN0cyB0byBh
IG5ldHdvcmsKIAkgIGRldmljZSB2aWEgTkNTSSBhbmQgdGhlIGV0aGVybmV0IGRyaXZlciB5b3Un
cmUgdXNpbmcgc3VwcG9ydHMKIAkgIHRoZSBwcm90b2NvbCBleHBsaWNpdGx5LgorCitjb25maWcg
TkNTSV9SQ1VfUkFDRV9URVNUCisJYm9vbCAiTkNTSSBSQ1UgbGlmZXRpbWUgcmFjZSB0ZXN0IGZp
eHR1cmUiCisJZGVwZW5kcyBvbiBORVRfTkNTSSAmJiBERUJVR19GUworCWhlbHAKKwkgIEJ1aWxk
IGEgdGVtcG9yYXJ5IGluLWtlcm5lbCBmaXh0dXJlIGZvciByZXByb2R1Y2luZyBOQ1NJIFJDVQor
CSAgbGlmZXRpbWUgcmFjZXMuIFRoaXMgaXMgZm9yIHRlc3Rpbmcgb25seS4KKwogY29uZmlnIE5D
U0lfT0VNX0NNRF9HRVRfTUFDCiAJYm9vbCAiR2V0IE5DU0kgT0VNIE1BQyBBZGRyZXNzIgogCWRl
cGVuZHMgb24gTkVUX05DU0kKZGlmZiAtLWdpdCBhL25ldC9uY3NpL01ha2VmaWxlIGIvbmV0L25j
c2kvTWFrZWZpbGUKaW5kZXggZTIwNWYzYmYxZTQyLi5kYWJkZmNhOWI5YTEgMTAwNjQ0Ci0tLSBh
L25ldC9uY3NpL01ha2VmaWxlCisrKyBiL25ldC9uY3NpL01ha2VmaWxlCkBAIC0zLDMgKzMsNCBA
QAogIyBNYWtlZmlsZSBmb3IgTkNTSSBBUEkKICMKIG9iai0kKENPTkZJR19ORVRfTkNTSSkgKz0g
bmNzaS1jbWQubyBuY3NpLXJzcC5vIG5jc2ktYWVuLm8gbmNzaS1tYW5hZ2UubyBuY3NpLW5ldGxp
bmsubworb2JqLSQoQ09ORklHX05DU0lfUkNVX1JBQ0VfVEVTVCkgKz0gbmNzaS1yY3UtcmFjZS10
ZXN0Lm8KZGlmZiAtLWdpdCBhL25ldC9uY3NpL25jc2ktcmN1LXJhY2UtdGVzdC5jIGIvbmV0L25j
c2kvbmNzaS1yY3UtcmFjZS10ZXN0LmMKbmV3IGZpbGUgbW9kZSAxMDA2NDQKaW5kZXggMDAwMDAw
MDAwMDAwLi40NGEzMTRlZWE5ZjAKLS0tIC9kZXYvbnVsbAorKysgYi9uZXQvbmNzaS9uY3NpLXJj
dS1yYWNlLXRlc3QuYwpAQCAtMCwwICsxLDE1NCBAQAorLy8gU1BEWC1MaWNlbnNlLUlkZW50aWZp
ZXI6IEdQTC0yLjAKKyNpbmNsdWRlIDxsaW51eC9kZWJ1Z2ZzLmg+CisjaW5jbHVkZSA8bGludXgv
ZXRoZXJkZXZpY2UuaD4KKyNpbmNsdWRlIDxsaW51eC9pbml0Lmg+CisjaW5jbHVkZSA8bGludXgv
a3RocmVhZC5oPgorI2luY2x1ZGUgPGxpbnV4L21vZHVsZS5oPgorI2luY2x1ZGUgPGxpbnV4L25l
dGRldmljZS5oPgorI2luY2x1ZGUgPGxpbnV4L3VhY2Nlc3MuaD4KKyNpbmNsdWRlIDxuZXQvbmNz
aS5oPgorCisjaW5jbHVkZSAiaW50ZXJuYWwuaCIKKworc3RhdGljIHN0cnVjdCBuZXRfZGV2aWNl
ICp0ZXN0X25ldGRldjsKK3N0YXRpYyBzdHJ1Y3QgbmNzaV9kZXYgKnRlc3RfbmNzaTsKK3N0YXRp
YyBzdHJ1Y3QgdGFza19zdHJ1Y3QgKnJhY2VfdGFzazsKKworc3RhdGljIG5ldGRldl90eF90IGZp
eHR1cmVfeG1pdChzdHJ1Y3Qgc2tfYnVmZiAqc2tiLCBzdHJ1Y3QgbmV0X2RldmljZSAqZGV2KQor
eworCWRldl9rZnJlZV9za2Ioc2tiKTsKKwlyZXR1cm4gTkVUREVWX1RYX09LOworfQorCitzdGF0
aWMgaW50IGZpeHR1cmVfb3BlbihzdHJ1Y3QgbmV0X2RldmljZSAqZGV2KQoreworCW5ldGlmX3N0
YXJ0X3F1ZXVlKGRldik7CisJcmV0dXJuIDA7Cit9CisKK3N0YXRpYyBpbnQgZml4dHVyZV9zdG9w
KHN0cnVjdCBuZXRfZGV2aWNlICpkZXYpCit7CisJbmV0aWZfc3RvcF9xdWV1ZShkZXYpOworCXJl
dHVybiAwOworfQorCitzdGF0aWMgY29uc3Qgc3RydWN0IG5ldF9kZXZpY2Vfb3BzIGZpeHR1cmVf
b3BzID0geworCS5uZG9fb3BlbiA9IGZpeHR1cmVfb3BlbiwKKwkubmRvX3N0b3AgPSBmaXh0dXJl
X3N0b3AsCisJLm5kb19zdGFydF94bWl0ID0gZml4dHVyZV94bWl0LAorfTsKKworc3RhdGljIHZv
aWQgZml4dHVyZV9ub3RpZnkoc3RydWN0IG5jc2lfZGV2ICpuZCkKK3sKK30KKworc3RhdGljIGlu
dCBhZGRfZml4dHVyZV90b3BvbG9neShzdHJ1Y3QgbmNzaV9kZXYgKm5kKQoreworCXN0cnVjdCBu
Y3NpX2Rldl9wcml2ICpuZHAgPSBUT19OQ1NJX0RFVl9QUklWKG5kKTsKKwlzdHJ1Y3QgbmNzaV9w
YWNrYWdlICpucDsKKworCW5wID0gbmNzaV9hZGRfcGFja2FnZShuZHAsIDApOworCWlmICghbnAp
CisJCXJldHVybiAtRU5PTUVNOworCWlmICghbmNzaV9hZGRfY2hhbm5lbChucCwgMCkpCisJCXJl
dHVybiAtRU5PTUVNOworCXJldHVybiAwOworfQorCitzdGF0aWMgaW50IHJhY2VfbG9vcCh2b2lk
ICp1bnVzZWQpCit7CisJd2hpbGUgKCFrdGhyZWFkX3Nob3VsZF9zdG9wKCkpIHsKKwkJc3RydWN0
IG5jc2lfZGV2ICpuZCA9IHhjaGcoJnRlc3RfbmNzaSwgTlVMTCk7CisKKwkJaWYgKG5kKQorCQkJ
bmNzaV91bnJlZ2lzdGVyX2RldihuZCk7CisKKwkJbmQgPSBuY3NpX3JlZ2lzdGVyX2Rldih0ZXN0
X25ldGRldiwgZml4dHVyZV9ub3RpZnkpOworCQlpZiAoIW5kKSB7CisJCQlwcl9lcnIoIm5jc2lf
cmN1X3JhY2U6IE5DU0kgcmVnaXN0cmF0aW9uIGZhaWxlZFxuIik7CisJCQlicmVhazsKKwkJfQor
CQlpZiAoYWRkX2ZpeHR1cmVfdG9wb2xvZ3kobmQpKSB7CisJCQlwcl9lcnIoIm5jc2lfcmN1X3Jh
Y2U6IHRvcG9sb2d5IHJlY3JlYXRpb24gZmFpbGVkXG4iKTsKKwkJCW5jc2lfdW5yZWdpc3Rlcl9k
ZXYobmQpOworCQkJYnJlYWs7CisJCX0KKwkJV1JJVEVfT05DRSh0ZXN0X25jc2ksIG5kKTsKKwkJ
Y29uZF9yZXNjaGVkKCk7CisJfQorCXJldHVybiAwOworfQorCitzdGF0aWMgc3NpemVfdCByYWNl
X3dyaXRlKHN0cnVjdCBmaWxlICpmaWxlLCBjb25zdCBjaGFyIF9fdXNlciAqYnVmLAorCQkJICBz
aXplX3QgbGVuLCBsb2ZmX3QgKnBwb3MpCit7CisJY2hhciB2YWx1ZTsKKworCWlmICghbGVuIHx8
IGdldF91c2VyKHZhbHVlLCBidWYpKQorCQlyZXR1cm4gLUVJTlZBTDsKKworCWlmICh2YWx1ZSA9
PSAnMScgJiYgIXJhY2VfdGFzaykgeworCQlyYWNlX3Rhc2sgPSBrdGhyZWFkX3J1bihyYWNlX2xv
b3AsIE5VTEwsICJuY3NpX3JjdV9yYWNlIik7CisJCWlmIChJU19FUlIocmFjZV90YXNrKSkgewor
CQkJaW50IGVyciA9IFBUUl9FUlIocmFjZV90YXNrKTsKKworCQkJcmFjZV90YXNrID0gTlVMTDsK
KwkJCXJldHVybiBlcnI7CisJCX0KKwl9IGVsc2UgaWYgKHZhbHVlID09ICcwJyAmJiByYWNlX3Rh
c2spIHsKKwkJa3RocmVhZF9zdG9wKHJhY2VfdGFzayk7CisJCXJhY2VfdGFzayA9IE5VTEw7CisJ
fQorCisJcmV0dXJuIGxlbjsKK30KKworc3RhdGljIGNvbnN0IHN0cnVjdCBmaWxlX29wZXJhdGlv
bnMgcmFjZV9mb3BzID0geworCS5vd25lciA9IFRISVNfTU9EVUxFLAorCS53cml0ZSA9IHJhY2Vf
d3JpdGUsCit9OworCitzdGF0aWMgaW50IF9faW5pdCBuY3NpX3JjdV9yYWNlX3Rlc3RfaW5pdCh2
b2lkKQoreworCXN0cnVjdCBkZW50cnkgKmRpcjsKKwlpbnQgZXJyOworCisJdGVzdF9uZXRkZXYg
PSBhbGxvY19ldGhlcmRldigwKTsKKwlpZiAoIXRlc3RfbmV0ZGV2KQorCQlyZXR1cm4gLUVOT01F
TTsKKwlzdHJzY3B5KHRlc3RfbmV0ZGV2LT5uYW1lLCAibmNzaXRlc3QlZCIsIElGTkFNU0laKTsK
Kwl0ZXN0X25ldGRldi0+bmV0ZGV2X29wcyA9ICZmaXh0dXJlX29wczsKKwlldGhfaHdfYWRkcl9y
YW5kb20odGVzdF9uZXRkZXYpOworCisJZXJyID0gcmVnaXN0ZXJfbmV0ZGV2KHRlc3RfbmV0ZGV2
KTsKKwlpZiAoZXJyKQorCQlnb3RvIGVycl9mcmVlX25ldGRldjsKKworCXRlc3RfbmNzaSA9IG5j
c2lfcmVnaXN0ZXJfZGV2KHRlc3RfbmV0ZGV2LCBmaXh0dXJlX25vdGlmeSk7CisJaWYgKCF0ZXN0
X25jc2kpIHsKKwkJZXJyID0gLUVOT01FTTsKKwkJZ290byBlcnJfdW5yZWdpc3Rlcl9uZXRkZXY7
CisJfQorCWVyciA9IGFkZF9maXh0dXJlX3RvcG9sb2d5KHRlc3RfbmNzaSk7CisJaWYgKGVycikK
KwkJZ290byBlcnJfdW5yZWdpc3Rlcl9uY3NpOworCisJZGlyID0gZGVidWdmc19jcmVhdGVfZGly
KCJuY3NpX3JjdV9yYWNlIiwgTlVMTCk7CisJaWYgKElTX0VSUl9PUl9OVUxMKGRpcikpIHsKKwkJ
ZXJyID0gZGlyID8gUFRSX0VSUihkaXIpIDogLUVOT01FTTsKKwkJZ290byBlcnJfdW5yZWdpc3Rl
cl9uY3NpOworCX0KKwlkZWJ1Z2ZzX2NyZWF0ZV9maWxlKCJydW4iLCAwMjAwLCBkaXIsIE5VTEws
ICZyYWNlX2ZvcHMpOworCXByX2luZm8oIm5jc2lfcmN1X3JhY2U6IHJlZ2lzdGVyZWQgJXMgYXQg
aWZpbmRleCAlZFxuIiwKKwkJdGVzdF9uZXRkZXYtPm5hbWUsIHRlc3RfbmV0ZGV2LT5pZmluZGV4
KTsKKwlyZXR1cm4gMDsKKworZXJyX3VucmVnaXN0ZXJfbmNzaToKKwluY3NpX3VucmVnaXN0ZXJf
ZGV2KHRlc3RfbmNzaSk7CitlcnJfdW5yZWdpc3Rlcl9uZXRkZXY6CisJdW5yZWdpc3Rlcl9uZXRk
ZXYodGVzdF9uZXRkZXYpOworZXJyX2ZyZWVfbmV0ZGV2OgorCWZyZWVfbmV0ZGV2KHRlc3RfbmV0
ZGV2KTsKKwlyZXR1cm4gZXJyOworfQorbGF0ZV9pbml0Y2FsbChuY3NpX3JjdV9yYWNlX3Rlc3Rf
aW5pdCk7Cg==
--0000000000006544db066241c149
Content-Type: application/octet-stream; name="ncsi_rcu_race.c"
Content-Disposition: attachment; filename="ncsi_rcu_race.c"
Content-Transfer-Encoding: base64
Content-ID: <f_mxh6ksh60>
X-Attachment-Id: f_mxh6ksh60

I2RlZmluZSBfR05VX1NPVVJDRQojaW5jbHVkZSA8ZXJybm8uaD4KI2luY2x1ZGUgPGZjbnRsLmg+
CiNpbmNsdWRlIDxsaW51eC9nZW5ldGxpbmsuaD4KI2luY2x1ZGUgPGxpbnV4L25ldGxpbmsuaD4K
I2luY2x1ZGUgPG5ldC9pZi5oPgojaW5jbHVkZSA8cHRocmVhZC5oPgojaW5jbHVkZSA8c2lnbmFs
Lmg+CiNpbmNsdWRlIDxzdGRhdG9taWMuaD4KI2luY2x1ZGUgPHN0ZGludC5oPgojaW5jbHVkZSA8
c3RkaW8uaD4KI2luY2x1ZGUgPHN0ZGxpYi5oPgojaW5jbHVkZSA8c3RyaW5nLmg+CiNpbmNsdWRl
IDxzeXMvbW91bnQuaD4KI2luY2x1ZGUgPHN5cy9zdGF0Lmg+CiNpbmNsdWRlIDxzeXMvc29ja2V0
Lmg+CiNpbmNsdWRlIDx0aW1lLmg+CiNpbmNsdWRlIDx1bmlzdGQuaD4KCiNkZWZpbmUgQ1RSTF9D
TURfR0VURkFNSUxZIDMKI2RlZmluZSBDVFJMX0FUVFJfRkFNSUxZX0lEIDEKI2RlZmluZSBDVFJM
X0FUVFJfRkFNSUxZX05BTUUgMgojZGVmaW5lIE5DU0lfQ01EX1NFVF9JTlRFUkZBQ0UgMgojZGVm
aW5lIE5DU0lfQ01EX1NFVF9DSEFOTkVMX01BU0sgNgojZGVmaW5lIE5DU0lfQVRUUl9JRklOREVY
IDEKI2RlZmluZSBOQ1NJX0FUVFJfUEFDS0FHRV9JRCAzCiNkZWZpbmUgTkNTSV9BVFRSX0NIQU5O
RUxfTUFTSyA4CiNkZWZpbmUgREVGQVVMVF9USFJFQURTIDI0CiNkZWZpbmUgREVGQVVMVF9TRUNP
TkRTIDYwCgpzdHJ1Y3Qgd29ya2VyX2FyZyB7Cgl1aW50MTZfdCBmYW1pbHk7Cgl1aW50MzJfdCBp
ZmluZGV4OwoJdW5zaWduZWQgaW50IHNlY29uZHM7CglfQXRvbWljIHVuc2lnbmVkIGxvbmcgKnNl
bnQ7Cn07CgpzdGF0aWMgdWludDE2X3QgZ2V0X2ZhbWlseV9pZCh2b2lkKQp7CglzdHJ1Y3Qgc29j
a2FkZHJfbmwgYWRkciA9IHsgLm5sX2ZhbWlseSA9IEFGX05FVExJTksgfTsKCXN0cnVjdCB7CgkJ
c3RydWN0IG5sbXNnaGRyIG5saDsKCQlzdHJ1Y3QgZ2VubG1zZ2hkciBnZW5sOwoJCWNoYXIgYXR0
cnNbNjRdOwoJfSByZXEgPSB7IDAgfSwgcmVzcDsKCXN0cnVjdCBubGF0dHIgKmF0dHI7CglzdHJ1
Y3QgaW92ZWMgaW92OwoJc3RydWN0IG1zZ2hkciBtc2cgPSB7IDAgfTsKCWludCBmZCwgbGVuOwoK
CWZkID0gc29ja2V0KEFGX05FVExJTkssIFNPQ0tfUkFXLCBORVRMSU5LX0dFTkVSSUMpOwoJaWYg
KGZkIDwgMCkgewoJCXBlcnJvcigic29ja2V0Iik7CgkJcmV0dXJuIDA7Cgl9CglpZiAoYmluZChm
ZCwgKHN0cnVjdCBzb2NrYWRkciAqKSZhZGRyLCBzaXplb2YoYWRkcikpIDwgMCkgewoJCXBlcnJv
cigiYmluZCIpOwoJCWNsb3NlKGZkKTsKCQlyZXR1cm4gMDsKCX0KCglyZXEubmxoLm5sbXNnX3R5
cGUgPSBHRU5MX0lEX0NUUkw7CglyZXEubmxoLm5sbXNnX2ZsYWdzID0gTkxNX0ZfUkVRVUVTVDsK
CXJlcS5ubGgubmxtc2dfc2VxID0gMTsKCXJlcS5nZW5sLmNtZCA9IENUUkxfQ01EX0dFVEZBTUlM
WTsKCXJlcS5nZW5sLnZlcnNpb24gPSAxOwoJYXR0ciA9IChzdHJ1Y3QgbmxhdHRyICopKChjaGFy
ICopJnJlcSArIE5MTVNHX0hEUkxFTiArIEdFTkxfSERSTEVOKTsKCWF0dHItPm5sYV90eXBlID0g
Q1RSTF9BVFRSX0ZBTUlMWV9OQU1FOwoJYXR0ci0+bmxhX2xlbiA9IE5MQV9IRFJMRU4gKyBzaXpl
b2YoIk5DU0kiKTsKCW1lbWNweSgoY2hhciAqKWF0dHIgKyBOTEFfSERSTEVOLCAiTkNTSSIsIHNp
emVvZigiTkNTSSIpKTsKCXJlcS5ubGgubmxtc2dfbGVuID0gTkxNU0dfSERSTEVOICsgR0VOTF9I
RFJMRU4gKyBOTEFfQUxJR04oYXR0ci0+bmxhX2xlbik7CgoJaW92Lmlvdl9iYXNlID0gJnJlcTsK
CWlvdi5pb3ZfbGVuID0gcmVxLm5saC5ubG1zZ19sZW47Cgltc2cubXNnX25hbWUgPSAmYWRkcjsK
CW1zZy5tc2dfbmFtZWxlbiA9IHNpemVvZihhZGRyKTsKCW1zZy5tc2dfaW92ID0gJmlvdjsKCW1z
Zy5tc2dfaW92bGVuID0gMTsKCWlmIChzZW5kbXNnKGZkLCAmbXNnLCAwKSA8IDApIHsKCQlwZXJy
b3IoInNlbmQgZmFtaWx5IHF1ZXJ5Iik7CgkJY2xvc2UoZmQpOwoJCXJldHVybiAwOwoJfQoKCWlv
di5pb3ZfYmFzZSA9ICZyZXNwOwoJaW92Lmlvdl9sZW4gPSBzaXplb2YocmVzcCk7CglsZW4gPSBy
ZWN2bXNnKGZkLCAmbXNnLCAwKTsKCWlmIChsZW4gPCBOTE1TR19IRFJMRU4gKyBHRU5MX0hEUkxF
TikgewoJCWZwcmludGYoc3RkZXJyLCAic2hvcnQgZmFtaWx5IHJlc3BvbnNlOiAlZFxuIiwgbGVu
KTsKCQljbG9zZShmZCk7CgkJcmV0dXJuIDA7Cgl9CglhdHRyID0gKHN0cnVjdCBubGF0dHIgKiko
KGNoYXIgKikmcmVzcCArIE5MTVNHX0hEUkxFTiArIEdFTkxfSERSTEVOKTsKCXdoaWxlICgoY2hh
ciAqKWF0dHIgKyBOTEFfSERSTEVOIDw9IChjaGFyICopJnJlc3AgKyBsZW4gJiYKCSAgICAgICBh
dHRyLT5ubGFfbGVuID49IE5MQV9IRFJMRU4gJiYKCSAgICAgICAoY2hhciAqKWF0dHIgKyBhdHRy
LT5ubGFfbGVuIDw9IChjaGFyICopJnJlc3AgKyBsZW4pIHsKCQlpZiAoKGF0dHItPm5sYV90eXBl
ICYgTkxBX1RZUEVfTUFTSykgPT0gQ1RSTF9BVFRSX0ZBTUlMWV9JRCkgewoJCQl1aW50MTZfdCBp
ZDsKCgkJCW1lbWNweSgmaWQsIChjaGFyICopYXR0ciArIE5MQV9IRFJMRU4sIHNpemVvZihpZCkp
OwoJCQljbG9zZShmZCk7CgkJCXJldHVybiBpZDsKCQl9CgkJYXR0ciA9IChzdHJ1Y3QgbmxhdHRy
ICopKChjaGFyICopYXR0ciArIE5MQV9BTElHTihhdHRyLT5ubGFfbGVuKSk7Cgl9CgoJZnByaW50
ZihzdGRlcnIsICJOQ1NJIGdlbmVyaWMtbmV0bGluayBmYW1pbHkgd2FzIG5vdCByZXR1cm5lZFxu
Iik7CgljbG9zZShmZCk7CglyZXR1cm4gMDsKfQoKc3RhdGljIHZvaWQgKnNlbmRfY2xlYXJfcmVx
dWVzdHModm9pZCAqb3BhcXVlKQp7CglzdHJ1Y3Qgd29ya2VyX2FyZyAqYXJnID0gb3BhcXVlOwoJ
c3RydWN0IHNvY2thZGRyX25sIGFkZHIgPSB7IC5ubF9mYW1pbHkgPSBBRl9ORVRMSU5LIH07Cglz
dHJ1Y3QgdGltZXNwZWMgc3RhcnQsIG5vdzsKCXVuc2lnbmVkIGludCBzZXEgPSAxOwoJc3RydWN0
IHsKCQlzdHJ1Y3Qgbmxtc2doZHIgbmxoOwoJCXN0cnVjdCBnZW5sbXNnaGRyIGdlbmw7CgkJc3Ry
dWN0IG5sYXR0ciBpZmluZGV4X2F0dHI7CgkJdWludDMyX3QgaWZpbmRleDsKCQlzdHJ1Y3Qgbmxh
dHRyIHBhY2thZ2VfYXR0cjsKCQl1aW50MzJfdCBwYWNrYWdlX2lkOwoJCXN0cnVjdCBubGF0dHIg
bWFza19hdHRyOwoJCXVpbnQzMl90IGNoYW5uZWxfbWFzazsKCX0gcmVxOwoJc3RydWN0IGlvdmVj
IGlvdiA9IHsgLmlvdl9iYXNlID0gJnJlcSwgLmlvdl9sZW4gPSBzaXplb2YocmVxKSB9OwoJc3Ry
dWN0IG1zZ2hkciBtc2cgPSB7CgkJLm1zZ19uYW1lID0gJmFkZHIsCgkJLm1zZ19uYW1lbGVuID0g
c2l6ZW9mKGFkZHIpLAoJCS5tc2dfaW92ID0gJmlvdiwKCQkubXNnX2lvdmxlbiA9IDEsCgl9OwoJ
aW50IGZkID0gc29ja2V0KEFGX05FVExJTkssIFNPQ0tfUkFXIHwgU09DS19DTE9FWEVDLCBORVRM
SU5LX0dFTkVSSUMpOwoKCWlmIChmZCA8IDApCgkJcmV0dXJuIE5VTEw7CglpZiAoYmluZChmZCwg
KHN0cnVjdCBzb2NrYWRkciAqKSZhZGRyLCBzaXplb2YoYWRkcikpIDwgMCkgewoJCWNsb3NlKGZk
KTsKCQlyZXR1cm4gTlVMTDsKCX0KCgljbG9ja19nZXR0aW1lKENMT0NLX01PTk9UT05JQywgJnN0
YXJ0KTsKCWRvIHsKCQlyZXEgPSAodHlwZW9mKHJlcSkpIHsgMCB9OwoJCXJlcS5ubGgubmxtc2df
bGVuID0gc2l6ZW9mKHJlcSk7CgkJcmVxLm5saC5ubG1zZ190eXBlID0gYXJnLT5mYW1pbHk7CgkJ
cmVxLm5saC5ubG1zZ19mbGFncyA9IE5MTV9GX1JFUVVFU1Q7CgkJcmVxLm5saC5ubG1zZ19zZXEg
PSBzZXErKzsKCQlyZXEuZ2VubC5jbWQgPSAoc2VxICYgMSkgPyBOQ1NJX0NNRF9TRVRfSU5URVJG
QUNFIDoKCQkJTkNTSV9DTURfU0VUX0NIQU5ORUxfTUFTSzsKCQlyZXEuZ2VubC52ZXJzaW9uID0g
MDsKCQlyZXEuaWZpbmRleF9hdHRyLm5sYV90eXBlID0gTkNTSV9BVFRSX0lGSU5ERVg7CgkJcmVx
LmlmaW5kZXhfYXR0ci5ubGFfbGVuID0gTkxBX0hEUkxFTiArIHNpemVvZihyZXEuaWZpbmRleCk7
CgkJcmVxLmlmaW5kZXggPSBhcmctPmlmaW5kZXg7CgkJcmVxLnBhY2thZ2VfYXR0ci5ubGFfdHlw
ZSA9IE5DU0lfQVRUUl9QQUNLQUdFX0lEOwoJCXJlcS5wYWNrYWdlX2F0dHIubmxhX2xlbiA9IE5M
QV9IRFJMRU4gKyBzaXplb2YocmVxLnBhY2thZ2VfaWQpOwoJCXJlcS5wYWNrYWdlX2lkID0gMDsK
CQlyZXEubWFza19hdHRyLm5sYV90eXBlID0gTkNTSV9BVFRSX0NIQU5ORUxfTUFTSzsKCQlyZXEu
bWFza19hdHRyLm5sYV9sZW4gPSBOTEFfSERSTEVOICsgc2l6ZW9mKHJlcS5jaGFubmVsX21hc2sp
OwoJCXJlcS5jaGFubmVsX21hc2sgPSBVSU5UMzJfTUFYOwoJCWlmIChzZW5kbXNnKGZkLCAmbXNn
LCBNU0dfRE9OVFdBSVQpID49IDApCgkJCWF0b21pY19mZXRjaF9hZGRfZXhwbGljaXQoYXJnLT5z
ZW50LCAxLCBtZW1vcnlfb3JkZXJfcmVsYXhlZCk7CgkJY2xvY2tfZ2V0dGltZShDTE9DS19NT05P
VE9OSUMsICZub3cpOwoJfSB3aGlsZSAoKHVuc2lnbmVkIGludCkobm93LnR2X3NlYyAtIHN0YXJ0
LnR2X3NlYykgPCBhcmctPnNlY29uZHMpOwoKCWNsb3NlKGZkKTsKCXJldHVybiBOVUxMOwp9Cgpp
bnQgbWFpbihpbnQgYXJnYywgY2hhciAqKmFyZ3YpCnsKCXB0aHJlYWRfdCB0aHJlYWRzW0RFRkFV
TFRfVEhSRUFEU107CglzdHJ1Y3Qgd29ya2VyX2FyZyBhcmdzW0RFRkFVTFRfVEhSRUFEU107Cglf
QXRvbWljIHVuc2lnbmVkIGxvbmcgc2VudCA9IDA7Cgl1bnNpZ25lZCBpbnQgbnRocmVhZHMgPSBE
RUZBVUxUX1RIUkVBRFMsIHNlY29uZHMgPSBERUZBVUxUX1NFQ09ORFM7Cgl1aW50MzJfdCBpZmlu
ZGV4OwoJdWludDE2X3QgZmFtaWx5OwoJaW50IGksIHRyaWdnZXI7CgoJaWYgKGFyZ2MgPiAxKQoJ
CW50aHJlYWRzID0gc3RydG91bChhcmd2WzFdLCBOVUxMLCAwKTsKCWlmIChhcmdjID4gMikKCQlz
ZWNvbmRzID0gc3RydG91bChhcmd2WzJdLCBOVUxMLCAwKTsKCWlmICghbnRocmVhZHMgfHwgbnRo
cmVhZHMgPiBERUZBVUxUX1RIUkVBRFMpIHsKCQlmcHJpbnRmKHN0ZGVyciwgInRocmVhZHMgbXVz
dCBiZSBpbiAxLi4lZFxuIiwgREVGQVVMVF9USFJFQURTKTsKCQlyZXR1cm4gMjsKCX0KCWlmaW5k
ZXggPSBpZl9uYW1ldG9pbmRleCgibmNzaXRlc3QwIik7CglpZiAoIWlmaW5kZXgpIHsKCQlwZXJy
b3IoImlmX25hbWV0b2luZGV4KG5jc2l0ZXN0MCkiKTsKCQlyZXR1cm4gMTsKCX0KCWZhbWlseSA9
IGdldF9mYW1pbHlfaWQoKTsKCWlmICghZmFtaWx5KQoJCXJldHVybiAxOwoJcHJpbnRmKCJOQ1NJ
IFJDVSBsaWZldGltZSByYWNlOiBpZmluZGV4PSV1IGZhbWlseT0ldSB0aHJlYWRzPSV1IHNlY29u
ZHM9JXVcbiIsCgkgICAgICAgaWZpbmRleCwgZmFtaWx5LCBudGhyZWFkcywgc2Vjb25kcyk7CgoJ
bWtkaXIoIi9zeXMva2VybmVsL2RlYnVnIiwgMDc1NSk7CglpZiAobW91bnQoImRlYnVnZnMiLCAi
L3N5cy9rZXJuZWwvZGVidWciLCAiZGVidWdmcyIsIDAsIE5VTEwpIDwgMCAmJgoJICAgIGVycm5v
ICE9IEVCVVNZKQoJCXBlcnJvcigibW91bnQgZGVidWdmcyIpOwoJdHJpZ2dlciA9IG9wZW4oIi9z
eXMva2VybmVsL2RlYnVnL25jc2lfcmN1X3JhY2UvcnVuIiwgT19XUk9OTFkgfCBPX0NMT0VYRUMp
OwoJaWYgKHRyaWdnZXIgPCAwKSB7CgkJcGVycm9yKCJvcGVuIGZpeHR1cmUgdHJpZ2dlciIpOwoJ
CXJldHVybiAxOwoJfQoJaWYgKHdyaXRlKHRyaWdnZXIsICIxIiwgMSkgIT0gMSkgewoJCXBlcnJv
cigic3RhcnQgZml4dHVyZSByYWNlIik7CgkJY2xvc2UodHJpZ2dlcik7CgkJcmV0dXJuIDE7Cgl9
CgljbG9zZSh0cmlnZ2VyKTsKCXVzbGVlcCgxMDAwMDApOwoKCWZvciAoaSA9IDA7IGkgPCBudGhy
ZWFkczsgaSsrKSB7CgkJYXJnc1tpXSA9IChzdHJ1Y3Qgd29ya2VyX2FyZykgewoJCQkuZmFtaWx5
ID0gZmFtaWx5LAoJCQkuaWZpbmRleCA9IGlmaW5kZXgsCgkJCS5zZWNvbmRzID0gc2Vjb25kcywK
CQkJLnNlbnQgPSAmc2VudCwKCQl9OwoJCWlmIChwdGhyZWFkX2NyZWF0ZSgmdGhyZWFkc1tpXSwg
TlVMTCwgc2VuZF9jbGVhcl9yZXF1ZXN0cywKCQkJCSAgICZhcmdzW2ldKSkgewoJCQlwZXJyb3Io
InB0aHJlYWRfY3JlYXRlIik7CgkJCXJldHVybiAxOwoJCX0KCX0KCWZvciAoaSA9IDA7IGkgPCBu
dGhyZWFkczsgaSsrKQoJCXB0aHJlYWRfam9pbih0aHJlYWRzW2ldLCBOVUxMKTsKCgl0cmlnZ2Vy
ID0gb3BlbigiL3N5cy9rZXJuZWwvZGVidWcvbmNzaV9yY3VfcmFjZS9ydW4iLCBPX1dST05MWSB8
IE9fQ0xPRVhFQyk7CglpZiAodHJpZ2dlciA+PSAwKSB7CgkJd3JpdGUodHJpZ2dlciwgIjAiLCAx
KTsKCQljbG9zZSh0cmlnZ2VyKTsKCX0KCXByaW50ZigiQ29tcGxldGVkICVsdSBOQ1NJIGNsZWFy
IHJlcXVlc3RzXG4iLAoJICAgICAgIGF0b21pY19sb2FkX2V4cGxpY2l0KCZzZW50LCBtZW1vcnlf
b3JkZXJfcmVsYXhlZCkpOwoJcmV0dXJuIDA7Cn0K
--0000000000006544db066241c149--
