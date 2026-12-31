Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.222
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798706912;
	b=Rvym588IhpiLdEWTOI340ZpycnpXcACmA+DZKRdW3Y0ER67dTMuUmEWgQl/U8U6wC932
	 aEzvJRR7U0Y8jdtm2Gj5SifkWL9S/21px5E2tJnIZn0l1lZYFZHa++jjEDA45QN2iPG2t
	 pBib7Y6JLPmKXgtv8J8f0VGGq/YLutU62fVAd56uB4EMfIjIL6Kl4vu+pHBE+TO/zp4rv
	 LUMj5kydrBEVvwv6hpq01icxaTewm1HjZrTtjzDjuUfUPWrJgOHjF60XecD5kNvNNXSpE
	 qUoc/1CtOK7IwtPQ6dE3fK+CVdGlfDxkey7xEbWXMUHYKbkFY4qMgWYxv6xYi7f0tbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798706912;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=8ymUUorxQpVhtmiU9jUkPu6LfAjOAqrJiqv1SAuXFS4=;
	b=bEThzQ0DI9NVNmYwS3ZQBwZRB4OaMwExVBXhI9hjO4YfTMLMEdTR6/X3MFcIoVz7xdjv
	 FlB4Q6Oc3YiOc3P2g11GN0q3q/ainmQxYlk/Vs7/Jw2wx2gKBwqx0V/5RlkSneE3c6Phs
	 wF8KSEy8fZ58OXA8mf2lv5/7AWok6NUyIylNgcNjInCxzEtlk7fnp7tc6nLNE0SLxQv77
	 UYE3bQ3Nxvyj/Bc4lhNtmVzyWtnT8HO6Ij1cvgXjkabnvraa9ZJwxxPZHAq3Xws/xVJxX
	 kHdAThke3RqahdW4LVZ2sIjrOLgCIk7GeaVYUy+A392+DxEx617oXA6GQuesl7LL+AQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=HvxEp+uQ;
	arc=none smtp.remote-ip=113.46.200.222
Received: from canpmsgout07.his.huawei.com (canpmsgout07.his.huawei.com [113.46.200.222])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E80FF606A683
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 08:48:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E80FF606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=HvxEp+uQ
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=8ymUUorxQpVhtmiU9jUkPu6LfAjOAqrJiqv1SAuXFS4=;
	b=HvxEp+uQrgg2ON8o1nVK5kQkQ/yqj+lZmgFG7HQ8WMaxSKXq+MT1ks+5VVvO4a3a1pEBAoimm
	wkDiirob93LsV3B5j/kdwFRcJTPa9kd77AHYZ0d3S/wxPO8NTHRMHDP4vn5TIc1/TQyL7nl8XwI
	PelvJPbjUY5R2bSEWY6WMEU=
Received: from mail.maildlp.com (unknown [172.19.162.92])
	by canpmsgout07.his.huawei.com (SkyGuard) with ESMTPS id 4k0LCL63T7zLlSk;
	Thu, 31 Dec 2026 16:46:38 +0800 (CST)
Received: from kwepemk100014.china.huawei.com (unknown [7.202.194.62])
	by mail.maildlp.com (Postfix) with ESMTPS id EA96E4059E;
	Thu, 31 Dec 2026 16:48:26 +0800 (CST)
Received: from huawei.com (10.50.85.128) by kwepemk100014.china.huawei.com
 (7.202.194.62) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 31 Dec
 2026 16:48:26 +0800
From: Yue Haibing <yuehaibing@huawei.com>
To: <dsahern@kernel.org>, <idosch@nvidia.com>, <davem@davemloft.net>,
	<edumazet@kernel.org>, <kuba@kernel.org>, <pabeni@redhat.com>,
	<willemb@google.com>, <horms@kernel.org>, <petrm@nvidia.com>
CC: <netdev@vger.kernel.org>, <yuehaibing@huawei.com>
Subject: [PATCH net] nexthop: cancel resilient upkeep during nexthop replacement
Date: Thu, 31 Dec 2026 17:12:30 +0800
Message-ID: <20261231091230.473119-1-yuehaibing@huawei.com>
X-Mailer: git-send-email 2.34.1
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
Content-Type: text/plain
X-ClientProxiedBy: kwepems100001.china.huawei.com (7.221.188.238) To
 kwepemk100014.china.huawei.com (7.202.194.62)

replace_nexthop_single() swaps the old and new nh_info pointers, and its
caller replace_nexthop() then drops the temporary nexthop object through
call_rcu_hurry(), but unlike group replacement it does not cancel the
resilient group upkeep delayed work:

  nh_res_table_upkeep_dw()             /* events_power_efficient */
    -> nh_res_table_upkeep()
       -> nh_res_bucket_migrate()
          -> call_nexthop_res_bucket_notifiers()
             oldi = old_nh->nh_info     /* no RTNL, no RCU read lock */
             newi = new_nh->nh_info
             -> nh_notifier_res_bucket_info_init()
                -> kzalloc_obj(GFP_KERNEL)        /* may sleep */
                -> __nh_notifier_single_info_init(oldi/newi)

  rtm_new_nexthop(NLM_F_REPLACE)
    -> replace_nexthop()
       -> replace_nexthop_single()
          rcu_assign_pointer(old->nh_info, newi)
          rcu_assign_pointer(new->nh_info, oldi)
          ... replace_nexthop_single_notify_res() ...
       if (!err) {
          -> nh_rt_cache_flush(net, old, new)
          -> __remove_nexthop(net, new, NULL)
          -> nexthop_put(new)
             -> call_rcu_hurry(&new->rcu, nexthop_free_rcu)
                -> nexthop_free_single(new)
                   /* nhi = rcu_dereference_raw(new->nh_info) == oldi */
                   -> kfree(oldi)
       }

If the upkeep worker sleeps in kzalloc_obj() after loading oldi, the
concurrent replace and RCU callback can free oldi, causing a
slab-use-after-free:

  BUG: KASAN: slab-use-after-free in __call_nexthop_res_bucket_notifiers
  Read of size 8 at offset 32 in kmalloc-192
  Workqueue: events_power_efficient nh_res_table_upkeep_dw
  Call Trace:
   dump_stack_lvl (lib/dump_stack.c:94 lib/dump_stack.c:120)
   print_report (mm/kasan/report.c:378 mm/kasan/report.c:482)
   kasan_report (mm/kasan/report.c:595)
   __call_nexthop_res_bucket_notifiers (net/ipv4/nexthop.c:101 net/ipv4/nexthop.c:328 net/ipv4/nexthop.c:354)
   nh_res_bucket_migrate (net/ipv4/nexthop.c:399 net/ipv4/nexthop.c:1824)
   nh_res_table_upkeep (net/ipv4/nexthop.c:1880)
   process_one_work (kernel/workqueue.c:3522)
   worker_thread (kernel/workqueue.c:3606 kernel/workqueue.c:3687)
   kthread (kernel/kthread.c:436)
   ret_from_fork (arch/x86/kernel/process.c:158)
   ret_from_fork_asm (arch/x86/entry/entry_64.S:245)

  Allocated by task 135:
   kasan_save_stack (mm/kasan/common.c:57)
   kasan_save_track (mm/kasan/common.c:79)
   __kasan_kmalloc (mm/kasan/common.c:412 mm/kasan/common.c:429)
   __kmalloc_cache_noprof (./include/linux/kasan.h:268 mm/slub.c:5750)
   rtm_new_nexthop (./include/linux/slab.h:984 ./include/linux/slab.h:1305 net/ipv4/nexthop.c:2962 net/ipv4/nexthop.c:3027 net/ipv4/nexthop.c:3350)
   rtnetlink_rcv_msg (net/core/rtnetlink.c:7208)
   netlink_rcv_skb (net/netlink/af_netlink.c:2591)
   netlink_unicast (net/netlink/af_netlink.c:1342 net/netlink/af_netlink.c:1368)
   netlink_sendmsg (net/netlink/af_netlink.c:1927)
   ____sys_sendmsg (net/socket.c:798 net/socket.c:816 net/socket.c:2711)
   ___sys_sendmsg (net/socket.c:2768)
   __sys_sendmsg (net/socket.c:2800)
   do_syscall_64 (arch/x86/entry/syscall_64.c:39)
   entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:258)

  Freed by task 137:
   kasan_save_stack (mm/kasan/common.c:57)
   kasan_save_track (mm/kasan/common.c:79)
   kasan_save_free_info (mm/kasan/generic.c:599)
   __kasan_slab_free (mm/kasan/common.c:267 mm/kasan/common.c:299)
   kfree (./include/linux/kasan.h:240 mm/slub.c:2807 mm/slub.c:6704 mm/slub.c:7014)
   nexthop_free_rcu (net/ipv4/nexthop.c:517 net/ipv4/nexthop.c:527)
   rcu_core (kernel/rcu/tree.c:2651 kernel/rcu/tree.c:2920)
   handle_softirqs (kernel/softirq.c:669)
   __irq_exit_rcu (kernel/softirq.c:703 kernel/softirq.c:542 kernel/softirq.c:794)
   sysvec_apic_timer_interrupt (arch/x86/kernel/apic/apic.c:431)
   asm_sysvec_apic_timer_interrupt (./arch/x86/include/asm/idtentry.h:674)

Cancel upkeep for all resilient groups using the replaced nexthop before
swapping nh_info, and resume upkeep on both the success and error rollback
paths, matching replace_nexthop_grp_res().

Fixes: 7c37c7e00411 ("nexthop: Implement notifiers for resilient nexthop groups")
Cc: stable@vger.kernel.org
Signed-off-by: Yue Haibing <yuehaibing@huawei.com>
---
 net/ipv4/nexthop.c | 38 ++++++++++++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)

diff --git a/net/ipv4/nexthop.c b/net/ipv4/nexthop.c
index 829f5b4f7951..b947d35272cf 100644
--- a/net/ipv4/nexthop.c
+++ b/net/ipv4/nexthop.c
@@ -2445,6 +2445,40 @@ static int replace_nexthop_single_notify(struct net *net,
 	return -EINVAL;
 }
 
+static void nh_res_group_cancel_upkeep(struct nexthop *nh)
+{
+	struct nh_grp_entry *nhge;
+
+	list_for_each_entry(nhge, &nh->grp_list, nh_list) {
+		struct nexthop *nhp = nhge->nh_parent;
+		struct nh_res_table *res_table;
+		struct nh_group *nhg;
+
+		nhg = rtnl_dereference(nhp->nh_grp);
+		if (!nhg->resilient)
+			continue;
+		res_table = rtnl_dereference(nhg->res_table);
+		nh_res_table_cancel_upkeep(res_table);
+	}
+}
+
+static void nh_res_group_resume_upkeep(struct nexthop *nh)
+{
+	struct nh_grp_entry *nhge;
+
+	list_for_each_entry(nhge, &nh->grp_list, nh_list) {
+		struct nexthop *nhp = nhge->nh_parent;
+		struct nh_res_table *res_table;
+		struct nh_group *nhg;
+
+		nhg = rtnl_dereference(nhp->nh_grp);
+		if (!nhg->resilient)
+			continue;
+		res_table = rtnl_dereference(nhg->res_table);
+		nh_res_table_upkeep(res_table, true, true);
+	}
+}
+
 static int replace_nexthop_single(struct net *net, struct nexthop *old,
 				  struct nexthop *new,
 				  struct netlink_ext_ack *extack)
@@ -2470,6 +2504,8 @@ static int replace_nexthop_single(struct net *net, struct nexthop *old,
 	if (err)
 		return err;
 
+	nh_res_group_cancel_upkeep(old);
+
 	/* Hardware flags were set on 'old' as 'new' is not in the red-black
 	 * tree. Therefore, inherit the flags from 'old' to 'new'.
 	 */
@@ -2513,6 +2549,7 @@ static int replace_nexthop_single(struct net *net, struct nexthop *old,
 		}
 	}
 
+	nh_res_group_resume_upkeep(old);
 	return 0;
 
 err_notify:
@@ -2528,6 +2565,7 @@ static int replace_nexthop_single(struct net *net, struct nexthop *old,
 		replace_nexthop_single_notify(net, nhp, old, newi, oldi, NULL);
 	}
 	call_nexthop_notifiers(net, NEXTHOP_EVENT_REPLACE, old, extack);
+	nh_res_group_resume_upkeep(old);
 	return err;
 }
 
-- 
2.34.1

