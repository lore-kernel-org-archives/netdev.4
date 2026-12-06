Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796566213;
	b=Efhj/HwsGjrYw12uxlqwZGhc7llfhIiWzqntbYJKX+YHPn89paZmH31XqwLmZ6gpyO1c
	 zARH4Jml8TANZPxG4oy+Rp95lI/UXf2djEzF+kKW6ntYUwvURoUx2+ut3TUoZsN5MIoOT
	 ppqx65piH/vr/voMwpnvSRWjRNTOedroyFZ9O2bLYZGOrMw5y6615X31XLaicCN57SfiD
	 S/6Zo1aI2Rqy1YWo1jiINGk/hM05SItJCuWBa+BlBHgo+wrzlaZZe8spp6CDeeAsZjoMm
	 49M87fLnYvXL/QAy41Wbyt6bPGcBZni+8BfSXAv4P7IgmfKrz4z7TEt7sSxq2njfKXg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796566213;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=iq9sBRn4unbgSpbRDdz97MefPds3rVja6GQm3yLGKBY=;
	b=KzKf8mEbs7an6ALObidfaGroVguK5ojCnu+yhcNcTcrfqPdJ7Wf+C6zmkES5xqcFcfB5
	 gEoO+Tc5kW+OcXZpq5YqlTCSUM7Pr0qdnOoRNJv72lcNNc51mJjT82hKOGUROXqTG8Eot
	 80iW5EzTUVoH1qWhjDx1dOsJBFh17UN6BkL+03OshpZIzDGKGP/RKWtk6rm2TxBBY4ZpW
	 FH+u35jTHTwzlIWI+4uBI9HmXWQPXCGGjYA14LSbDib8IMnHzXc+ftqnODcmUoJhEufwI
	 3cZyCVI+hW9dnQbZunEFjBh8hioToh9TQxDnGRezCUXcWvq3BhczICe2gRLgkfCABLg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cG1BcSPF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1374A606A321
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 14:10:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1374A606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cG1BcSPF
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c55429585ecso112910466b.3
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 06:10:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796566211; cv=none;
        d=google.com; s=arc-20260327;
        b=Kzco7/zYWqUKXYMEup32JF5aT2DngT+ssEPrOr/QggtC29uWbplmh/DAoV4ILNgVlH
         RDAlhzjOBAZbr7I+fU9Exo5S6Ozt5xl3I6c4O0HPtqJwdsgRbxj8x1rWHOfYCrxwpc+a
         D7Z/aG/XmLED39q0aMDrYCpss9lmfmUP+UE0kbYCDQuA71BSX+pAy3yjZxxx64zB+qzs
         ba8gCEAWo4urjgmT/zGNtSc7VUsiOEJtNvSXgq9qMVYDPT8/BZA7KtqRU7UC9DJAqTRr
         JEAzivxk6YXRMBkuJlPYBdSJSwWOsHjWA8ElAtYFGwATRaSEfVM4CIJm4/NjNlJCJAZZ
         l6aQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=iq9sBRn4unbgSpbRDdz97MefPds3rVja6GQm3yLGKBY=;
        fh=3Bk3bGiLLebKgv1hCjfxcLyI7wBW0EOPYECCmDZP+RI=;
        b=J61ZKrkmkvTKBorRFs8zDYz7vIta+QuT6DgVfJxjBeDR5gWp0Kww0mjg3LqLCmzLXE
         jyIlZPWuSEWd9AJ6tnSz9u24Z9Rj8T/VdAxzniZB3iVz8Ijgs2QwiDJMNg0yyR0CFkeQ
         CtGWyhgLvzC/tgeq9eyMfkajoNgYjNGjHuKB4ePyFFJMjuvFOeG0TW8PxSNABDGdXXGX
         nER6ggVS96bvgC4SUelkG85dVWnbwXMa5TaaUrp/diz6pUewOwYqZF6sxbfFewiaaIkV
         Jz+eu6iJRCY2i5F0E9qm9ylilRFWtAH6vETf3zDb/Uo8OB8IOfT7HGJbbrCZEI4vyNnW
         Hq4w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796566211; x=1797171011; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iq9sBRn4unbgSpbRDdz97MefPds3rVja6GQm3yLGKBY=;
        b=cG1BcSPF9fAhg2/CHPO2S2i11tHvFmqjiIft43wP32wkBULG+dKKP8LPwREMMoc9Ji
         Z/qUclHUqkVYxH7s1YERNS3UPxpFsctzsvJeFT/llNj1SzDRdmJ4wOa76CojU+kLJY9q
         SDvzqBWk8MLA59UOxsEoeghC5DNpO7TkVcRKB+0u7LIdUGdbto4ALTPvqfERdVhn9w1V
         xduFrFhKV820qZBA0yfpskSD5oWaCmvAA07bOXy0CcSfTJdYfPjW3xOmWjmLZajkraSz
         YXnn1Wc7Pw1XGEdrkaibSy2bcuXQC+NUEpObb2/ie14mhgQEVDqVtX7bM6s+P6Y97ct4
         mhjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796566211; x=1797171011;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=iq9sBRn4unbgSpbRDdz97MefPds3rVja6GQm3yLGKBY=;
        b=LkVOkpcU4XuHV+FU/75xEbp4rFJAAtFSzVm34y02LlBiU/jrwInNZ3vhy98TDEIR3O
         shb4XulCiRQJmvPpxZruYaueHaSJlYsR8BNLBr/DPefsqrGxjZZejFqq6aFPpstwvlwt
         fddBvD9yPYOeA5JC5jkd5jg2d274I6N+l1mjnCnTrV5sUuUex/ZY5XhqgXpzndo/+oBX
         jFuvDVZBXkA3P3k+1NmRhQT7Rd0ajSb0l6cEd2GPySOtaJPHEiuACvmnw4XqkuMiWV/m
         c56dgyeQZFgZKX+NdquKsqNCWPXvL5vpm2IDaCl6tJpN6g5eTgvjV1gjfIrzh2umqbwu
         ZeQQ==
X-Forwarded-Encrypted: i=1; AL+hErG8MV0pu0M6cF+o8MpPy4ngKAcmLRc7Jkf+36DUaCsgRv/RQF/WI8DuIMLLRzsFWWxjgAeaF8A=@vger.kernel.org
X-Gm-Message-State: AB4q+uGBycvUrqhVpbaooSVNOa8hTSV3p+qx9U7RGwTUuUBqRXX2lMI7
	XZMkOeiaFHDoP9zvCN1E1FL+R89NpLfWdK7voDbM9L34y5H8cAl2cbHbCUp46zRM6zUJVs14zdg
	TXfcUm9n1tV8qqZiVQgRMD1oaH+8rCeI=
X-Gm-Gg: AZFdTZccx2VcrZhaBGPrWC8WB8qVvtsoThxSjrEb153EjdnUFh0B8p83L/9FjdTn4Il
	kXg0yTsGr3cSWk0PeZdQuUoaCyYBpxg9XEpKCQScR+roROclcwyJyb3L90JGhcB0s26EL3+pGz5
	VEkqfBuorM1+M4YxCvUZNhbquhY1I/CjLx7DtXZanSOdIq0MLxmWza4Ge5bfRRdqmMxtccMP74a
	LTjOVN1wk387JXXNeh5Bjy1ftN2PsDwUiz1pstWwCfbrMi5MZN6C8Alvx4r1UWYS+psKuCul7HN
	TcFUHqNYTsdej4gi3AT+Mic46ttC5dt3vQ6zwqwNhwF4wsncj77J7oPmjBpufIfBrV/uusnPK2Q
	wzKo57DDRaDQDH0EGFrrVs4m2ebCSnk4Dp3rieA==
X-Received: by 2002:a17:907:3e91:b0:c46:7645:861 with SMTP id
 a640c23a62f3a-c5261ecb321mr474076166b.7.1796566211008; Sun, 06 Dec 2026
 06:10:11 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Jiaming Zhang <r772577952@gmail.com>
Date: Sun, 6 Dec 2026 22:09:34 +0800
X-Gm-Features: Aa3M54qVFrSTWBq9fCEkXkCEjsCeiU_bg9-VTktuaGU4WdyqgaXeypJc_Txmotw
Message-ID: <CANypQFb9VpwKA2ipZ32fddoehVvn5fBKqMYGOwXPjNQ7j3N_RA@mail.gmail.com>
Subject: [Linux Kernel Bug] INFO: task hung in ops_undo_list
To: Jakub Kicinski <kuba@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, netdev@vger.kernel.org
Cc: Simon Horman <horms@kernel.org>, Kuniyuki Iwashima <kuniyu@google.com>, linux-kernel@vger.kernel.org, 
	Jiaming Zhang <r772577952@gmail.com>
Content-Type: text/plain; charset="UTF-8"

Hi Linux kernel developers and maintainers,

We are writing to report a hung-task issue in the netdevsim driver,
reproducible on the latest version of Linux (v7.4-rc5, commit
fe6ff8d5d675) and net-next main branch (commit 76c4fde24582).

It is triggered by a privileged process (requiring root write access to
sysfs) creating a netdevsim device with an oversized queue count and
chaining ethtool channel updates while a concurrent network namespace
exits.  Below is the kernel report:

INFO: task kworker/u8:0:13 blocked for more than 143 seconds.
      Not tainted 7.4.0-rc5 #78
task:kworker/u8:0    state:D stack:25416 pid:13    tgid:13    ppid:2
   task_flags:0x4208060 flags:0x00080000
Workqueue: netns cleanup_net
Call Trace:
 <TASK>
 context_switch kernel/sched/core.c:5615 [inline]
 __schedule+0x17c5/0x5b30 kernel/sched/core.c:7437
 __schedule_loop kernel/sched/core.c:7514 [inline]
 schedule+0x165/0x2b0 kernel/sched/core.c:7529
 schedule_preempt_disabled+0x13/0x30 kernel/sched/core.c:7586
 __mutex_lock_common kernel/locking/mutex.c:726 [inline]
 __mutex_lock+0x814/0x1680 kernel/locking/mutex.c:821
 ops_exit_rtnl_list net/core/net_namespace.c:173 [inline]
 ops_undo_list+0x2a4/0x990 net/core/net_namespace.c:249
 cleanup_net+0x55e/0x7e0 net/core/net_namespace.c:713
 process_one_work kernel/workqueue.c:3497 [inline]
 process_scheduled_works+0xca5/0x1900 kernel/workqueue.c:3580
 worker_thread+0x8a3/0xda0 kernel/workqueue.c:3661
 kthread+0x38c/0x480 kernel/kthread.c:436
 ret_from_fork+0x509/0xb70 arch/x86/kernel/process.c:158
 ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245
 </TASK>

Showing all locks held in the system:
locks held by kworker/u8:0/13: 4, last CPU#0:
 #2: ffffffff8fc23788 (pernet_ops_rwsem){++++}-{4:4}, at:
cleanup_net+0xed/0x7e0 net/core/net_namespace.c:684
 #3: ffffffff8fc32360 (rtnl_mutex){+.+.}-{4:4}, at: ops_exit_rtnl_list
net/core/net_namespace.c:173 [inline]
 #3: ffffffff8fc32360 (rtnl_mutex){+.+.}-{4:4}, at:
ops_undo_list+0x2a4/0x990 net/core/net_namespace.c:249
locks held by repro.out/75048: 5, on CPU#1:
 #0: ffffffff8fc32360 (rtnl_mutex){+.+.}-{4:4}, at: __dev_ethtool
net/ethtool/ioctl.c:3637 [inline]
 #0: ffffffff8fc32360 (rtnl_mutex){+.+.}-{4:4}, at:
dev_ethtool+0x38d/0x2870 net/ethtool/ioctl.c:3680
 #1: ffff888054bf8e98 (&dev->lock){+.+.}-{4:4}, at: netdev_lock
include/linux/netdevice.h:2885 [inline]
 #1: ffff888054bf8e98 (&dev->lock){+.+.}-{4:4}, at: netdev_lock_ops
include/net/netdev_lock.h:42 [inline]
 #1: ffff888054bf8e98 (&dev->lock){+.+.}-{4:4}, at: __dev_ethtool
net/ethtool/ioctl.c:3638 [inline]
 #1: ffff888054bf8e98 (&dev->lock){+.+.}-{4:4}, at:
dev_ethtool+0x46e/0x2870 net/ethtool/ioctl.c:3680
 #2: ffff88801bebc2a0 (&root->kernfs_supers_rwsem){++++}-{4:4}, at:
kernfs_remove_by_name_ns+0x3f/0x140 fs/kernfs/dir.c:1790
 #3: ffff88801bebc180 (&root->kernfs_rwsem){++++}-{4:4}, at:
kernfs_remove_by_name_ns+0x4e/0x140 fs/kernfs/dir.c:1791

Following is the root cause analysis for this issue.  Note that the
analysis was performed with the assistance of an LLM, and we have tried
our best to ensure its accuracy.

The hung-task report triggers because the network-namespace cleanup
worker sleeps uninterruptibly in ops_exit_rtnl_list() waiting for
rtnl_mutex, the global routing netlink lock.  Meanwhile, concurrent
ethtool channel updates on a netdevsim device hold rtnl_mutex while
tearing down and recreating thousands of sysfs queue entries.

Since commit d4861fc6be58 ("netdevsim: Add multi-queue support"),
new_device_store() parses "id port_count num_queues" from sysfs, but
checks only that id does not exceed INT_MAX.  Unlike rtnl_create_link(),
which caps transmit and receive queue counts, netdevsim leaves both
port_count and num_queues unbounded.

When userspace creates a device with tens of thousands of queues, both
initial device registration and subsequent channel-count changes in
nsim_set_channels() run under rtnl_mutex.  Each change adds or removes
every transmit and receive queue kobject in sysfs without releasing the
lock.

Queuing repeated channel updates keeps rtnl_mutex busy for minutes at a
time, exceeding the default hung-task timeout.  Similarly, an unbounded
port_count loops in nsim_dev_port_add_all() creating arbitrarily many
ports under bus and devlink locks.

As a result, concurrent callers waiting on rtnl_mutex, including network
namespace teardown in cleanup_net() and routine netlink queries, block
in uninterruptible sleep and trigger hung-task warnings.

To fix this issue, we can bound port_count and num_queues in
new_device_store(), matching rtnl_create_link()'s queue limit while
still allowing zero ports as used by devlink trap selftests:

diff --git a/drivers/net/netdevsim/bus.c b/drivers/net/netdevsim/bus.c
index b792ee10b1c1..39bcca0cd2b9 100644
--- a/drivers/net/netdevsim/bus.c
+++ b/drivers/net/netdevsim/bus.c
@@ -175,6 +175,14 @@ new_device_store(const struct bus_type *bus,
const char *buf, size_t count)
  pr_err("Value of \"id\" is too big.\n");
  return -EINVAL;
  }
+ if (port_count > NSIM_BUS_DEV_MAX_PORTS) {
+ pr_err("Value of \"port_count\" is too big.\n");
+ return -EINVAL;
+ }
+ if (num_queues < 1 || num_queues > NSIM_BUS_DEV_MAX_QUEUES) {
+ pr_err("Value of \"num_queues\" is out of range.\n");
+ return -EINVAL;
+ }
  break;
  default:
  pr_err("Format for adding new device is \"id port_count num_queues\"
(uint uint uint).\n");
diff --git a/drivers/net/netdevsim/netdevsim.h
b/drivers/net/netdevsim/netdevsim.h
index fd5599cd3bb9..550681106290 100644
--- a/drivers/net/netdevsim/netdevsim.h
+++ b/drivers/net/netdevsim/netdevsim.h
@@ -474,6 +474,8 @@ int nsim_setup_tc(struct net_device *dev, enum
tc_setup_type type,
   void *type_data);

 #define NSIM_BUS_DEV_MAX_VFS 4
+#define NSIM_BUS_DEV_MAX_PORTS 256
+#define NSIM_BUS_DEV_MAX_QUEUES 4096
 struct nsim_bus_dev {
  struct device dev;
  struct list_head list;

The kernel console output, kernel config, and C reproducer are available
on Google Drive:
https://drive.google.com/drive/folders/1t9TmsbYgzzb9RASQZ3KT2HfbmUXb39kY?usp=sharing

Best regards,
Jiaming Zhang
