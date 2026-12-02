Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796215814;
	b=wV7QfwH1Ou/XBayhJLiEpY5XJr6Kh54ZoR3C30NXmjeBI6o+Ii2i/ouFzDWsBNVcRiCG
	 Rt8XktMTC7cP2JbdpvygXYY8oXrQQq0OUHPdhTVpN5WHddg83DGYI7eD5yjS3Pv2RQSMb
	 dJ5hfNbbg9/i9kbO4rGxIOp4bVYEG4+88FD52ri0gWh4gDaHUH1zwakjFre5CL5SRthtV
	 pNXQE0oGV2J1vodPUlZdChETCcEmlLPJIs4zXq+QEK+bkpO6JZUI5AZokxrRaGziva1iV
	 le1PZ0i2LxsPk/20SQtM8PTdHe+jHc7DNASw1ugehXMCzTtsm8U0wF2t3deIZKp8lOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796215814;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zyqKd+DyZsGQm+YDXOE+CCPQ/pTP6hb4XOC75R3wO+k=;
	b=CSztcx2e1gZdsdbex9BAW0q2JyEBqCSgrTspoNJgUaTmrNazwMrkiY/d9fMfcuYyQ3Vt
	 HpIOpNSXusBeVWemFVfJ9zw9hk+HzhK+OXo0bGx/1aDoMlpKVOCGSmx7vHrN2gkitkuj3
	 E7AAnc3a1LN+Z5Sh4ZdFdTecebv+RUs0SIyzcH1QK9fG/y6mm6kc6eyEUAHIuKOiFkbE1
	 zOxMXlpDGOLvYER6t+jv5aauF7I4ckzIbVeK3b4Bsw8Dqr1jpxycmQxUUDwdXlFQ9m9M9
	 uKF/qhgTozmMdRuCtUOF+Se2o5fRG+DUFeL75wQN8TrvbEark31M+PFEZJUbz+4lPww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TB4sYfu3;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16D4D606A681
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 12:50:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16D4D606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TB4sYfu3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796215813; x=1827751813;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=zyqKd+DyZsGQm+YDXOE+CCPQ/pTP6hb4XOC75R3wO+k=;
  b=TB4sYfu3J/S7f4HV5YkBsy+aSq/2gq3NjCLvrb46zNOGFwSqm2OiRXrF
   Y/cnhhKEQMQfYZGTEECawOg6B4cYJlYe3USuWZLhWAcbRNw96ijVZ63EH
   DehgZg8+QWlLv48MKBAlY1pY9lcGCM+1xxxqHAHMe0ho5mmCvNQJ1pofS
   woI8nczzm/E1ywbXF/dJINemAqYwdYwukDb2n6OoEGnvJq5hVn3ZRygXT
   OKDjEttYKom7OEBy1kM6i02SzKA1dv/3ZvRd4QCGJYoiRHnOMy8spdU9H
   N4ES3fW+tRKFbiA/lHZ9QpZ9GkiqZp3/RVJ2oZxYRcNUt24+bqJhWFfsZ
   Q==;
X-CSE-ConnectionGUID: nDbBxKFqSVai1w4gbKmDlQ==
X-CSE-MsgGUID: tArEz8A8QxS3rtHdF8ENFA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5052238"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5052238"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 04:50:13 -0800
X-CSE-ConnectionGUID: o2kTzIv3RtCsbGT1Gv9dvA==
X-CSE-MsgGUID: xXwNIWAvTcSD7EPp/D2jsw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="15168171"
Received: from irvmail002.ir.intel.com ([10.43.11.120])
  by fmviesa012.fm.intel.com with ESMTP; 02 Dec 2026 04:50:08 -0800
Received: from pkitszel-desk.tendawifi.com (unknown [10.245.245.159])
	by irvmail002.ir.intel.com (Postfix) with ESMTP id 68DBA2FC52;
	Wed,  2 Dec 2026 12:50:05 +0000 (GMT)
From: Przemek Kitszel <przemyslaw.kitszel@intel.com>
To: netdev@vger.kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	donald.hunter@gmail.com,
	jiri@resnulli.us
Cc: intel-wired-lan@lists.osuosl.org,
	anthony.l.nguyen@intel.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	horms@kernel.org,
	andrew+netdev@lunn.ch,
	Petr Oros <poros@redhat.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>
Subject: [PATCH net 3/3] devlink: make room for many nested instances in a dev message
Date: Wed,  2 Dec 2026 13:48:03 +0100
Message-ID: <20261202124956.18277-4-przemyslaw.kitszel@intel.com>
X-Mailer: git-send-email 2.51.1
In-Reply-To: <20261202124956.18277-1-przemyslaw.kitszel@intel.com>
References: <20261202124956.18277-1-przemyslaw.kitszel@intel.com>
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

A DEVLINK_CMD_GET reply, and a DEVLINK_CMD_NEW/DEL notification, carry
the handle of every devlink instance nested in the described one. Each
handle takes about 40 bytes, 8 more with a netns id, so
NLMSG_DEFAULT_SIZE, below a page, fits only ~80 of them. Then the reply
fails with -EMSGSIZE, and the notification is dropped. A dump skb of
NLMSG_GOODSIZE has the same limit, and there it is silent: an instance
that does not fit in an empty skb ends the dump, so it and all the
instances after it are missing from the output.

ice nests the devlink of each subfunction in the devlink of its PF, and
their number is limited only by the HW resources. In a separate series,
I plan to nest there also the devlinks of up to 256 VFs.

Add the size of the nested handles to NLMSG_DEFAULT_SIZE for the reply
and the notification. For the dump, start with min_dump_alloc set to the
biggest needed size among the instances, and raise it when an instance
does not fit, so the next dump skb has room for it. Count the dump size
from 512 bytes, not from NLMSG_DEFAULT_SIZE, as the rest of the message
takes ~300 bytes: a dump skb over a page is truncated by readers with a
page-sized buffer, like iproute2 (ENOSPC). When an instance still does
not fit in an empty skb, e.g. as it got more nested instances during the
dump, fail the dump with -EMSGSIZE instead of ending it. Do that for all
devlink dumps.

Fixes: f43e3be662e6 ("ice: allocate devlink for subfunction")
Reported-by: Petr Oros <poros@redhat.com>
Closes: https://lore.kernel.org/netdev/20261126094321.40071-1-poros@redhat.com
Signed-off-by: Przemek Kitszel <przemyslaw.kitszel@intel.com>
---
 Documentation/netlink/specs/devlink.yaml |  1 +
 net/devlink/devl_internal.h              |  2 +
 net/devlink/netlink_gen.h                |  1 +
 net/devlink/core.c                       | 13 +++++++
 net/devlink/dev.c                        | 48 +++++++++++++++++++++---
 net/devlink/netlink.c                    | 14 ++++++-
 net/devlink/netlink_gen.c                |  1 +
 7 files changed, 73 insertions(+), 7 deletions(-)

diff --git a/Documentation/netlink/specs/devlink.yaml b/Documentation/netlink/specs/devlink.yaml
index 4706de628392..5ff809eb6d44 100644
--- a/Documentation/netlink/specs/devlink.yaml
+++ b/Documentation/netlink/specs/devlink.yaml
@@ -1486,6 +1486,7 @@ operations:
             - dev-stats
             - nested-devlink
       dump:
+        pre: devlink-nl-get-pre-dumpit
         reply: *get-reply
 
     -
diff --git a/net/devlink/devl_internal.h b/net/devlink/devl_internal.h
index 798e707002b9..ba3798fee416 100644
--- a/net/devlink/devl_internal.h
+++ b/net/devlink/devl_internal.h
@@ -149,6 +149,7 @@ void devlink_rel_nested_in_notify(struct devlink *devlink);
 int devlink_rel_devlink_handle_put(struct sk_buff *msg, struct devlink *devlink,
 				   u32 rel_index, int attrtype,
 				   bool *msg_updated);
+size_t devlink_rel_devlink_handle_size(u32 rel_index);
 
 /* Netlink */
 struct devlink_nl_ctx {
@@ -231,6 +232,7 @@ static inline int devlink_nl_put_u64(struct sk_buff *msg, int attrtype, u64 val)
 
 int devlink_nl_put_nested_handle(struct sk_buff *msg, struct net *net,
 				 struct devlink *devlink, int attrtype);
+size_t devlink_nl_nested_handle_size(struct devlink *devlink);
 int devlink_nl_msg_reply_and_new(struct sk_buff **msg, struct genl_info *info);
 
 static inline bool devlink_nl_notify_need(struct devlink *devlink)
diff --git a/net/devlink/netlink_gen.h b/net/devlink/netlink_gen.h
index 99ccacc693b7..9f0b1d653961 100644
--- a/net/devlink/netlink_gen.h
+++ b/net/devlink/netlink_gen.h
@@ -43,6 +43,7 @@ void
 devlink_nl_post_doit_parent_dev_optional(const struct genl_split_ops *ops,
 					 struct sk_buff *skb,
 					 struct genl_info *info);
+int devlink_nl_get_pre_dumpit(struct netlink_callback *cb);
 
 int devlink_nl_get_doit(struct sk_buff *skb, struct genl_info *info);
 int devlink_nl_get_dumpit(struct sk_buff *skb, struct netlink_callback *cb);
diff --git a/net/devlink/core.c b/net/devlink/core.c
index 9b844e0c1bd2..b565db8ec793 100644
--- a/net/devlink/core.c
+++ b/net/devlink/core.c
@@ -252,6 +252,19 @@ int devlink_rel_devlink_handle_put(struct sk_buff *msg, struct devlink *devlink,
 	return err;
 }
 
+size_t devlink_rel_devlink_handle_size(u32 rel_index)
+{
+	struct devlink *rel_devlink;
+	size_t size;
+
+	rel_devlink = devlink_rel_devlink_get(rel_index);
+	if (!rel_devlink)
+		return 0;
+	size = devlink_nl_nested_handle_size(rel_devlink);
+	devlink_put(rel_devlink);
+	return size;
+}
+
 void *devlink_priv(struct devlink *devlink)
 {
 	return &devlink->priv;
diff --git a/net/devlink/dev.c b/net/devlink/dev.c
index b7e5aebf13be..07fad82d9e1c 100644
--- a/net/devlink/dev.c
+++ b/net/devlink/dev.c
@@ -156,6 +156,21 @@ static int devlink_nl_nested_fill(struct sk_buff *msg, struct devlink *devlink)
 	return 0;
 }
 
+static size_t devlink_nl_dev_msg_size(struct devlink *devlink, size_t size)
+{
+	unsigned long rel_index;
+	void *unused;
+
+	xa_for_each(&devlink->nested_rels, rel_index, unused)
+		size += devlink_rel_devlink_handle_size(rel_index);
+	return size;
+}
+
+static size_t devlink_nl_dev_dump_size(struct devlink *devlink)
+{
+	return devlink_nl_dev_msg_size(devlink, 512);
+}
+
 static int devlink_nl_fill(struct sk_buff *msg, struct devlink *devlink,
 			   enum devlink_command cmd, u32 portid,
 			   u32 seq, int flags)
@@ -207,7 +222,8 @@ static void devlink_notify(struct devlink *devlink, enum devlink_command cmd)
 	if (!devlink_nl_notify_need(devlink))
 		return;
 
-	msg = nlmsg_new(NLMSG_DEFAULT_SIZE, GFP_KERNEL);
+	msg = nlmsg_new(devlink_nl_dev_msg_size(devlink, NLMSG_DEFAULT_SIZE),
+			GFP_KERNEL);
 	if (!msg)
 		return;
 
@@ -226,7 +242,8 @@ int devlink_nl_get_doit(struct sk_buff *skb, struct genl_info *info)
 	struct sk_buff *msg;
 	int err;
 
-	msg = nlmsg_new(NLMSG_DEFAULT_SIZE, GFP_KERNEL);
+	msg = nlmsg_new(devlink_nl_dev_msg_size(devlink, NLMSG_DEFAULT_SIZE),
+			GFP_KERNEL);
 	if (!msg)
 		return -ENOMEM;
 
@@ -240,13 +257,34 @@ int devlink_nl_get_doit(struct sk_buff *skb, struct genl_info *info)
 	return genlmsg_reply(msg, info);
 }
 
+int devlink_nl_get_pre_dumpit(struct netlink_callback *cb)
+{
+	struct net *net = sock_net(cb->skb->sk);
+	struct devlink *devlink;
+	unsigned long index;
+
+	/* no instance lock, the size is only a hint for the first dump skb */
+	devlinks_xa_for_each_registered_get(net, index, devlink) {
+		cb->min_dump_alloc = max(cb->min_dump_alloc,
+					 devlink_nl_dev_dump_size(devlink));
+		devlink_put(devlink);
+	}
+	return 0;
+}
+
 static int
 devlink_nl_get_dump_one(struct sk_buff *msg, struct devlink *devlink,
 			struct netlink_callback *cb, int flags)
 {
-	return devlink_nl_fill(msg, devlink, DEVLINK_CMD_NEW,
-			       NETLINK_CB(cb->skb).portid,
-			       cb->nlh->nlmsg_seq, flags);
+	int err;
+
+	err = devlink_nl_fill(msg, devlink, DEVLINK_CMD_NEW,
+			      NETLINK_CB(cb->skb).portid,
+			      cb->nlh->nlmsg_seq, flags);
+	if (err == -EMSGSIZE)
+		cb->min_dump_alloc = max(cb->min_dump_alloc,
+					 devlink_nl_dev_dump_size(devlink));
+	return err;
 }
 
 int devlink_nl_get_dumpit(struct sk_buff *msg, struct netlink_callback *cb)
diff --git a/net/devlink/netlink.c b/net/devlink/netlink.c
index a8eda727bff1..57d2ee4d73d0 100644
--- a/net/devlink/netlink.c
+++ b/net/devlink/netlink.c
@@ -172,6 +172,16 @@ int devlink_nl_put_nested_handle(struct sk_buff *msg, struct net *net,
 	return -EMSGSIZE;
 }
 
+/* upper bound of what devlink_nl_put_nested_handle() puts */
+size_t devlink_nl_nested_handle_size(struct devlink *devlink)
+{
+	return nla_total_size(0) +
+	       nla_total_size(strlen(devlink_bus_name(devlink)) + 1) +
+	       nla_total_size(strlen(devlink_dev_name(devlink)) + 1) +
+	       nla_total_size(sizeof(u64)) +	/* DEVLINK_ATTR_INDEX */
+	       nla_total_size(sizeof(s32));	/* DEVLINK_ATTR_NETNS_ID */
+}
+
 int devlink_nl_msg_reply_and_new(struct sk_buff **msg, struct genl_info *info)
 {
 	int err;
@@ -402,7 +412,7 @@ static int devlink_nl_inst_single_dumpit(struct sk_buff *msg,
 	devl_unlock(devlink);
 	devlink_put(devlink);
 
-	if (err != -EMSGSIZE)
+	if (err != -EMSGSIZE || !msg->len)
 		return err;
 	return msg->len;
 }
@@ -438,7 +448,7 @@ static int devlink_nl_inst_iter_dumpit(struct sk_buff *msg,
 		state->port_ctx.index_valid = false;
 	}
 
-	if (err != -EMSGSIZE)
+	if (err != -EMSGSIZE || !msg->len)
 		return err;
 	return msg->len;
 }
diff --git a/net/devlink/netlink_gen.c b/net/devlink/netlink_gen.c
index 9e1b4c081a7b..296d6d6e4111 100644
--- a/net/devlink/netlink_gen.c
+++ b/net/devlink/netlink_gen.c
@@ -714,6 +714,7 @@ const struct genl_split_ops devlink_nl_ops[75] = {
 	{
 		.cmd		= DEVLINK_CMD_GET,
 		.validate	= GENL_DONT_VALIDATE_DUMP,
+		.start		= devlink_nl_get_pre_dumpit,
 		.dumpit		= devlink_nl_get_dumpit,
 		.flags		= GENL_CMD_CAP_DUMP,
 	},
-- 
2.51.1

