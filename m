Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797829897;
	b=P5HPjVcXflAv9V30HmlqyPhTcHz+QxkK89mtXDepInlQNuPEJnLi4exSs7gdoLaC0Z7C
	 DsBbWRuVeTt24naVgd5YhFZFSppCeYaRGRrRSeIOmM+3vohJVfGLYPk7DDfdJK4t4WMvK
	 FDXTDxbVlhrM/PdfSe1UIOZ+5fGu3E+Z39ssMS5UQp6k1rrTfWlhLYID699iXmeaCJFET
	 swAJwH2sC0OyFH+64733OBoDhjSEz6K6Mi+Q6xfo8SlvVqG9iIjJnrwL+xfGonGNarpWL
	 56caRu/IBw9OHOAHsd3nM8xcwe9nU9Kp1zOkA4gLB3UrmlhH5WSwY/Dq62yUV9ckieQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797829897;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=yNkLK1wGW8o2einEvUKS+ALsN200k7ukCaE30Pdm3PY=;
	b=B5vwCQzlwzYw9Fuj3aStJxpo+AfbjT89JY3XFqmm+6BvHsd3L1+lPPu9WgPbQvBJxUVV
	 Ky0syO8DoH2AnGmzZEAjXcYGjNcXWg0oYLRHJkLKU99BpgjnoyqFszVi1T/3SLiewzQEW
	 ZJmmEYYtTDXsRJ3wD8NwNv5CaCTCv4tdc2rV4k7aG3C9csY6BNnT37OStN8Y5FFB5COpy
	 L9iVIrGKUiQXRJr8C7OXJEuBqD0Lzgzjaq4oVGy4D7PpRYk0G9oXO3r1fpGrJ3cIBGTfx
	 M/X4iAfv5BvegHUmxNiMLTGx+aTxOsEn7sxFM9kPFQ70UQO0NWbRjhGgzoLOoPuCikQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.210.70
Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com [209.85.210.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90F6F606A333
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 05:11:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90F6F606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-ot1-f70.google.com with SMTP id 46e09a7af769-86656b46b0cso611617a34.3
        for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 21:11:37 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797829896; x=1798434696;
        h=content-type:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=yNkLK1wGW8o2einEvUKS+ALsN200k7ukCaE30Pdm3PY=;
        b=sa2yAKbmF2mN+FNQ0UvxLqfVk6vgHvV7nQ/QQ+w2VhS2hhULOQE0KwTm+qA30F1bvA
         3FUNTWeRL/56CkaMFMTVpY10oumhtGa4d1WwCd8NVqcdha4jLLCCvyqCnZvu1jOcZ1p9
         b9UjzynIHvOZC81kVHR4e19bY4MwC9uKCLCG/7jXfDKQpTsDBFLJWKj+t2toQ6stYnWC
         rXhPwaCvBsOdPgkJfkaIKBYR1Hi3rMlSYAcmRQkfRIuNx8Or90Hpe60lgBGQvhl7l7x2
         CoF2mPvJhGyiPYHdq0oyTJ8aIjoTUMkthE7jlZER2emEaoJ16snssjgWuCjlNH9SZOyA
         NEYg==
X-Forwarded-Encrypted: i=1; AL+hErH7tGnvCXdfEjl2C/hIVX6JYyKk7wjwwZu0bd5Hlga9aq+0NP80rLOK2MERCrV0h9XPpxZ4ufg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGVne/cETuSZMHOQSvhTSWUzx6duwK4LxSwsXpqyDy+pl77XExI
	e5l46JlE23RUzDV8pz396ZQKUvaT0bxDVVDkpAbIzxmHODdAQ+wMjk8WckwFbgOCiaxtCj/0wW3
	mfBETfy+9QUtt2HJNeCHT862xIYr+npQ+VbyQPUy7Xt0buUhiwwxpLVGNVFY=
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:2207:b0:57f:8573:1da2 with SMTP id
 5614622812f47-5856877ab50mr5001810b6e.1.1797829896492; Sun, 20 Dec 2026
 21:11:36 -0800 (PST)
Date: Sun, 20 Dec 2026 21:11:36 -0800
In-Reply-To: <6ab386e1.e8212013.2d060.0006.GAE@google.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b28b508.730ae3bf.1c51ce.0015.GAE@google.com>
Subject: Re: [syzbot] [wireless?] BUG: workqueue lockup in reg_todo
From: syzbot <syzbot+b733a65a200ab7aa2cbe@syzkaller.appspotmail.com>
To: davem@davemloft.net, edumazet@google.com, horms@kernel.org, 
	johannes@sipsolutions.net, kuba@kernel.org, linux-kernel@vger.kernel.org, 
	linux-wireless@vger.kernel.org, netdev@vger.kernel.org, pabeni@redhat.com, 
	syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

syzbot has found a reproducer for the following issue on:

HEAD commit:    9c9253b2eda8 Merge branch 'for-next/core' into for-kernelci
git tree:       https://git.kernel.org/pub/scm/linux/kernel/git/arm64/linux.git
console output: https://syzkaller.appspot.com/x/log.txt?x=111081ff980000
kernel config:  https://syzkaller.appspot.com/x/.config?x=17a56a55036ef4ac
dashboard link: https://syzkaller.appspot.com/bug?extid=b733a65a200ab7aa2cbe
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
userspace arch: arm64
C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=11331f9b580000

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+b733a65a200ab7aa2cbe@syzkaller.appspotmail.com

bridge0: received packet on bridge_slave_0 with own address as source address (addr:e6:e4:ec:fd:46:44, vlan:0)
bridge0: received packet on bridge_slave_0 with own address as source address (addr:e6:e4:ec:fd:46:44, vlan:0)
BUG: workqueue lockup - pool cpus=0 node=0 flags=0x0 nice=0 stuck for 30s!
Showing busy workqueues and worker pools:
workqueue events: flags=0x100
  pwq 2: cpus=0 node=0 flags=0x0 nice=0 active=6 refcnt=7
    in-flight: 4885:reg_todo for 30s
    pending: 2*nsim_dev_hwstats_traffic_work, psi_avgs_work, vmstat_shepherd, drm_fb_helper_damage_work
workqueue events_unbound: flags=0x2
  pwq 8: cpus=0-1 flags=0x4 nice=0 active=4 refcnt=5
    in-flight: 1807:toggle_allocation_gate for 6s ,13:nsim_dev_trap_report_work for 9s
    pending: nsim_dev_trap_report_work, flush_memcg_stats_dwork
workqueue events_power_efficient: flags=0x82
  pwq 8: cpus=0-1 flags=0x4 nice=0 active=2 refcnt=3
    in-flight: 50:gc_worker for 30s
    pending: fb_flashcursor
workqueue events_dfl_long: flags=0x2
  pwq 8: cpus=0-1 flags=0x4 nice=0 active=2 refcnt=3
    pending: 2*defense_work_handler
workqueue mm_percpu_wq: flags=0x108
  pwq 2: cpus=0 node=0 flags=0x0 nice=0 active=1 refcnt=2
    pending: vmstat_update
workqueue writeback: flags=0x4a
  pwq 8: cpus=0-1 flags=0x4 nice=0 active=1 refcnt=2
    in-flight: 911:wb_workfn for 91s
workqueue mld: flags=0x40108
  pwq 2: cpus=0 node=0 flags=0x0 nice=0 active=1 refcnt=3
    pending: mld_dad_work
    inactive: mld_dad_work
workqueue bat_events: flags=0x6000a
  pwq 8: cpus=0-1 flags=0x4 nice=0 active=1 refcnt=8
    in-flight: 1764:batadv_tt_purge for 16s
    inactive: batadv_mcast_mla_update, batadv_purge_orig, batadv_dat_purge, batadv_bla_periodic_work
pool 2: cpus=0 node=0 flags=0x0 nice=0 hung=30s workers=6 idle: 1163 10 1194 4886 11
pool 8: cpus=0-1 flags=0x4 nice=0 hung=2s workers=9 idle: 1179 42 14 61
Showing backtraces of busy workers in stalled worker pools:
pool 2:
task:kworker/0:4     state:R  running task     stack:0     pid:4885  tgid:4885  ppid:2      task_flags:0x4208060 flags:0x00000010
Workqueue: events reg_todo
Call trace:
 __switch_to+0x2b4/0x6e4 arch/arm64/kernel/process.c:792 (T)
 context_switch kernel/sched/core.c:5615 [inline]
 __schedule+0x13a0/0x2bd4 kernel/sched/core.c:7437
 preempt_schedule_common+0xd4/0x190 kernel/sched/core.c:7616
 preempt_schedule+0x60/0x78 kernel/sched/core.c:7640
 __local_bh_enable_ip+0x16c/0x234 kernel/softirq.c:480
 local_bh_enable include/linux/bottom_half.h:33 [inline]
 __alloc_skb+0x1c8/0x610 net/core/skbuff.c:700
 alloc_skb include/linux/skbuff.h:1391 [inline]
 alloc_uevent_skb+0x78/0x1ec lib/kobject_uevent.c:289
 uevent_net_broadcast_untagged lib/kobject_uevent.c:326 [inline]
 kobject_uevent_net_broadcast+0x2d4/0x53c lib/kobject_uevent.c:410
 kobject_uevent_env+0x518/0x944 lib/kobject_uevent.c:611
 call_crda net/wireless/reg.c:575 [inline]
 reg_query_database+0x2b8/0x514 net/wireless/reg.c:1131
 reg_process_hint_core net/wireless/reg.c:2747 [inline]
 reg_process_hint+0x1b8/0x9d4 net/wireless/reg.c:3094
 reg_process_pending_hints net/wireless/reg.c:3187 [inline]
 reg_todo+0x1cc/0x848 net/wireless/reg.c:3278
 process_one_work kernel/workqueue.c:3497 [inline]
 process_scheduled_works+0x928/0x125c kernel/workqueue.c:3580
 worker_thread+0x798/0xbd0 kernel/workqueue.c:3661
 kthread+0x304/0x3d4 kernel/kthread.c:436
 ret_from_fork+0x10/0x20 arch/arm64/kernel/entry.S:854
net_ratelimit: 156056 callbacks suppressed
bridge0: received packet on veth0_to_bridge with own address as source address (addr:aa:aa:aa:aa:aa:0c, vlan:0)
